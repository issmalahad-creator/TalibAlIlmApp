import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:talib_alilm_app/l10n/basic_translations.dart';
import 'package:talib_alilm_app/models/ruqya.dart';

/// «الرقية الشرعية» — guards the rules the data was built under
/// (tool/ruqya/build_ruqya.py): Quran text only from the app's mushaf,
/// every hadith with its number, every grade outside the two Sahihs
/// sahih/hasan by al-Albani, every scholar's line with its page.
void main() {
  final data = RuqyaData.fromJson(
      jsonDecode(File(RuqyaData.assetPath).readAsStringSync()) as Map<String, dynamic>);
  final items = [for (final s in data.sections) ...s.items];

  final quran = <String, String>{};
  for (final line in File('assets/quran/quran-uthmani.txt').readAsLinesSync()) {
    final p = line.split('|');
    if (p.length >= 3) quran['${p[0]}:${p[1]}'] = p.sublist(2).join('|');
  }

  test('asset is small and parses', () {
    expect(File(RuqyaData.assetPath).lengthSync(), lessThan(200 * 1024));
    expect(items.length, greaterThanOrEqualTo(40));
    expect(items.map((i) => i.id).toSet().length, items.length, reason: 'ids unique');
  });

  test('every ayah is exactly the app mushaf text', () {
    for (final i in items) {
      for (final a in i.ayat) {
        expect(a.text, quran['${a.surah}:${a.ayah}'], reason: '${i.id} ${a.surah}:${a.ayah}');
      }
    }
  });

  test('every item has a source; hadith outside the Sahihayn carry a sahih/hasan grade', () {
    for (final i in items) {
      switch (i.kind) {
        case RuqyaKind.quran:
          expect(i.ayat, isNotEmpty, reason: i.id);
        case RuqyaKind.hadith:
          expect(i.refs, isNotEmpty, reason: i.id);
          expect(i.text ?? i.how, isNotNull, reason: i.id);
          final sahihayn = i.refs.any((r) => r.collection == 'bukhari' || r.collection == 'muslim');
          if (!sahihayn) {
            expect(i.grade, isNotNull, reason: '${i.id}: no grade');
            expect(i.grade!.grade.startsWith('صحيح') || i.grade!.grade.startsWith('حسن'), isTrue, reason: i.id);
          }
        case RuqyaKind.scholar:
          expect(i.quotes, isNotEmpty, reason: i.id);
          for (final q in i.quotes) {
            expect(q.page, isNotNull, reason: '${i.id}: ${q.name}');
          }
      }
      for (final r in i.refs) {
        expect(r.number, greaterThan(0), reason: i.id);
        expect(r.pageId, greaterThan(0), reason: i.id);
      }
    }
  });

  test('scholars are kept apart from the hadith sections', () {
    for (final s in data.sections) {
      final scholar = s.items.where((i) => i.kind == RuqyaKind.scholar);
      if (s.id == 'ulama') {
        expect(scholar.length, s.items.length);
      } else {
        expect(scholar, isEmpty, reason: s.id);
      }
    }
  });

  test('every UI key exists in 13 languages', () {
    final keys = {
      for (final s in data.sections) s.titleKey,
      for (final i in items)
        if (i.ayatNoteKey != null) i.ayatNoteKey!,
      'feat_ruqya', 'ruqya_loading', 'ruqya_load_error', 'ruqya_intro_title', 'ruqya_intro_body',
      'ruqya_count', 'ruqya_items', 'ruqya_ulama_hint', 'ruqya_copy', 'ruqya_copied',
      'ruqya_full_hadith', 'ruqya_how_done',
    };
    for (final k in keys) {
      expect(basicTranslations[k]?.length, 13, reason: k);
    }
  });

  test('every hadith reference carries the whole hadith; explanations carry their page', () {
    for (final i in items) {
      for (final r in i.refs) {
        expect(r.full, isNotNull, reason: '${i.id} ${r.label}');
        expect(r.full!.length, greaterThan(20), reason: '${i.id} ${r.label}');
      }
      for (final x in i.sharh) {
        expect(x.page, isNotNull, reason: '${i.id}: ${x.name}');
        expect(x.text, isNotEmpty, reason: i.id);
      }
    }
    // the Fatiha story («وما يدريك أنها رقية») and how turba is done
    final fatiha = items.firstWhere((i) => i.id == 'fatiha');
    final bare = fatiha.refs.first.full!.replaceAll(RegExp('[\u064B-\u0652\u0670]'), '');
    expect(bare, contains('وما يدريك أنها رقية'));
    expect(fatiha.sharh, isNotEmpty);
    expect(items.firstWhere((i) => i.id == 'turba').sharh, isNotEmpty);
  });

  test('labels', () {
    const r = RuqyaRef(collection: 'muslim', book: 'صحيح مسلم', edition: '', number: 2203, sub: 67,
        turathBook: 1727, pageId: 1, vol: '4');
    expect(r.label, 'صحيح مسلم (٢٢٠٣/٦٧)');
    final fatiha = items.firstWhere((i) => i.id == 'fatiha');
    expect(fatiha.ranges, [(1, 1, 7)]);
  });
}
