import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:talib_alilm_app/services/books/arabic_search_normalizer.dart';

import 'arabic_search_reference.dart';

/// D2: the Dart normalizer must equal tool/build_book_packs.py's
/// search_normalize(), which built the packs' FTS5 index.
void main() {
  test('matches the Python builder on its fixture', () {
    final cases = jsonDecode(File('test/fixtures/arabic_normalize_cases.json').readAsStringSync()) as List;
    expect(cases, isNotEmpty);
    for (final c in cases) {
      expect(arabicSearchNormalize(c['in'] as String), c['out'], reason: c['in'] as String);
    }
  });

  test('unifies alef, yaa, taa marbuta, hamza seats; drops tashkeel and tatweel', () {
    expect(arabicSearchNormalize('إِيَّاكَ'), 'اياك');
    expect(arabicSearchNormalize('هُدًى'), 'هدي');
    expect(arabicSearchNormalize('التـــوبة'), 'التوبه');
    expect(arabicSearchNormalize('مسؤول ومسئول'), 'مسوول ومسيول');
  });

  test('findNormalized maps a match back to the raw text', () {
    const raw = 'قَالَ: «التَّوْبَةُ النَّصُوحُ» هِيَ';
    final at = findNormalized(raw, 'التوبه النصوح');
    expect(at, isNotNull);
    expect(raw.substring(at!.$1, at.$2), 'التَّوْبَةُ النَّصُوحُ');
    expect(findNormalized(raw, 'غائب'), isNull);
  });

  test('Arabic-Indic digits search as the books\' 0-9', () {
    expect(arabicSearchNormalize('حديث ٤٠'), 'حديث 40');
    expect(arabicSearchNormalize('١٢٣ ۴۵۶ 789'), '123 456 789');
    final at = findNormalized('رواه في الجزء ١٨ ص ٥٢٣', '18 ص 523');
    expect(at, isNotNull);
  });

  test('a question mark, Latin or Arabic, is only a separator', () {
    expect(arabicSearchNormalize('الصبر?'), 'الصبر');
    expect(arabicSearchNormalize('الصبر؟'), 'الصبر');
    expect(arabicSearchNormalize('?'), '');
  });

  test('NormalizedText: one pass gives what the per-word scan gave', () {
    final texts = [
      for (final c in jsonDecode(File('test/fixtures/arabic_normalize_cases.json').readAsStringSync()) as List)
        c['in'] as String,
      'قَالَ: «التَّوْبَةُ النَّصُوحُ» هِيَ',
      'x😀y التوبة 😀 ',
      '\u064Bبداية بعلامة، ونهاية بعلامة\u064B\u0651',
      'حديث ٤٠ ثم حديث 40',
      '',
      '  ،، ؟ ? ',
    ];
    for (final t in texts) {
      final norm = NormalizedText(t);
      expect(norm.normalized, arabicSearchNormalize(t), reason: t);
      final words = norm.normalized.split(' ').where((w) => w.isNotEmpty).toList();
      for (final needle in [...words, words.join(' '), 'غائب', if (words.length > 1) '${words[0]} ${words[1]}']) {
        expect(norm.find(needle), referenceFind(t, needle), reason: '$t / $needle');
      }
    }
  });
}
