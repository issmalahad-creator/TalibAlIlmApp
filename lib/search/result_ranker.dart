import 'normalize_offsets.dart';
import 'search_kind.dart';
import 'search_repository.dart';
import 'search_types.dart';

/// Which strategy produced a result list (feeds the ranker's signals).
enum StrategyKind { phrase, lexical, fuzzy }

class StrategyResult {
  const StrategyResult(this.kind, this.rows);
  final StrategyKind kind;
  final List<SearchRow> rows;
}

/// Fuses the strategy result lists (Reciprocal Rank Fusion) and re-ranks with
/// signals, then groups by [SearchKind] and builds each hit's snippet +
/// highlight spans (`docs/search/S1_BUILD_PLAN.md` §2.5). Pure — no DB, no IO.
class ResultRanker {
  const ResultRanker();

  static const int _rrfK = 60;
  static const int _snippetRadius = 64;

  // ---- signal multipliers on the fused RRF score ----
  static const double _phraseBonus = 1.6;
  static const double _allTokensBonus = 1.25;
  static const double _kindPriorityBonus = 1.3;
  static const double _personalBonus = 1.12;
  static const double _fuzzyOnlyPenalty = 0.6;

  SearchResults fuse(
    SearchQueryPlan plan,
    List<StrategyResult> strategies, {
    required int limit,
    Duration took = Duration.zero,
  }) {
    final terms = <String>{...plan.ftsTerms, ...plan.tokens}
        .where((t) => t.isNotEmpty)
        .toList();
    final priority = _priorityKinds(plan);

    final byKey = <String, _Cand>{};
    for (final s in strategies) {
      for (var rank = 0; rank < s.rows.length; rank++) {
        final row = s.rows[rank];
        final c = byKey.putIfAbsent(row.docKey, () => _Cand(row));
        c.rrf += 1.0 / (_rrfK + rank + 1);
        c.strategies.add(s.kind);
      }
    }

    for (final c in byKey.values) {
      var score = c.rrf * c.row.weight;
      final norm = c.row.bodyNorm;

      if (plan.phrase != null && norm.contains(plan.phrase!)) {
        score *= _phraseBonus;
      }
      if (terms.length > 1 && terms.every(norm.contains)) {
        score *= _allTokensBonus;
      }
      if (priority.contains(c.row.kind)) score *= _kindPriorityBonus;
      if (c.row.userId != null) score *= _personalBonus;
      if (c.strategies.length == 1 && c.strategies.contains(StrategyKind.fuzzy)) {
        score *= _fuzzyOnlyPenalty;
      }
      c.score = score;
    }

    final ranked = byKey.values.toList()
      ..sort((a, b) {
        final s = b.score.compareTo(a.score);
        return s != 0 ? s : a.row.bm25.compareTo(b.row.bm25);
      });

    final hits = [
      for (final c in ranked.take(limit))
        _hit(c, terms, plan),
    ];
    return SearchResults(plan: plan, groups: _group(hits), took: took);
  }

  /// A single direct hit (reference intent) — no fusion.
  SearchResults single(SearchQueryPlan plan, SearchRow? row,
      {Duration took = Duration.zero}) {
    if (row == null) {
      return SearchResults(plan: plan, groups: const [], took: took);
    }
    final hit = SearchHit(
      kind: row.kind,
      docKey: row.docKey,
      ref: row.ref,
      title: row.title,
      snippet: _clip(row.body),
      spans: const [],
      score: 1,
      reason: MatchReason.direct,
    );
    return SearchResults(
        plan: plan, groups: [SearchResultGroup(row.kind, 1, [hit])], took: took);
  }

  // ---- kind priority per query shape ----

  Set<SearchKind> _priorityKinds(SearchQueryPlan plan) {
    final kf = plan.fieldFilters['kind'];
    if (kf != null) return const {}; // an explicit kind filter already narrows
    // fiqh-ish wording lifts hadith / fatwa / asbab
    const fiqhWords = {'حكم', 'فتوي', 'مساله', 'يجوز', 'حرام', 'حلال', 'واجب'};
    if (plan.tokens.any(fiqhWords.contains)) {
      return const {SearchKind.hadith, SearchKind.fatwa, SearchKind.asbab};
    }
    // a plain word lookup lifts the primary sources
    return const {SearchKind.ayah, SearchKind.tafsir};
  }

  // ---- hit + snippet ----

  SearchHit _hit(_Cand c, List<String> terms, SearchQueryPlan plan) {
    final (snippet, spans) = snippetOf(c.row.body, terms);
    return SearchHit(
      kind: c.row.kind,
      docKey: c.row.docKey,
      ref: c.row.ref,
      title: c.row.title,
      snippet: snippet,
      spans: spans,
      score: c.score,
      reason: _reason(c, plan),
    );
  }

  MatchReason _reason(_Cand c, SearchQueryPlan plan) {
    if (plan.phrase != null && c.row.bodyNorm.contains(plan.phrase!)) {
      return MatchReason.phrase;
    }
    if (c.strategies.length == 1 && c.strategies.contains(StrategyKind.fuzzy)) {
      return MatchReason.fuzzy;
    }
    if (c.strategies.length >= 2) return MatchReason.strong;
    return MatchReason.inSource;
  }

  /// A ±[_snippetRadius]-char window of the **display** text around the first
  /// matched term, every matched term's range marked. Uses the offset-
  /// preserving normaliser so spans are diacritic-exact.
  (String, List<SearchSpan>) snippetOf(String body, List<String> terms) {
    if (body.isEmpty) return ('', const []);
    if (terms.isEmpty) return (_clip(body), const []);

    final n = normalizeForSearchWithOffsets(body);
    var first = -1;
    var firstLen = 0;
    for (final t in terms) {
      final i = n.text.indexOf(t);
      if (i >= 0 && (first < 0 || i < first)) {
        first = i;
        firstLen = t.length;
      }
    }
    if (first < 0) return (_clip(body), const []);

    final oStart = n.map[first];
    final oEnd = n.map[(first + firstLen).clamp(0, n.text.length)];
    final winStart = (oStart - _snippetRadius).clamp(0, body.length);
    final winEnd = (oEnd + _snippetRadius).clamp(0, body.length);
    final snippet =
        '${winStart > 0 ? '…' : ''}${body.substring(winStart, winEnd).trim()}'
        '${winEnd < body.length ? '…' : ''}';

    final sn = normalizeForSearchWithOffsets(snippet);
    final spans = <SearchSpan>[];
    for (final t in terms) {
      var from = 0;
      while (true) {
        final i = sn.text.indexOf(t, from);
        if (i < 0) break;
        spans.add(SearchSpan(
            sn.map[i], sn.map[(i + t.length).clamp(0, sn.text.length)]));
        from = i + t.length;
      }
    }
    spans.sort((a, b) => a.start != b.start
        ? a.start.compareTo(b.start)
        : a.end.compareTo(b.end));
    return (snippet, _mergeSpans(spans));
  }

  static List<SearchSpan> _mergeSpans(List<SearchSpan> spans) {
    if (spans.length < 2) return spans;
    final out = <SearchSpan>[spans.first];
    for (final s in spans.skip(1)) {
      final last = out.last;
      if (s.start <= last.end) {
        if (s.end > last.end) out[out.length - 1] = SearchSpan(last.start, s.end);
      } else {
        out.add(s);
      }
    }
    return out;
  }

  String _clip(String s) {
    final t = s.trim();
    return t.length <= _snippetRadius * 2
        ? t
        : '${t.substring(0, _snippetRadius * 2).trim()}…';
  }

  List<SearchResultGroup> _group(List<SearchHit> hits) {
    final byKind = <SearchKind, List<SearchHit>>{};
    for (final h in hits) {
      byKind.putIfAbsent(h.kind, () => []).add(h);
    }
    return [
      for (final k in SearchKind.values)
        if ((byKind[k] ?? const []).isNotEmpty)
          SearchResultGroup(k, byKind[k]!.length, byKind[k]!),
    ];
  }
}

class _Cand {
  _Cand(this.row);
  final SearchRow row;
  double rrf = 0;
  double score = 0;
  final Set<StrategyKind> strategies = {};
}
