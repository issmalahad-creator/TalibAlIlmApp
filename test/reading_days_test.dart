import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:talib_alilm_app/db/database_helper.dart';
import 'package:talib_alilm_app/l10n/basic_translations.dart';
import 'package:talib_alilm_app/repositories/reading_days_repository.dart';
import 'package:talib_alilm_app/screens/reading_days_screen.dart';

/// «أيام القراءة» (R7c): distinct pages per day, honest streaks that a
/// not-yet-read today doesn't break.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  sqfliteFfiInit();
  databaseFactory = databaseFactoryFfi;

  setUpAll(() {
    DatabaseHelper.databaseName = 'talib_reading_days_test.db';
    final f = File(p.join('.dart_tool', 'sqflite_common_ffi', 'databases', DatabaseHelper.databaseName));
    if (f.existsSync()) f.deleteSync();
  });

  test('streaks: current counts through yesterday until today is read; longest is the longest run', () {
    final today = DateTime(2026, 11, 17);
    expect(ReadingDaysRepository.streaks(const [], today), (0, 0));
    // 10,11,12 then 15,16 — today (17) not read yet: the run 15–16 still stands
    const days = ['2026-11-10', '2026-11-11', '2026-11-12', '2026-11-15', '2026-11-16'];
    expect(ReadingDaysRepository.streaks(days, today), (2, 3));
    expect(ReadingDaysRepository.streaks([...days, '2026-11-17'], today), (3, 3));
    // a gap before yesterday: the current run is over
    expect(ReadingDaysRepository.streaks(const ['2026-11-14'], today), (0, 1));
    // across a month boundary
    expect(ReadingDaysRepository.streaks(const ['2026-10-31', '2026-11-01'], DateTime(2026, 11, 1)), (2, 2));
  });

  test('a page counts once a day; the summary adds the days up', () async {
    final repo = ReadingDaysRepository();
    final d1 = DateTime(2026, 11, 16, 9);
    final d2 = DateTime(2026, 11, 17, 21);
    await repo.markPage(50, now: d1);
    await repo.markPage(50, now: d1.add(const Duration(hours: 2))); // same page, same day
    await repo.markPage(51, now: d1);
    await repo.markPage(50, now: d2); // same page, another day counts again
    final s = await repo.summary(today: DateTime(2026, 11, 17));
    expect(s.pagesByDay, {'2026-11-16': 2, '2026-11-17': 1});
    expect(s.daysRead, 2);
    expect(s.totalPages, 3);
    expect(s.currentStreak, 2);
    expect(s.longestStreak, 2);
  });

  testWidgets('the screen shows the four numbers and the heatmap', (t) async {
    await t.pumpWidget(MaterialApp(home: ReadingDaysScreen(today: DateTime(2026, 11, 17))));
    for (var i = 0; i < 30 && find.text(basicText('rd_longest', 'ar')).evaluate().isEmpty; i++) {
      await t.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 50)));
      await t.pump();
    }
    expect(find.text(basicText('rd_title', 'ar')), findsOneWidget);
    expect(find.text(basicText('rd_days_read', 'ar')), findsOneWidget);
    expect(find.text(basicText('rd_longest', 'ar')), findsOneWidget);
    expect(find.text('3'), findsOneWidget); // pages from the test above
    expect(t.takeException(), isNull);
  });
}
