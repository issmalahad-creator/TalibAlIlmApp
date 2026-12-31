import 'package:flutter_test/flutter_test.dart';
import 'package:talib_alilm_app/search/quran_ref_parser.dart';
import 'package:talib_alilm_app/search/search_types.dart';

void main() {
  group('Quran references', () {
    test('N:M numeric', () {
      expect(parseReference('2:255').quran, const QuranRef(2, 255));
      expect(parseReference('  18 : 10 ').quran, const QuranRef(18, 10));
      expect(parseReference('١١٤:٦').quran, const QuranRef(114, 6)); // Arabic-Indic
      expect(parseReference('۱۲:۵').quran, const QuranRef(12, 5)); // Persian digits
    });

    test('name + number', () {
      expect(parseReference('البقرة 255').quran, const QuranRef(2, 255));
      expect(parseReference('البقرة ٢٥٥').quran, const QuranRef(2, 255));
      expect(parseReference('الكهف:10').quran, const QuranRef(18, 10));
      expect(parseReference('آل عمران 5').quran, const QuranRef(3, 5)); // spaced name
      expect(parseReference('الفاتحة ١').quran, const QuranRef(1, 1));
    });

    test('with سورة / آية connective words', () {
      expect(parseReference('سورة الكهف آية ١٠').quran, const QuranRef(18, 10));
      expect(parseReference('سورة البقرة ٢٥٥').quran, const QuranRef(2, 255));
      expect(parseReference('سورة 2 اية 255').quran, const QuranRef(2, 255));
      expect(parseReference('سورة الإخلاص').quran, const QuranRef(112)); // whole surah
      expect(parseReference('سورة 114').quran, const QuranRef(114));
    });

    test('out-of-range is NOT a reference (falls through to text search)', () {
      expect(parseReference('البقرة 999').isEmpty, isTrue); // 286 ayat
      expect(parseReference('200:1').isEmpty, isTrue); // no surah 200
      expect(parseReference('2:0').isEmpty, isTrue);
    });

    test('a bare surah name or lone number is NOT a reference', () {
      expect(parseReference('البقرة').isEmpty, isTrue);
      expect(parseReference('الرحمن').isEmpty, isTrue);
      expect(parseReference('255').isEmpty, isTrue);
      expect(parseReference('الصبر').isEmpty, isTrue);
    });

    test('unknown surah name', () {
      expect(parseReference('كتاب التوحيد 3').isEmpty, isTrue);
    });
  });

  group('Hadith references', () {
    test('recognised forms, 1..42', () {
      expect(parseReference('الحديث 40').hadith, const HadithRef(40));
      expect(parseReference('حديث ٤٢').hadith, const HadithRef(42));
      expect(parseReference('حديث النووي 1').hadith, const HadithRef(1));
      expect(parseReference('النووي ١٣').hadith, const HadithRef(13));
    });

    test('out of range / ambiguous', () {
      expect(parseReference('الحديث 43').isEmpty, isTrue);
      expect(parseReference('الحديث 0').isEmpty, isTrue);
      expect(parseReference('حديث الإفك').isEmpty, isTrue); // no number
      expect(parseReference('40').isEmpty, isTrue);
    });
  });

  test('empty / whitespace', () {
    expect(parseReference('').isEmpty, isTrue);
    expect(parseReference('   ').isEmpty, isTrue);
  });
}
