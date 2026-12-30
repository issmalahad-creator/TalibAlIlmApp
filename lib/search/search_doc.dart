import 'search_kind.dart';

/// One document an ingest mapper produces, ready for `SearchIndexSync` (S1-d)
/// to write into `search_documents` — it computes `body_norm` (via
/// `normalizeArabicForSearch`) and the FTS row at write time.
///
/// Mappers are **pure** (`row -> SearchDoc?`), return `null` for a row with
/// no indexable text, and never touch the database.
class SearchDoc {
  const SearchDoc({
    required this.docKey,
    required this.kind,
    required this.ref,
    required this.title,
    required this.body,
    this.userId,
    double? weight,
    this.lang = 'ar',
  }) : weight = weight ?? 1.0;

  /// `'<kind.key>:<stable source id>'` — unique in `search_documents`.
  final String docKey;
  final SearchKind kind;

  /// Enough to open the reader for this hit; JSON-encoded into `ref_json`.
  final Map<String, Object?> ref;

  /// Short label (surah+ayah, book+page, source name…).
  final String title;

  /// Display text — diacritics kept. `body_norm` is derived from it at write.
  final String body;

  /// `null` for app / seeded content; a stable marker for the searcher's own
  /// docs (S-1 is single-user → the literal `kLocalUser`; becomes the real id
  /// at Phase 74).
  final String? userId;

  final double weight; // static source-authority multiplier (ranking)
  final String lang;

  bool get isBlank => body.trim().isEmpty;
}

/// The `user_id` stamped on the searcher's own documents while the app is
/// single-user.
const String kLocalUser = 'local';

/// Static source-authority weights (`docs/search/S1_BUILD_PLAN.md` §4.3).
/// Anything absent is 1.0.
const Map<SearchKind, double> _kindWeight = {
  SearchKind.ayah: 1.5,
  SearchKind.hadith: 1.3,
  SearchKind.tafsir: 1.2,
  SearchKind.asbab: 1.1,
  SearchKind.nasekh: 1.1,
  SearchKind.irab: 1.1,
  SearchKind.topic: 0.7,
};

double weightFor(SearchKind k) => _kindWeight[k] ?? 1.0;
