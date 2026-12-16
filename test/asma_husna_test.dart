import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:talib_alilm_app/l10n/basic_translations.dart';
import 'package:talib_alilm_app/models/asma_husna.dart';

/// «أسماء الله الحسنى» — guards what tool/asma/build_asma.py promised:
/// Ibn Uthaymeen's 81 + 18 names, every ayah exactly the app's mushaf text,
/// every Sunnah name with the source he gives and a hadith that holds it.
void main() {
  final data = AsmaHusnaData.fromJson(
      jsonDecode(File(AsmaHusnaData.assetPath).readAsStringSync()) as Map<String, dynamic>);

  final quran = <String, String>{};
  for (final line in File('assets/quran/quran-uthmani.txt').readAsLinesSync()) {
    final p = line.split('|');
    if (p.length >= 3) quran['${p[0]}:${p[1]}'] = p.sublist(2).join('|');
  }

  test('81 names from the Quran and 18 from the Sunnah, numbered 1–99', () {
    expect(data.fromQuran.length, 81);
    expect(data.fromSunnah.length, 18);
    expect([for (final n in data.names) n.number], List.generate(99, (i) => i + 1));
    expect(data.names.map((n) => n.name).toSet().length, 99);
    expect(File(AsmaHusnaData.assetPath).lengthSync(), lessThan(100 * 1024));
  });

  test('every ayah is exactly the app mushaf text', () {
    for (final n in data.fromQuran) {
      final a = n.ayah!;
      expect(a.text, quran['${a.surah}:${a.ayah}'], reason: n.name);
    }
  });

  test('every Sunnah name has its source; the book and his notes are there', () {
    for (final n in data.fromSunnah) {
      expect(n.source, isNotNull, reason: n.name);
      expect(n.source!.trim(), isNotEmpty, reason: n.name);
    }
    expect(data.turathBook, 8874);
  });

  test('every Sunnah name has a hadith that holds it; outside the two Sahihs, al-Albani\'s grade', () {
    const sahihayn = {'صحيح البخاري', 'صحيح مسلم'};
    for (final n in data.fromSunnah) {
      final h = n.hadith;
      expect(h, isNotNull, reason: n.name);
      expect(h!.text.length, greaterThan(8), reason: n.name);
      if (!sahihayn.contains(h.book)) {
        expect(h.grade, isNotNull, reason: n.name);
        expect(h.grade!.grade, anyOf(startsWith('صحيح'), startsWith('حسن')), reason: n.name);
      }
    }
  });

  test('the notes are his words', () {
    expect(data.noteWeak, contains('ضعيف'));
    expect(data.noteCount, contains('الحفي'));
  });

  test('screen strings are in all 13 languages', () {
    const langs = ['ar', 'en', 'am', 'fr', 'sw', 'ur', 'tr', 'id', 'bn', 'ha', 'so', 'fa', 'ms'];
    for (final k in ['feat_asma_husna', 'asma_loading', 'asma_load_error', 'asma_intro_title', 'asma_from_quran', 'asma_from_sunnah', 'asma_source_label', 'asma_albani_grade']) {
      for (final l in langs) {
        expect(basicText(k, l), isNot(k), reason: '$k/$l');
      }
    }
  });
}
