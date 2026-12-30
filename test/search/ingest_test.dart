import 'package:flutter_test/flutter_test.dart';
import 'package:talib_alilm_app/repositories/quran_corpus_repository.dart'
    show AyahCorpusEntry;
import 'package:talib_alilm_app/search/ingest/ingest.dart';
import 'package:talib_alilm_app/search/search_doc.dart';
import 'package:talib_alilm_app/search/search_kind.dart';

/// S1-c — golden tests: one sample row (or decoded entry) per source →
/// expected `SearchDoc` fields. Diacritic folding for `body_norm` happens in
/// S1-d, not here.
void main() {
  group('quran', () {
    test('ayahDoc', () {
      final d = ayahDoc({
        'surah': 2,
        'ayah': 255,
        'text_uthmani': 'ٱللَّهُ لَآ إِلَٰهَ إِلَّا هُوَ ٱلْحَىُّ ٱلْقَيُّومُ',
      })!;
      expect(d.docKey, 'ayah:2:255');
      expect(d.kind, SearchKind.ayah);
      expect(d.ref, {'s': 2, 'a': 255});
      expect(d.title, 'البقرة ٢٥٥');
      expect(d.body, startsWith('ٱللَّهُ'));
      expect(d.weight, 1.5);
      expect(d.userId, isNull);
    });

    test('ayahDoc rejects a blank/# incomplete row', () {
      expect(ayahDoc({'surah': 2, 'ayah': 1, 'text_uthmani': '   '}), isNull);
      expect(ayahDoc({'surah': 2, 'text_uthmani': 'x'}), isNull);
    });

    test('tafsirDoc, single ayah + asbab excerpt appended', () {
      final d = tafsirDoc({
        'id': 77,
        'surah': 18,
        'ayah_from': 10,
        'ayah_to': 10,
        'source': 'ابن كثير',
        'text': 'قوله تعالى ...',
        'asbab_nuzul_excerpt': 'نزلت في ...',
      })!;
      expect(d.docKey, 'tafsir:77');
      expect(d.kind, SearchKind.tafsir);
      expect(d.ref, {'id': 77, 's': 18, 'af': 10, 'at': 10, 'src': 'ابن كثير'});
      expect(d.title, 'ابن كثير · الكهف ١٠');
      expect(d.body, 'قوله تعالى ...\n\nنزلت في ...');
      expect(d.weight, 1.2);
    });

    test('tafsirDoc, ayah range', () {
      final d = tafsirDoc({
        'id': 5,
        'surah': 2,
        'ayah_from': 1,
        'ayah_to': 5,
        'source': 'السعدي',
        'text': '...',
      })!;
      expect(d.title, 'السعدي · البقرة ١-٥');
      expect(d.ref['at'], 5);
    });
  });

  test('hadithDoc', () {
    final d = hadithDoc({
      'id': 1,
      'hadith_text': 'إنما الأعمال بالنيات ...',
      'commentary_text': 'هذا الحديث أصل عظيم ...',
    })!;
    expect(d.docKey, 'hadith:1');
    expect(d.kind, SearchKind.hadith);
    expect(d.ref, {'id': 1});
    expect(d.title, 'الحديث ١ — الأربعون النووية');
    expect(d.body, contains('إنما الأعمال'));
    expect(d.body, contains('أصل عظيم'));
    expect(d.weight, 1.3);
  });

  group('corpus per-ayah entries', () {
    test('saying with narrator → author line', () {
      final d = corpusDoc(2, 45, 0,
          const AyahCorpusEntry(
              domain: 'sayings',
              label: 'أثر عن ابن عباس',
              author: 'ابن عباس',
              text: 'الصبر صبران ...'))!;
      expect(d.docKey, 'saying:2:45:0');
      expect(d.kind, SearchKind.saying);
      expect(d.ref, {'s': 2, 'a': 45, 'by': 'ابن عباس'});
      expect(d.title, 'أثر عن ابن عباس · البقرة ٤٥');
      expect(d.body, 'الصبر صبران ...\n— ابن عباس');
      expect(d.weight, 1.0);
    });

    test('domain → kind mapping + fallback label', () {
      for (final (domain, kind) in const [
        ('asbab', SearchKind.asbab),
        ('iraab', SearchKind.irab),
        ('nasekh', SearchKind.nasekh),
        ('ghareeb', SearchKind.wordMeaning),
        ('notes', SearchKind.benefit),
        ('similar', SearchKind.similar),
        ('sayings', SearchKind.saying),
      ]) {
        expect(corpusKind(domain), kind);
        final d = corpusDoc(1, 1, 3,
            AyahCorpusEntry(domain: domain, label: '', text: 'نص'))!;
        expect(d.kind, kind);
        expect(d.docKey, '${kind.key}:1:1:3');
        expect(d.title, endsWith('· الفاتحة ١'));
      }
      expect(corpusKind('unknown'), isNull);
    });

    test('empty text → null', () {
      expect(
          corpusDoc(1, 1, 0,
              const AyahCorpusEntry(domain: 'notes', label: '', text: '  ')),
          isNull);
    });
  });

  test('fatwaDoc', () {
    final d = fatwaDoc({
      'id': 12,
      'title': 'حكم كذا',
      'question': 'ما حكم ...؟',
      'answer': 'الجواب ...',
      'ref': '٦٦٦',
    })!;
    expect(d.docKey, 'fatwa:12');
    expect(d.kind, SearchKind.fatwa);
    expect(d.title, 'حكم كذا');
    expect(d.body, 'ما حكم ...؟\n\nالجواب ...');
    expect(d.ref, {'id': 12, 'ref': '٦٦٦'});
  });

  test('topicDoc — low weight, name is both title and body', () {
    final d = topicDoc({'id': 4, 'name': 'الصبر', 'parent_id': 1})!;
    expect(d.docKey, 'topic:4');
    expect(d.kind, SearchKind.topic);
    expect(d.title, 'الصبر');
    expect(d.body, 'الصبر');
    expect(d.ref, {'id': 4, 'parent': 1});
    expect(d.weight, 0.7);
  });

  group('user notes carry userId + land in myNotes', () {
    test('turathAnnotationDoc', () {
      final d = turathAnnotationDoc({
        'id': 9,
        'book_id': 3,
        'book_name': 'زاد المعاد',
        'page_number': 120,
        'selected_text': 'قال المؤلف',
        'note_body': 'فائدة مهمة',
      })!;
      expect(d.docKey, 'userNote:9');
      expect(d.kind, SearchKind.userNote);
      expect(d.userId, kLocalUser);
      expect(d.kind.isUserContent, isTrue);
      expect(d.title, 'زاد المعاد · ص ١٢٠');
      expect(d.body, 'قال المؤلف\nفائدة مهمة');
    });

    test('ayahStudyDoc', () {
      final d = ayahStudyDoc({
        'id': 2,
        'surah': 12,
        'ayah': 18,
        'topic': 'الصبر الجميل',
        'body': 'خاطرة ...',
      })!;
      expect(d.docKey, 'ayahStudy:2');
      expect(d.ref, {'id': 2, 's': 12, 'a': 18});
      expect(d.title, 'يوسف ١٨ — الصبر الجميل');
      expect(d.userId, kLocalUser);
    });

    test('turathQuoteDoc keeps author + note', () {
      final d = turathQuoteDoc({
        'id': 5,
        'book_id': 1,
        'book_name': 'مدارج السالكين',
        'author_name': 'ابن القيم',
        'page_number': 44,
        'quoted_text': 'المحبة ...',
        'note': 'تعليقي',
      })!;
      expect(d.body, 'المحبة ...\n— ابن القيم\nتعليقي');
      expect(d.title, 'مدارج السالكين · ص ٤٤');
    });

    test('turathBenefitDoc / turathNoteDoc basics', () {
      expect(turathNoteDoc({'id': 1, 'book_name': 'ك', 'page_number': 2, 'note': 'ن'})!.docKey,
          'turathNote:1');
      final b = turathBenefitDoc({'id': 7, 'text': 'فائدة', 'topic': 'العلم'})!;
      expect(b.docKey, 'turathBenefit:7');
      expect(b.title, 'العلم');
      expect(b.userId, kLocalUser);
    });
  });

  test('conceptDoc — app content, no userId; title + def + blocks', () {
    final d = conceptDoc({
      'id': 'nahw.fael',
      'domain': 'nahw',
      'title_ar': 'الفاعل',
      'short_def_ar': 'اسم مرفوع ...',
      'blocks_json': '[{"kind":"explanation","text_ar":"شرح ..."},'
          '{"kind":"example","text_ar":"مثال ..."}]',
      'source_ref_ids_json': '[]',
      'status': 'authored',
    })!;
    expect(d.docKey, 'concept:nahw.fael');
    expect(d.kind, SearchKind.concept);
    expect(d.userId, isNull);
    expect(d.title, 'الفاعل');
    expect(d.body, 'اسم مرفوع ...\nشرح ...\nمثال ...');
  });

  test('conceptDoc — non-authored / empty → null', () {
    expect(
        conceptDoc({
          'id': 'x',
          'domain': 'nahw',
          'title_ar': 'x',
          'blocks_json': '[]',
          'source_ref_ids_json': '[]',
          'status': 'stub',
        }),
        isNull);
  });
}
