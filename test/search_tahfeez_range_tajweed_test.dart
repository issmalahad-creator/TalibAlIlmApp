import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:talib_alilm_app/data/tajweed_curriculum.dart';
import 'package:talib_alilm_app/db/database_helper.dart';
import 'package:talib_alilm_app/l10n/basic_translations.dart';
import 'package:talib_alilm_app/repositories/tajweed_repository.dart';
import 'package:talib_alilm_app/screens/tahfeez_session_setup_screen.dart';
import 'package:talib_alilm_app/screens/tajweed_tier_screen.dart';

// FIX_PLAN QTL-P3 (Tahfeez range), QTL-P12 (tajweed rule can't be
// un-marked) and RDR-P8 (reader menu tooltip).
void main() {
  int count(int surah) => const {1: 7, 2: 286, 114: 6}[surah] ?? 10;

  group('tahfeezRangeIsValid', () {
    test('a forward range inside one surah is valid', () {
      expect(tahfeezRangeIsValid(surahFrom: 2, ayahFrom: 1, surahTo: 2, ayahTo: 5, ayahCountOf: count), isTrue);
      expect(tahfeezRangeIsValid(surahFrom: 1, ayahFrom: 3, surahTo: 1, ayahTo: 3, ayahCountOf: count), isTrue);
    });

    test('a reversed range inside one surah is not', () {
      expect(tahfeezRangeIsValid(surahFrom: 2, ayahFrom: 9, surahTo: 2, ayahTo: 4, ayahCountOf: count), isFalse);
    });

    test('a range across surahs runs forwards only', () {
      expect(tahfeezRangeIsValid(surahFrom: 1, ayahFrom: 7, surahTo: 2, ayahTo: 1, ayahCountOf: count), isTrue);
      expect(tahfeezRangeIsValid(surahFrom: 2, ayahFrom: 1, surahTo: 1, ayahTo: 7, ayahCountOf: count), isFalse);
    });

    test('an ayah number past the end of its surah is not valid', () {
      expect(tahfeezRangeIsValid(surahFrom: 1, ayahFrom: 8, surahTo: 2, ayahTo: 1, ayahCountOf: count), isFalse);
      expect(tahfeezRangeIsValid(surahFrom: 1, ayahFrom: 1, surahTo: 1, ayahTo: 8, ayahCountOf: count), isFalse);
      expect(tahfeezRangeIsValid(surahFrom: 1, ayahFrom: 0, surahTo: 1, ayahTo: 3, ayahCountOf: count), isFalse);
    });
  });

  test('the reader menu button has its own label, not «الفهرس»', () {
    expect(basicText('mushaf_menu_tooltip', 'ar'), isNot(basicText('mushaf_index_surahs', 'ar')));
    expect(basicText('mushaf_menu_tooltip', 'en'), 'Mushaf menu');
  });

  group('tajweed rule toggle', () {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;

    setUpAll(() {
      DatabaseHelper.databaseName = 'talib_tajweed_toggle_test.db';
      final f = File(join('.dart_tool', 'sqflite_common_ffi', 'databases', DatabaseHelper.databaseName));
      if (f.existsSync()) f.deleteSync();
    });

    testWidgets('the check button marks a rule learned and a second tap takes it back', (tester) async {
      final tier = tajweedTiers.firstWhere((t) => t.rules.length >= 2);
      final rule = tier.rules.first;
      final key = '${tier.key}_${rule.titleAr}';
      final toggle = find.byKey(ValueKey('tajweed_toggle_${rule.titleAr}'));

      await tester.pumpWidget(MaterialApp(home: TajweedTierScreen(tier: tier)));
      for (var i = 0; i < 10 && toggle.evaluate().isEmpty; i++) {
        await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 150)));
        await tester.pump(const Duration(milliseconds: 100));
      }
      expect(toggle, findsOneWidget);

      Future<void> tapAndSettle() async {
        await tester.tap(toggle);
        await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 300)));
        await tester.pump();
      }

      await tapAndSettle();
      expect(await tester.runAsync(() => TajweedRepository().learnedKeys()), contains(key));
      expect(find.descendant(of: toggle, matching: find.byIcon(Icons.check_circle)), findsOneWidget);

      await tapAndSettle();
      expect(await tester.runAsync(() => TajweedRepository().learnedKeys()), isNot(contains(key)));
      expect(find.descendant(of: toggle, matching: find.byIcon(Icons.circle_outlined)), findsOneWidget);
    });
  });
}
