import 'package:flutter_test/flutter_test.dart';
import 'package:talib_alilm_app/search/query_analyzer.dart';
import 'package:talib_alilm_app/search/search_kind.dart';
import 'package:talib_alilm_app/search/search_types.dart';

void main() {
  const qa = QueryAnalyzer();

  test('empty', () {
    final p = qa.analyze('   ');
    expect(p.intent, QueryIntent.freeText);
    expect(p.normalized, '');
    expect(p.isReference, isFalse);
  });

  group('reference intent', () {
    test('quran', () {
      final p = qa.analyze('البقرة ٢٥٥');
      expect(p.intent, QueryIntent.reference);
      expect(p.quranRef, const QuranRef(2, 255));
      expect(p.hadithRef, isNull);
    });
    test('hadith', () {
      final p = qa.analyze('الحديث ٤٠');
      expect(p.intent, QueryIntent.reference);
      expect(p.hadithRef, const HadithRef(40));
    });
    test('a real text query is not a reference', () {
      expect(qa.analyze('الصبر الجميل').intent, QueryIntent.freeText);
    });
  });

  group('exact phrase', () {
    test('double quotes → normalised phrase + tokens', () {
      final p = qa.analyze('"الصبر الجميل"');
      expect(p.intent, QueryIntent.exactPhrase);
      expect(p.phrase, 'الصبر الجميل');
      expect(p.tokens, ['الصبر', 'الجميل']);
      expect(p.ftsTerms, ['الصبر', 'الجميل']);
    });
    test('guillemets', () {
      expect(qa.analyze('«إنما الأعمال»').intent, QueryIntent.exactPhrase);
    });
    test('diacritics folded in the phrase', () {
      expect(qa.analyze('"فَصَبْرٌ"').phrase, 'فصبر');
    });
  });

  group('field filters', () {
    test('author + remaining free text', () {
      final p = qa.analyze('المؤلف:ابن_القيم الصبر');
      expect(p.intent, QueryIntent.fieldFilter);
      expect(p.fieldFilters, {'author': 'ابن_القيم'});
      expect(p.normalized, 'الصبر');
      expect(p.tokens, ['الصبر']);
    });
    test('quoted value', () {
      final p = qa.analyze('كتاب:«زاد المعاد» فائدة');
      expect(p.fieldFilters, {'book': 'زاد المعاد'});
      expect(p.normalized, 'فائده'); // ئ is not folded by normalizeArabicForSearch
    });
    test('multiple filters', () {
      final p = qa.analyze('المؤلف:فلان النوع:حديث شيء');
      expect(p.fieldFilters['author'], 'فلان');
      expect(p.fieldFilters['kind'], 'حديث');
      expect(p.kinds, {SearchKind.hadith});
      expect(p.normalized, 'شيء');
    });
    test('english aliases', () {
      expect(qa.analyze('author:x y').fieldFilters, {'author': 'x'});
    });
    test('unknown prefix stays literal', () {
      final p = qa.analyze('foo:bar baz');
      expect(p.intent, QueryIntent.freeText);
      expect(p.fieldFilters, isEmpty);
      expect(p.normalized, contains('foo:bar'));
    });
  });

  group('free text', () {
    test('normalises + tokenises, drops 1-char noise', () {
      final p = qa.analyze('الصَّبْرُ و الصلاة');
      expect(p.intent, QueryIntent.freeText);
      expect(p.normalized, 'الصبر و الصلاه');
      expect(p.tokens, ['الصبر', 'الصلاه']); // 'و' dropped
      expect(p.ftsTerms, p.tokens);
    });
    test('punctuation around a word is dropped', () {
      expect(qa.analyze('الصبر?').tokens, ['الصبر']);
      expect(qa.analyze('الصبر؟').tokens, ['الصبر']);
      expect(qa.analyze('(الصوم، والحج).').tokens, ['الصوم', 'والحج']);
      expect(qa.analyze('?؟').tokens, isEmpty);
    });
    test('Arabic digits fold to ASCII digits', () {
      expect(qa.analyze('سنة ١٢٣').tokens, ['سنه', '123']);
    });
    test('a lone short query is kept', () {
      expect(qa.analyze('يا').tokens, ['يا']);
    });
    test('kinds filter from the caller is carried through', () {
      final p = qa.analyze('صبر', kinds: {SearchKind.ayah});
      expect(p.kinds, {SearchKind.ayah});
    });
  });
}
