import '../../repositories/quran_corpus_repository.dart' show AyahCorpusEntry;
import '../search_doc.dart';
import '../search_kind.dart';
import 'ingest_util.dart';

/// The seven per-ayah "العلوم المرتبطة" corpus domains, plus the two
/// standalone corpus tables (`quran_fatwa`, `quran_topic`).
///
/// The per-ayah datasets are decoded by
/// `QuranCorpusRepository.corpusEntriesForAyah` (one place, drift-proof —
/// S1-d calls it and hands each `AyahCorpusEntry` here). This file only maps
/// an already-decoded entry to a `SearchDoc`.

/// `AyahCorpusEntry.domain` → the matching [SearchKind].
SearchKind? corpusKind(String domain) => switch (domain) {
      'asbab' => SearchKind.asbab,
      'iraab' => SearchKind.irab,
      'nasekh' => SearchKind.nasekh,
      'ghareeb' => SearchKind.wordMeaning,
      'notes' => SearchKind.benefit,
      'similar' => SearchKind.similar,
      'sayings' => SearchKind.saying,
      _ => null,
    };

const Map<SearchKind, String> _domainLabel = {
  SearchKind.asbab: 'أسباب النزول',
  SearchKind.irab: 'إعراب',
  SearchKind.nasekh: 'الناسخ والمنسوخ',
  SearchKind.wordMeaning: 'غريب القرآن',
  SearchKind.benefit: 'فائدة',
  SearchKind.similar: 'المتشابهات',
  SearchKind.saying: 'أثر',
};

/// One decoded corpus entry for `(surah, ayah)` at list position [idx].
SearchDoc? corpusDoc(int surah, int ayah, int idx, AyahCorpusEntry e) {
  final kind = corpusKind(e.domain);
  final body = e.text.trim();
  if (kind == null || body.isEmpty) return null;
  final label = e.label.trim();
  final head = label.isEmpty ? _domainLabel[kind]! : label;
  final author = e.author?.trim() ?? '';
  return SearchDoc(
    docKey: '${kind.key}:$surah:$ayah:$idx',
    kind: kind,
    ref: {'s': surah, 'a': ayah, if (author.isNotEmpty) 'by': author},
    title: oneLine('$head · ${ayahTitle(surah, ayah)}'),
    body: author.isEmpty ? body : '$body\n— $author',
    weight: weightFor(kind),
  );
}

/// `quran_fatwa` row `{id, title, question, answer, ref}` → a `fatwa` doc.
SearchDoc? fatwaDoc(Map<String, Object?> row) {
  final id = row['id'];
  final title = (row['title'] as String?)?.trim() ?? '';
  final q = (row['question'] as String?)?.trim() ?? '';
  final a = (row['answer'] as String?)?.trim() ?? '';
  if (id == null || (q.isEmpty && a.isEmpty)) return null;
  return SearchDoc(
    docKey: 'fatwa:$id',
    kind: SearchKind.fatwa,
    ref: {'id': id, if (row['ref'] != null) 'ref': row['ref']},
    title: oneLine(title.isEmpty ? 'فتوى' : title),
    body: [q, a].where((x) => x.isNotEmpty).join('\n\n'),
    weight: weightFor(SearchKind.fatwa),
  );
}

/// `quran_topic` row `{id, name, parent_id}` → a low-weight `topic` doc
/// (a navigation aid; the 19k topic→ayah links are the S-2 one-hop value).
SearchDoc? topicDoc(Map<String, Object?> row) {
  final id = row['id'];
  final name = (row['name'] as String?)?.trim() ?? '';
  if (id == null || name.isEmpty) return null;
  return SearchDoc(
    docKey: 'topic:$id',
    kind: SearchKind.topic,
    ref: {'id': id, if (row['parent_id'] != null) 'parent': row['parent_id']},
    title: name,
    body: name,
    weight: weightFor(SearchKind.topic),
  );
}
