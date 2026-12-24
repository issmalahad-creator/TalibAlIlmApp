import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:talib_alilm_app/services/tts/text_sources/quran_verse_matcher.dart';
import 'package:talib_alilm_app/services/tts/text_sources/readable_text_source.dart';

/// The computer voice never recites the Quran, however the book prints it.
void main() {
  final raw = File('assets/quran/quran-uthmani.txt').readAsStringSync();
  final quran = QuranVerseMatcher.fromUthmani(raw);
  String spoken(String text) => splitIntoPlayableParagraphs(text, quran: quran).join(' ');

  test('verses in quotation marks, round brackets, or with no mark', () {
    expect(spoken('قال تعالى: "وأقيموا الصلاة وآتوا الزكاة" وهذا أمر.'), 'قال تعالى: آيةٌ كريمة وهذا أمر.');
    expect(spoken('لقوله تعالى: (إنما وليكم الله ورسوله) فتأمل.'), 'لقوله تعالى: آيةٌ كريمة فتأمل.');
    expect(spoken('وقال تعالى ففروا إلى الله [الذاريات: ٥٠] ثم بيّن.'), isNot(contains('ففروا')));
    expect(spoken('ومعلوم أن من يتق الله يجعل له مخرجا ويرزقه من حيث لا يحتسب فتأمل.'), isNot(contains('مخرجا')));
  });

  test('today\'s spelling and the Uthmani spelling are the same words', () {
    for (final verse in const [
      'يا أيها الذين آمنوا لا تأكلوا الربا أضعافا مضاعفة',
      'لا تأكلوا الربوا أضعافا مضاعفة',
      'والليل إذا يغشى والنهار إذا تجلى',
      'ولكن رسول الله وخاتم النبيين',
      'حافظوا على الصلوات والصلاة الوسطى',
      'ورفعنا لك ذكرك فإن مع العسر يسرا',
    ]) {
      expect(spoken('وفيه $verse انتهى.'), 'وفيه آيةٌ كريمة انتهى.', reason: verse);
    }
  });

  test('a misprinted word does not let the rest of the verse through', () {
    final out = spoken('قال: الله لا إله إلا هو الحي القيوم لا تأخده سنة ولا نوم له ما في السماوات. ثم قال.');
    expect(out, isNot(contains('سنة')));
    expect(out, contains('ثم قال.'));
  });

  test('the end of a verse from the page before, however short', () {
    expect(spoken('غفور رحيم﴾ [البقرة: ١٧٣]. وفي هذا بيان.'), isNot(contains('غفور')));
    expect(spoken('كذا قال الشيخ غفور رحيم﴾ وفي هذا بيان.'), startsWith('كذا قال الشيخ آيةٌ كريمة'));
  });

  test('an unclosed bracket whose verse goes on past its line', () {
    final out = spoken('قال تعالى: ﴿وَاعْتَصِمُوا بِحَبْلِ\nاللَّهِ جَمِيعًا وَلَا تَفَرَّقُوا\nوهذا تفسيرها.');
    expect(out, isNot(contains('تَفَرَّقُوا')));
    expect(out, contains('وهذا تفسيرها.'));
  });

  test('verse after verse is announced once', () {
    expect(spoken('﴿قل هو الله أحد﴾ (١) ﴿الله الصمد﴾ (٢) وهي مكية.'), 'آيةٌ كريمة (2) وهي مكية.'.replaceAll('2', '٢'));
  });

  test('the author\'s own words are still read', () {
    for (final own in const [
      'بسم الله الرحمن الرحيم الحمد لله رب العالمين والصلاة والسلام على نبينا محمد.',
      'أشهد أن لا إله إلا الله وأن محمدا عبده ورسوله.',
      'وهو أعظم ما خلق الله من الأجرام.',
      'فلا يعصم منها إلا من شاء الله أن يعصمه.',
      'قال رسول الله صلى الله عليه وسلم: إنما الأعمال بالنيات.',
      'باب في أحكام الصلاة والزكاة والصيام والحج.',
    ]) {
      expect(spoken(own), own);
    }
  });

  test('every ayah of five words or more is recognised, bare', () {
    final missed = <String>[];
    for (final line in raw.split('\n')) {
      final parts = line.split('|');
      if (parts.length < 3) continue;
      // The file puts the basmala at the head of each surah's first ayah.
      final words = parts[2].trim().split(' ').skip(parts[1] == '1' && parts[0] != '1' && parts[0] != '9' ? 4 : 0);
      if (words.length >= 5 && quran.find(words.join(' ')).isEmpty) missed.add('${parts[0]}:${parts[1]}');
    }
    // Nearly all of their words are phrases every author uses («لا إله إلا
    // هو», «رب العالمين»); announced or in brackets they are left out too.
    expect(missed, ['2:163', '26:23']);
  });
}
