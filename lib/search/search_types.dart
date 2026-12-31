import 'search_kind.dart';

/// Value types for the intelligent search engine (`docs/search/S1_BUILD_PLAN.md`
/// §2.2). All immutable; only the types that tests / dedup rely on carry value
/// equality.

/// A parsed Quran location. [ayah] null = the whole surah.
class QuranRef {
  const QuranRef(this.surah, [this.ayah]);
  final int surah; // 1..114
  final int? ayah; // 1..ayahCount, or null for a whole-surah reference

  Map<String, Object?> toJson() => {'s': surah, if (ayah != null) 'a': ayah};

  @override
  bool operator ==(Object other) =>
      other is QuranRef && other.surah == surah && other.ayah == ayah;
  @override
  int get hashCode => Object.hash(surah, ayah);
  @override
  String toString() => ayah == null ? 'surah $surah' : '$surah:$ayah';
}

/// A parsed hadith reference — Al-Arbaʿīn al-Nawawiyyah, [number] 1..42.
class HadithRef {
  const HadithRef(this.number);
  final int number;

  Map<String, Object?> toJson() => {'id': number};

  @override
  bool operator ==(Object other) =>
      other is HadithRef && other.number == number;
  @override
  int get hashCode => number.hashCode;
  @override
  String toString() => 'hadith $number';
}

enum QueryIntent { reference, exactPhrase, fieldFilter, freeText }

/// One search request from the UI.
class SearchQuery {
  const SearchQuery(this.raw, {this.kinds, this.limit = 60});
  final String raw;

  /// Restrict to these kinds; null = search everything.
  final Set<SearchKind>? kinds;

  /// Max hits to return across all groups.
  final int limit;
}

/// The [QueryAnalyzer]'s output — what the strategy runners execute.
class SearchQueryPlan {
  const SearchQueryPlan({
    required this.intent,
    required this.raw,
    required this.normalized,
    this.tokens = const [],
    this.quranRef,
    this.hadithRef,
    this.phrase,
    this.fieldFilters = const {},
    this.ftsTerms = const [],
    this.kinds,
  });

  final QueryIntent intent;
  final String raw;

  /// `normalizeArabicForSearch(raw)` with any `"phrase"` quotes and
  /// `field:` filters stripped.
  final String normalized;

  /// [normalized] split into tashkīl-free tokens.
  final List<String> tokens;

  final QuranRef? quranRef; // set iff intent == reference (Quran)
  final HadithRef? hadithRef; // set iff intent == reference (hadith)
  final String? phrase; // set iff intent == exactPhrase

  /// `{'author': 'ابن القيم', 'book': 'زاد المعاد', 'kind': 'حديث', 'category': '...'}`
  final Map<String, String> fieldFilters;

  /// The OR-terms fed to the lexical (BM25) run. S-1: [tokens] plus fuzzy
  /// candidates appended by the engine. Synonym/root expansion is S-2.
  final List<String> ftsTerms;

  /// Kind filter carried from the [SearchQuery]; null = all.
  final Set<SearchKind>? kinds;

  bool get isReference => quranRef != null || hadithRef != null;
}

/// A `[start, end)` char range within [SearchHit.snippet].
class SearchSpan {
  const SearchSpan(this.start, this.end);
  final int start;
  final int end;

  @override
  bool operator ==(Object other) =>
      other is SearchSpan && other.start == start && other.end == end;
  @override
  int get hashCode => Object.hash(start, end);
  @override
  String toString() => '[$start,$end)';
}

/// Why a hit matched — the screen renders this via `basicText('search_reason_*')`
/// (kept translatable rather than a baked Arabic string).
enum MatchReason {
  direct, // reference lookup
  phrase, // the exact phrase is present
  fuzzy, // only a fuzzy/spelling candidate matched
  strong, // two or more strategies agreed
  inSource, // a plain term match in this kind
}

/// One result.
class SearchHit {
  const SearchHit({
    required this.kind,
    required this.docKey,
    required this.ref,
    required this.title,
    required this.snippet,
    this.spans = const [],
    this.score = 0,
    this.reason = MatchReason.inSource,
  });

  final SearchKind kind;
  final String docKey; // '<kind>:<source id>' — unique in search_documents
  final Map<String, Object?> ref; // decoded ref_json → feeds the reader route
  final String title;
  final String snippet; // display text (diacritics kept), windowed on the match
  final List<SearchSpan> spans; // matched ranges within [snippet]
  final double score; // fused score, for QA / debugging
  final MatchReason reason;
}

/// Hits of one [SearchKind], ranked, with the group's total match count.
class SearchResultGroup {
  const SearchResultGroup(this.kind, this.total, this.hits);
  final SearchKind kind;
  final int total;
  final List<SearchHit> hits;
}

/// The engine's full response.
class SearchResults {
  const SearchResults({
    required this.plan,
    required this.groups,
    required this.took,
    this.didYouMean,
  });

  final SearchQueryPlan plan;
  final List<SearchResultGroup> groups; // in SearchKind order, empties dropped
  final Duration took;
  final String? didYouMean; // always null in S-1 (S-2)

  static const empty = SearchResults(
    plan: SearchQueryPlan(
        intent: QueryIntent.freeText, raw: '', normalized: ''),
    groups: [],
    took: Duration.zero,
  );

  bool get isEmpty => groups.every((g) => g.hits.isEmpty);
  int get totalHits => groups.fold(0, (n, g) => n + g.total);
}
