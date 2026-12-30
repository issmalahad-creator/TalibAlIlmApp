import 'normalize_offsets.dart';
import 'quran_ref_parser.dart';
import 'search_kind.dart';
import 'search_types.dart';

/// Turns a raw query string into a [SearchQueryPlan] the engine can execute
/// (`docs/search/S1_BUILD_PLAN.md` §2.3). Pure — no database.
///
/// S-1 intents: reference · exact phrase · field filter · free text.
/// Synonym / root expansion is S-2; [SearchQueryPlan.ftsTerms] here is just
/// the normalised tokens (the engine appends fuzzy candidates).
class QueryAnalyzer {
  const QueryAnalyzer();

  /// Field-filter prefixes → the canonical key stored in
  /// [SearchQueryPlan.fieldFilters].
  static const Map<String, String> _fieldAliases = {
    'المؤلف': 'author', 'الكاتب': 'author', 'author': 'author',
    'كتاب': 'book', 'الكتاب': 'book', 'book': 'book',
    'قسم': 'category', 'القسم': 'category', 'category': 'category',
    'النوع': 'kind', 'نوع': 'kind', 'kind': 'kind', 'type': 'kind',
  };

  SearchQueryPlan analyze(String raw, {Set<SearchKind>? kinds}) {
    final trimmed = raw.trim();
    if (trimmed.isEmpty) {
      return SearchQueryPlan(
          intent: QueryIntent.freeText, raw: raw, normalized: '', kinds: kinds);
    }

    // 1. reference
    final ref = parseReference(trimmed);
    if (!ref.isEmpty) {
      return SearchQueryPlan(
        intent: QueryIntent.reference,
        raw: raw,
        normalized: normalizeForSearch(trimmed),
        quranRef: ref.quran,
        hadithRef: ref.hadith,
        kinds: kinds,
      );
    }

    // 2. exact phrase — the whole query in quotes
    final phrase = _unquote(trimmed);
    if (phrase != null) {
      final norm = normalizeForSearch(phrase);
      return SearchQueryPlan(
        intent: QueryIntent.exactPhrase,
        raw: raw,
        normalized: norm,
        phrase: norm,
        tokens: _tokens(norm),
        ftsTerms: _tokens(norm),
        kinds: kinds,
      );
    }

    // 3. field filters — leading `key:value` segments
    final (filters, rest) = _pullFilters(trimmed);
    final normalized = normalizeForSearch(rest);
    final tokens = _tokens(normalized);
    return SearchQueryPlan(
      intent: filters.isEmpty ? QueryIntent.freeText : QueryIntent.fieldFilter,
      raw: raw,
      normalized: normalized,
      tokens: tokens,
      fieldFilters: filters,
      ftsTerms: tokens,
      kinds: _mergeKinds(kinds, filters['kind']),
    );
  }

  // ---- helpers -------------------------------------------------------

  /// Inner text if [s] is wrapped in matching quotes, else null.
  static String? _unquote(String s) {
    const pairs = [('"', '"'), ('«', '»'), ('“', '”'), ("'", "'")];
    for (final (open, close) in pairs) {
      if (s.length >= 2 && s.startsWith(open) && s.endsWith(close)) {
        final inner = s.substring(1, s.length - 1).trim();
        if (inner.isNotEmpty) return inner;
      }
    }
    return null;
  }

  static (Map<String, String>, String) _pullFilters(String s) {
    final filters = <String, String>{};
    var rest = s;
    // repeatedly consume a leading `key:value` (value = one token, or a
    // «quoted phrase»)
    final re = RegExp(
        r'^\s*([\p{L}]+)\s*:\s*(?:«([^»]+)»|"([^"]+)"|(\S+))\s*',
        unicode: true);
    while (true) {
      final m = re.firstMatch(rest);
      if (m == null) break;
      final key = _fieldAliases[m.group(1)!];
      if (key == null) break; // unknown prefix → leave as literal text
      final value = (m.group(2) ?? m.group(3) ?? m.group(4) ?? '').trim();
      if (value.isEmpty) break;
      filters[key] = value;
      rest = rest.substring(m.end);
    }
    return (filters, rest.trim());
  }

  /// Punctuation around a word (`الصبر?`, `الصوم،`) is not part of it.
  static final _edgePunctuation = RegExp(
      r'^[^\p{L}\p{N}\p{M}]+|[^\p{L}\p{N}\p{M}]+$',
      unicode: true);

  static List<String> _tokens(String normalized) {
    final all = normalized
        .split(RegExp(r'\s+'))
        .map((t) => t.replaceAll(_edgePunctuation, ''))
        .where((t) => t.isNotEmpty)
        .toList();
    final long = all.where((t) => t.length >= 2).toList();
    // keep a lone short token (e.g. a 1-letter query) rather than nothing
    return long.isEmpty ? all : long;
  }

  static Set<SearchKind>? _mergeKinds(Set<SearchKind>? base, String? kindFilter) {
    if (kindFilter == null) return base;
    final k = _kindFromArabic(kindFilter);
    if (k == null) return base;
    return base == null ? {k} : (base.contains(k) ? {k} : base);
  }

  static SearchKind? _kindFromArabic(String s) {
    final n = normalizeForSearch(s);
    return switch (n) {
      'ايه' || 'ايات' || 'قران' => SearchKind.ayah,
      'تفسير' => SearchKind.tafsir,
      'حديث' || 'احاديث' => SearchKind.hadith,
      'فتوي' || 'فتاوي' => SearchKind.fatwa,
      'فايده' || 'فوايد' => SearchKind.benefit,
      'اثر' || 'اثار' => SearchKind.saying,
      _ => searchKindFromKey(s),
    };
  }
}
