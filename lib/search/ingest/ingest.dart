/// Ingest mappers — pure `row -> SearchDoc?` functions, one family per file.
/// `SearchIndexSync` (S1-d) walks each source table and feeds rows through
/// these; the corpus per-ayah datasets go via
/// `QuranCorpusRepository.corpusEntriesForAyah` first (see `corpus_ingest`).
library;

export 'corpus_ingest.dart';
export 'hadith_ingest.dart';
export 'ingest_util.dart';
export 'quran_ingest.dart';
export 'user_notes_ingest.dart';
