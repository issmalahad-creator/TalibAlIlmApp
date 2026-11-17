import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:talib_alilm_app/data/quran_surahs.dart';
import 'package:talib_alilm_app/l10n/basic_translations.dart';
import 'package:talib_alilm_app/models/surah_tree.dart';
import 'package:talib_alilm_app/screens/knowledge/surah_tree_screen.dart';

/// «تشجير السور» (tool/knowledge/build_surah_trees.py): all 114 surahs, the
/// mushaf's ruku' as branches, al-Sa'di's groups as leaves — every ayah in
/// exactly one leaf, and the label always a topic of the index, never ours.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('114 surahs; each ruku\' and group tiles its surah with no gap or overlap', () async {
    final all = await SurahTree.all(bundle: rootBundle);
    expect(all.length, 114);
    var rukus = 0;
    for (final t in all) {
      expect(t.ayat, quranSurahs[t.surah - 1].ayahCount, reason: '${t.surah}');
      var next = 1;
      for (final r in t.rukus) {
        expect(r.a1, next, reason: '${t.surah}:${r.a1}');
        var g = r.a1;
        for (final grp in r.groups) {
          expect(grp.a1, g, reason: '${t.surah}:${grp.a1}');
          expect(grp.a2, greaterThanOrEqualTo(grp.a1));
          g = grp.a2 + 1;
        }
        expect(g, r.a2 + 1, reason: '${t.surah} ruku ${r.a1}');
        next = r.a2 + 1;
        rukus++;
      }
      expect(next, t.ayat + 1, reason: '${t.surah}');
    }
    expect(rukus, 556); // Tanzil's ruku' count
  });

  test('al-Kahf: the cave youths open the surah; an ayah finds its section', () async {
    final kahf = await SurahTree.load(18, bundle: rootBundle);
    expect(kahf.rukus.first.a2, 12);
    expect(kahf.rukus.first.topic!.short, startsWith('أخبار من ينكرون المنكر'));
    final (ruku, group) = kahf.locate(20)!;
    expect(ruku.contains(20) && group.contains(20), isTrue);
    expect(kahf.locate(111), isNull);
  });

  test('مقاصد السور: al-Biqa\'i\'s «مقصودها» for all 114, the author\'s words only', () async {
    for (var n = 1; n <= 114; n++) {
      final m = (await SurahMaqsad.forSurah(n, bundle: rootBundle))!;
      expect(m.text, matches(RegExp(r'^(?:و|ف)?(?:ال)?مقصود')), reason: '$n');
      expect(m.text, isNot(contains('_____')), reason: '$n'); // no editor footnotes
      expect(m.text, isNot(contains('(^')), reason: '$n');
      expect(m.lead, isNot(startsWith('ومقصودها')), reason: '$n');
      expect(m.page, greaterThan(0));
    }
    expect((await SurahMaqsad.forSurah(108, bundle: rootBundle))!.lead, startsWith('المنحة للمنزل عليه'));
    expect((await SurahMaqsad.forSurah(2, bundle: rootBundle))!.lead, startsWith('إقامة الدليل'));
  });

  test('تناسب الآيات: al-Biqa\'i\'s section openings from Nazm al-Durar, his words only', () async {
    var sections = 0, withText = 0;
    for (var n = 1; n <= 114; n++) {
      final all = await NazmSection.forSurah(n, bundle: rootBundle);
      var last = 0;
      for (final s in all) {
        expect(s.ayah, greaterThan(last), reason: '$n:${s.ayah}');
        expect(s.ayah, lessThanOrEqualTo(quranSurahs[n - 1].ayahCount), reason: '$n:${s.ayah}');
        last = s.ayah;
        sections++;
        final t = s.text;
        if (t == null) continue;
        withText++;
        expect(t, matches(RegExp(r'^(?:و|ف)?لما\s')), reason: '$n:${s.ayah}');
        expect(t, isNot(contains('﴿')), reason: '$n:${s.ayah}'); // stops before the quoted ayah
        expect(t, isNot(contains('_____')), reason: '$n:${s.ayah}'); // no editor footnotes
      }
    }
    expect(sections, 1351); // 1331 + al-Fatiha and 94-114, undivided in the edition
    expect(withText, greaterThan(sections * 0.6));
    final baqara = await NazmSection.startingIn(2, 21, 29, bundle: rootBundle);
    expect(baqara.map((s) => s.ayah), containsAll([23, 26]));
    expect(baqara.firstWhere((s) => s.ayah == 23).text, startsWith('ولما ثبتت هذه الأدلة'));
  });

  test('a topic\'s short name drops its bracketed gloss', () {
    expect(const SurahTreeTopic(1, 'الكلب [كلب أصحاب الكهف]').short, 'الكلب');
    expect(const SurahTreeTopic(1, 'زينة الأرض').short, 'زينة الأرض');
  });

  testWidgets('the tree draws a surah\'s sections, and a section opens the chain', (t) async {
    await t.binding.setSurfaceSize(const Size(400, 900));
    addTearDown(() => t.binding.setSurfaceSize(null));
    await t.pumpWidget(const MediaQuery(
      data: MediaQueryData(size: Size(400, 900), disableAnimations: true),
      child: MaterialApp(home: SurahTreeScreen(surah: 112)),
    ));
    for (var i = 0; i < 30 && find.text('الإخلاص').evaluate().isEmpty; i++) {
      await t.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 50)));
      await t.pump();
    }
    expect(find.text('الإخلاص'), findsOneWidget);
    expect(t.takeException(), isNull);
    expect(find.textContaining(basicText('st_maqsad', 'ar')), findsOneWidget); // the trunk's purpose line

    final ruku = (await SurahTree.load(112)).rukus.single;
    final label = [ruku.a1 == ruku.a2 ? '${ruku.a1}' : '${ruku.a1}–${ruku.a2}', if (ruku.topic != null) ruku.topic!.short].join(' · ');
    expect(find.text(label), findsWidgets);
    await t.tap(find.text(label).last);
    final munasaba = find.text(basicText('st_munasaba', 'ar'));
    for (var i = 0; i < 40 && munasaba.evaluate().isEmpty; i++) {
      await t.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 50)));
      await t.pump();
    }
    expect(munasaba, findsOneWidget); // al-Biqa'i's section, from ayah 1
    final sheet = find.byType(Scrollable).last;
    for (final key in ['st_saadi', 'st_mukhtasar']) {
      await t.scrollUntilVisible(find.text(basicText(key, 'ar')), 200, scrollable: sheet);
      expect(find.text(basicText(key, 'ar')), findsOneWidget);
    }
  });
}
