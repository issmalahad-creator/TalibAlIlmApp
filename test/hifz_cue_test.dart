import 'package:flutter_test/flutter_test.dart';
import 'package:talib_alilm_app/services/hifz/hifz_cue.dart';

void main() {
  const ayah = 'قُلْ هُوَ اللَّهُ أَحَدٌ';

  test('first word cue, then one more word per tap', () {
    expect(hifzCueText(ayah, HifzHideLevel.firstWord), 'قُلْ …');
    expect(
      hifzCueText(ayah, HifzHideLevel.firstWord, revealedWords: 1),
      'قُلْ هُوَ …',
    );
    expect(hifzCueText(ayah, HifzHideLevel.firstWord, revealedWords: 3), ayah);
    expect(hifzCueComplete(ayah, HifzHideLevel.firstWord, 2), isFalse);
    expect(hifzCueComplete(ayah, HifzHideLevel.firstWord, 3), isTrue);
  });

  test('first letters cue keeps vowel marks and the joining tail', () {
    expect(hifzCueText(ayah, HifzHideLevel.firstLetters), 'قُـ هُـ ا أَ');
    expect(
      hifzCueText(ayah, HifzHideLevel.firstLetters, revealedWords: 2),
      'قُلْ هُوَ ا أَ',
    );
  });

  test('all hidden shows nothing until a tap', () {
    expect(hifzCueText(ayah, HifzHideLevel.all), '…');
    expect(hifzCueText(ayah, HifzHideLevel.all, revealedWords: 1), 'قُلْ …');
    expect(hifzCueComplete(ayah, HifzHideLevel.all, 4), isTrue);
  });

  test('word count ignores extra spaces', () {
    expect(hifzWordCount(' قُلْ  هُوَ '), 2);
  });
}
