import 'package:flutter_test/flutter_test.dart';
import 'package:talib_alilm_app/data/arabic_curriculum.dart';
import 'package:talib_alilm_app/repositories/milestone_repository.dart';
import 'package:talib_alilm_app/screens/arabic_alphabet_lesson_screen.dart';
import 'package:talib_alilm_app/utils/month.dart';
import 'package:talib_alilm_app/widgets/celebration_overlay.dart';

// FIX_PLAN HFZ-P2 and KNW-P1.
void main() {
  group('certificateDateFor', () {
    test('a reopened certificate keeps the day it was earned', () {
      final m = Milestone(
        id: 1,
        pillar: 'quran',
        milestoneType: 'surah',
        title: 'شهادة سورة الفاتحة',
        achievedDate: '1447-09-15',
        certificateShared: true,
      );
      expect(certificateDateFor(m), '1447-09-15');
    });

    test('falls back to today only when no date is stored', () {
      final m = Milestone(
        id: 2,
        pillar: 'quran',
        milestoneType: 'surah',
        title: 'شهادة',
        certificateShared: false,
      );
      expect(certificateDateFor(m), todayDate());
    });
  });

  group('alphabetLearnedCount', () {
    test('ignores the keys of the other four stages', () {
      final learned = <String>{
        'alphabet_${arabicAlphabet[0].letter}',
        'alphabet_${arabicAlphabet[1].letter}',
        for (var i = 0; i < 30; i++) 'vocab_$i',
        'reading_1',
        'grammar_1',
        'quranic_text_1',
      };
      expect(alphabetLearnedCount(learned), 2);
    });

    test('never exceeds the number of letters', () {
      final learned = <String>{
        for (final l in arabicAlphabet) 'alphabet_${l.letter}',
        'alphabet_not_a_letter',
      };
      expect(alphabetLearnedCount(learned), arabicAlphabet.length);
    });
  });
}
