import '../../models/quran_learning.dart' show LearningConcept;
import '../search_doc.dart';
import '../search_kind.dart';
import 'ingest_util.dart';

/// The searcher's own writing — `turath_annotations` notes, the ayah study
/// notebook, Turath notes / quotes / benefits — plus the app-authored
/// `knowledge_concepts` cards.
///
/// User docs carry `userId: kLocalUser` (→ the personalisation boost + the
/// "ملاحظاتي" group). `concept` is app content, so `userId` stays null.

String _bookPage(Object? bookName, Object? page) => oneLine([
      (bookName as String?)?.trim() ?? '',
      if (page != null) 'ص ${arDigits(page)}',
    ].where((x) => x.isNotEmpty).join(' · '));

/// `turath_annotations` (only rows with a real `note_body` or `selected_text`).
SearchDoc? turathAnnotationDoc(Map<String, Object?> row) {
  final id = row['id'];
  final note = (row['note_body'] as String?)?.trim() ?? '';
  final sel = (row['selected_text'] as String?)?.trim() ?? '';
  if (id == null || (note.isEmpty && sel.isEmpty)) return null;
  return SearchDoc(
    docKey: 'userNote:$id',
    kind: SearchKind.userNote,
    ref: {'id': id, 'book_id': row['book_id'], 'page': row['page_number']},
    title: _bookPage(row['book_name'], row['page_number']),
    body: [sel, note].where((x) => x.isNotEmpty).join('\n'),
    userId: kLocalUser,
    weight: weightFor(SearchKind.userNote),
  );
}

/// `ayah_study_entries` — the per-ayah study notebook.
SearchDoc? ayahStudyDoc(Map<String, Object?> row) {
  final id = row['id'];
  final s = row['surah'] as int?;
  final a = row['ayah'] as int?;
  final body = (row['body'] as String?)?.trim() ?? '';
  if (id == null || s == null || a == null || body.isEmpty) return null;
  final topic = (row['topic'] as String?)?.trim() ?? '';
  return SearchDoc(
    docKey: 'ayahStudy:$id',
    kind: SearchKind.ayahStudy,
    ref: {'id': id, 's': s, 'a': a},
    title: oneLine([ayahTitle(s, a), if (topic.isNotEmpty) '— $topic'].join(' ')),
    body: body,
    userId: kLocalUser,
    weight: weightFor(SearchKind.ayahStudy),
  );
}

/// `turath_notes` `{id, book_id, book_name, page_number, selected_text, note}`.
SearchDoc? turathNoteDoc(Map<String, Object?> row) {
  final id = row['id'];
  final note = (row['note'] as String?)?.trim() ?? '';
  final sel = (row['selected_text'] as String?)?.trim() ?? '';
  if (id == null || (note.isEmpty && sel.isEmpty)) return null;
  return SearchDoc(
    docKey: 'turathNote:$id',
    kind: SearchKind.turathNote,
    ref: {'id': id, 'book_id': row['book_id'], 'page': row['page_number']},
    title: _bookPage(row['book_name'], row['page_number']),
    body: [sel, note].where((x) => x.isNotEmpty).join('\n'),
    userId: kLocalUser,
    weight: weightFor(SearchKind.turathNote),
  );
}

/// `turath_quotes` `{id, book_id, book_name, author_name, volume, page_number,
/// quoted_text, note}`.
SearchDoc? turathQuoteDoc(Map<String, Object?> row) {
  final id = row['id'];
  final quote = (row['quoted_text'] as String?)?.trim() ?? '';
  if (id == null || quote.isEmpty) return null;
  final note = (row['note'] as String?)?.trim() ?? '';
  final author = (row['author_name'] as String?)?.trim() ?? '';
  return SearchDoc(
    docKey: 'turathQuote:$id',
    kind: SearchKind.turathQuote,
    ref: {'id': id, 'book_id': row['book_id'], 'page': row['page_number']},
    title: _bookPage(row['book_name'], row['page_number']),
    body: [
      quote,
      if (author.isNotEmpty) '— $author',
      if (note.isNotEmpty) note,
    ].join('\n'),
    userId: kLocalUser,
    weight: weightFor(SearchKind.turathQuote),
  );
}

/// `turath_benefits` `{id, text, topic, source_book_name, source_page_number}`.
SearchDoc? turathBenefitDoc(Map<String, Object?> row) {
  final id = row['id'];
  final text = (row['text'] as String?)?.trim() ?? '';
  if (id == null || text.isEmpty) return null;
  final topic = (row['topic'] as String?)?.trim() ?? '';
  final book = (row['source_book_name'] as String?)?.trim() ?? '';
  return SearchDoc(
    docKey: 'turathBenefit:$id',
    kind: SearchKind.turathBenefit,
    ref: {
      'id': id,
      if (row['source_book_id'] != null) 'book_id': row['source_book_id'],
      if (row['source_quote_id'] != null) 'quote_id': row['source_quote_id'],
    },
    title: oneLine(topic.isNotEmpty ? topic : (book.isNotEmpty ? book : 'فائدة')),
    body: text,
    userId: kLocalUser,
    weight: weightFor(SearchKind.turathBenefit),
  );
}

/// `knowledge_concepts` row → a `concept` doc. Decoded via the existing
/// [LearningConcept.fromRow] (drift-proof). App content → `userId` null.
SearchDoc? conceptDoc(Map<String, Object?> row) {
  final LearningConcept c;
  try {
    c = LearningConcept.fromRow(row);
  } catch (_) {
    return null;
  }
  if (c.id.isEmpty || c.status != 'authored') return null;
  final parts = <String>[
    if ((c.shortDefAr ?? '').trim().isNotEmpty) c.shortDefAr!.trim(),
    for (final b in c.blocks)
      if ((b.textAr ?? '').trim().isNotEmpty) b.textAr!.trim(),
  ];
  if (parts.isEmpty) return null;
  return SearchDoc(
    docKey: 'concept:${c.id}',
    kind: SearchKind.concept,
    ref: {'id': c.id, 'domain': c.domain},
    title: oneLine(c.titleAr.isEmpty ? c.id : c.titleAr),
    body: parts.join('\n'),
    weight: weightFor(SearchKind.concept),
  );
}
