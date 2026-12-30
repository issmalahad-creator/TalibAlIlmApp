import 'dart:async' show unawaited;

import '../utils/fuzzy_match.dart';
import 'normalize_offsets.dart';
import 'query_analyzer.dart';
import 'result_ranker.dart';
import 'search_index_sync.dart';
import 'search_repository.dart';
import 'search_types.dart';

/// The offline intelligent-search facade the UI calls
/// (`docs/search/S1_BUILD_PLAN.md` §2.6). Analyse → run strategy runners →
/// [ResultRanker] (RRF + signals) → grouped [SearchResults].
///
/// **No answer synthesis** — it ranks the app's own sources (ADR-0001).
class SearchEngine {
  SearchEngine({
    SearchRepository? repo,
    this._analyzer = const QueryAnalyzer(),
    this._ranker = const ResultRanker(),
  }) : _repo = repo ?? SearchRepository();

  final SearchRepository _repo;
  final QueryAnalyzer _analyzer;
  final ResultRanker _ranker;

  static const _perStrategyLimit = 200;

  Future<List<String>> suggest(String prefix) async => const []; // S-2
  Future<List<String>> recentQueries() => _repo.recentQueries();
  Future<void> clearHistory() => _repo.clearHistory();

  /// The background index build's progress — for the screen's "جارٍ التجهيز…"
  /// banner.
  Stream<IndexStatus> indexStatus() => SearchIndexSync.instance.status;
  IndexStatus get currentIndexStatus => SearchIndexSync.instance.current;

  /// Full display text for a hit (the fallback detail view when a kind has no
  /// dedicated reader route).
  Future<String?> bodyOf(String docKey) async =>
      (await _repo.docByKey(docKey))?.body;

  Future<SearchResults> search(SearchQuery query) async {
    final sw = Stopwatch()..start();
    final plan = _analyzer.analyze(query.raw, kinds: query.kinds);

    if (plan.normalized.isEmpty && !plan.isReference) {
      return SearchResults(plan: plan, groups: const [], took: sw.elapsed);
    }

    final SearchResults results;
    if (plan.isReference) {
      results = _ranker.single(plan, await _lookupReference(plan),
          took: sw.elapsed);
    } else {
      results = _ranker.fuse(plan, await _strategies(plan),
          limit: query.limit, took: sw.elapsed);
    }

    unawaited(_repo.recordQuery(query.raw, results.totalHits));
    return results;
  }

  Future<SearchRow?> _lookupReference(SearchQueryPlan plan) async {
    if (plan.quranRef != null) {
      final r = plan.quranRef!;
      return _repo.ayahRow(r.surah, r.ayah ?? 1);
    }
    if (plan.hadithRef != null) return _repo.hadithRow(plan.hadithRef!.number);
    return null;
  }

  Future<List<StrategyResult>> _strategies(SearchQueryPlan plan) async {
    final terms = (plan.ftsTerms.isEmpty ? plan.tokens : plan.ftsTerms)
        .map(_bareTerm)
        .where((t) => t.isNotEmpty)
        .toList();
    if (terms.isEmpty) return const [];

    // LIKE fallback when this SQLite has no fts5 (some Android builds).
    if (!await _repo.ftsAvailable) {
      final rows = _filter(
          await _repo.matchLike(terms,
              kinds: plan.kinds, limit: _perStrategyLimit),
          plan);
      return [StrategyResult(StrategyKind.lexical, rows)];
    }

    final out = <StrategyResult>[];

    // adjacent-phrase
    final phrase = plan.phrase ?? (terms.length > 1 ? terms.join(' ') : null);
    if (phrase != null) {
      out.add(StrategyResult(
        StrategyKind.phrase,
        _filter(
            await _repo.matchFts('body_norm : ${_quoted(phrase)}',
                kinds: plan.kinds, limit: _perStrategyLimit),
            plan),
      ));
    }

    // lexical OR
    final lexical = await _repo.matchFts(
      'body_norm : (${terms.map(_quoted).join(' OR ')})',
      kinds: plan.kinds,
      limit: _perStrategyLimit,
    );
    out.add(StrategyResult(StrategyKind.lexical, _filter(lexical, plan)));

    // fuzzy — only tokens the lexical run never satisfied
    if (plan.phrase == null) {
      final fuzzy = await _fuzzyTerms(terms, lexical);
      if (fuzzy.isNotEmpty) {
        out.add(StrategyResult(
          StrategyKind.fuzzy,
          _filter(
              await _repo.matchFts('body_norm : (${fuzzy.map(_quoted).join(' OR ')})',
                  kinds: plan.kinds, limit: _perStrategyLimit),
              plan),
        ));
      }
    }
    return out;
  }

  Future<List<String>> _fuzzyTerms(
      List<String> terms, List<SearchRow> lexicalHits) async {
    final covered = <String>{
      for (final row in lexicalHits)
        for (final t in terms)
          if (row.bodyNorm.contains(t)) t,
    };
    final out = <String>[];
    for (final t in terms) {
      if (covered.contains(t) || t.length < 4) continue;
      final cands = await _repo.vocabCandidates(t);
      final scored = <(String, int)>[
        for (final c in cands)
          if (isFuzzyMatch(t, c)) (c, damerauLevenshteinDistance(t, c)),
      ]..sort((a, b) => a.$2.compareTo(b.$2));
      out.addAll(scored.take(3).map((e) => _bareTerm(e.$1)));
    }
    return out.where((t) => t.isNotEmpty).toList();
  }

  /// Author / book / category field filters — a post-filter on the row's
  /// title + ref values (S-1; a structured filter is S-2).
  List<SearchRow> _filter(List<SearchRow> rows, SearchQueryPlan plan) {
    final f = plan.fieldFilters;
    if (f.isEmpty || (f.length == 1 && f.containsKey('kind'))) return rows;
    final needles = [
      for (final e in f.entries)
        if (e.key != 'kind') normalizeForSearch(e.value),
    ];
    if (needles.isEmpty) return rows;
    return [
      for (final row in rows)
        if (needles.every(normalizeForSearch(
                '${row.title} ${row.ref.values.join(' ')}')
            .contains))
          row,
    ];
  }

  /// An FTS5 string. Unlike a bareword it may hold any punctuation (`?`, `.`,
  /// `-`) or an operator word (`OR`) without breaking the MATCH grammar.
  static String _quoted(String s) => '"${s.replaceAll('"', ' ')}"';

  /// Drop the characters [_quoted] and the LIKE fallback should never see.
  static String _bareTerm(String term) =>
      term.replaceAll(RegExp(r'["()*:]'), '').trim();
}
