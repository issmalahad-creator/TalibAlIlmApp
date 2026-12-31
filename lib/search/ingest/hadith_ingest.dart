import '../search_doc.dart';
import '../search_kind.dart';
import 'ingest_util.dart';

/// `nawawi_hadiths` row `{id, hadith_text, commentary_text}` → a `hadith` doc.
/// Al-Arbaʿīn al-Nawawiyyah — `id` is the canonical hadith number (1..42).
SearchDoc? hadithDoc(Map<String, Object?> row) {
  final id = row['id'] as int?;
  final hadith = (row['hadith_text'] as String?)?.trim() ?? '';
  if (id == null || hadith.isEmpty) return null;
  final commentary = (row['commentary_text'] as String?)?.trim() ?? '';
  return SearchDoc(
    docKey: 'hadith:$id',
    kind: SearchKind.hadith,
    ref: {'id': id},
    title: 'الحديث ${arDigits(id)} — الأربعون النووية',
    body: commentary.isEmpty ? hadith : '$hadith\n\n$commentary',
    weight: weightFor(SearchKind.hadith),
  );
}
