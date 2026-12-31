import '../search_doc.dart';
import '../search_kind.dart';
import 'ingest_util.dart';

/// `quran_ayat` row `{surah, ayah, text_uthmani, ...}` → an `ayah` doc.
SearchDoc? ayahDoc(Map<String, Object?> row) {
  final s = row['surah'] as int?;
  final a = row['ayah'] as int?;
  final text = (row['text_uthmani'] as String?)?.trim() ?? '';
  if (s == null || a == null || text.isEmpty) return null;
  return SearchDoc(
    docKey: 'ayah:$s:$a',
    kind: SearchKind.ayah,
    ref: {'s': s, 'a': a},
    title: ayahTitle(s, a),
    body: text,
    weight: weightFor(SearchKind.ayah),
  );
}

/// `tafsir_entries` row `{id, surah, ayah_from, ayah_to, source, text,
/// asbab_nuzul_excerpt}` → a `tafsir` doc.
SearchDoc? tafsirDoc(Map<String, Object?> row) {
  final id = row['id'];
  final s = row['surah'] as int?;
  final af = row['ayah_from'] as int?;
  final at = row['ayah_to'] as int?;
  final src = (row['source'] as String?)?.trim() ?? '';
  final text = (row['text'] as String?)?.trim() ?? '';
  if (id == null || s == null || af == null || text.isEmpty) return null;
  final asbab = (row['asbab_nuzul_excerpt'] as String?)?.trim() ?? '';
  return SearchDoc(
    docKey: 'tafsir:$id',
    kind: SearchKind.tafsir,
    ref: {'id': id, 's': s, 'af': af, 'at': at ?? af, if (src.isNotEmpty) 'src': src},
    title: oneLine(
        '${src.isEmpty ? 'تفسير' : src} · ${surahName(s)} ${ayahRange(af, at)}'),
    body: asbab.isEmpty ? text : '$text\n\n$asbab',
    weight: weightFor(SearchKind.tafsir),
  );
}
