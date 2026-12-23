import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:talib_alilm_app/db/database_helper.dart';
import 'package:talib_alilm_app/repositories/hifz_repository.dart';
import 'package:talib_alilm_app/repositories/hifz_schedule_repository.dart';
import 'package:talib_alilm_app/repositories/journey_plan_repository.dart';
import 'package:talib_alilm_app/repositories/memorization_repository.dart';
import 'package:talib_alilm_app/repositories/quiz_repository.dart';
import 'package:talib_alilm_app/services/hifz/schedule_generator.dart';
import 'package:talib_alilm_app/utils/hijri_date.dart';
import 'package:talib_alilm_app/utils/month.dart';

/// HFZ-P1 (one memorization record), HFZ-P8/P10/P11/P12 and HFZ-P24 (the
/// review engine and journey logic had no tests).
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  sqfliteFfiInit();
  databaseFactory = databaseFactoryFfi;

  String plusDays(int n) => hijriDateStringForDate(
    gregorianFromHijriDateTime(todayDate(), null).add(Duration(days: n)),
  );

  // A few real-shaped pages: 1 = al-Fātiḥa, 2–3 = start of al-Baqara,
  // 603 = al-Kāfirūn…al-Masad, 604 = al-Ikhlāṣ…an-Nās.
  const units = [
    (1, 1, 1, 1, 7),
    (2, 2, 1, 2, 5),
    (3, 2, 6, 2, 16),
    (603, 109, 1, 111, 5),
    (604, 112, 1, 114, 6),
  ];

  setUpAll(() async {
    DatabaseHelper.databaseName = 'hifz_one_record_test.db';
    final f = File(
      p.join(
        '.dart_tool',
        'sqflite_common_ffi',
        'databases',
        DatabaseHelper.databaseName,
      ),
    );
    if (f.existsSync()) f.deleteSync();
    final db = await DatabaseHelper.instance.database;
    for (final u in units) {
      await db.insert('memorization_units', {
        'id': u.$1,
        'surah_start': u.$2,
        'ayah_start': u.$3,
        'surah_end': u.$4,
        'ayah_end': u.$5,
      }, conflictAlgorithm: ConflictAlgorithm.replace);
    }
  });

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    final db = await DatabaseHelper.instance.database;
    for (final t in [
      'memorization_progress',
      'review_log',
      'mistake_log',
      'hifz_surah_status',
      'hifz_daily_log',
      'completion_goals',
      'completion_goal_progress',
      'journey_plan',
      'quran_ayat',
    ]) {
      await db.delete(t);
    }
  });

  Future<Map<String, Object?>> progress(int page) async {
    final db = await DatabaseHelper.instance.database;
    return (await db.query(
      'memorization_progress',
      where: 'unit_id = ?',
      whereArgs: [page],
    )).single;
  }

  group('review engine (HFZ-P24)', () {
    final memo = MemorizationRepository();

    test(
      'a new page starts at station 1, due tomorrow, and checks in today',
      () async {
        await memo.markMemorized(2);
        final row = await progress(2);
        expect(row['station'], 1);
        expect(row['status'], 'new');
        expect(row['next_review_date'], plusDays(1));
        expect(await HifzRepository().hasCheckedInToday(todayDate()), isTrue);
      },
    );

    test(
      'excellent climbs a station; needs-review drops to station 2 and logs a mistake',
      () async {
        await memo.markMemorized(2);
        await memo.recordReview(2, ReviewQuality.excellent);
        var row = await progress(2);
        expect(row['station'], 2);
        expect(row['next_review_date'], plusDays(3));

        await memo.recordReview(
          2,
          ReviewQuality.needsReview,
          note: 'skipped a word',
        );
        row = await progress(2);
        expect(row['station'], 2);
        expect(row['consecutive_good_count'], 0);
        final db = await DatabaseHelper.instance.database;
        expect(
          (await db.query('mistake_log')).single['note'],
          'skipped a word',
        );
      },
    );

    test(
      'excellent at the top station makes the page established, good keeps 30 days',
      () async {
        final db = await DatabaseHelper.instance.database;
        await memo.markMemorized(3);
        await db.update('memorization_progress', {
          'station': 6,
        }, where: 'unit_id = 3');
        await memo.recordReview(3, ReviewQuality.excellent);
        var row = await progress(3);
        expect(row['status'], 'established');
        expect(row['station'], isNull);
        expect(row['next_review_date'], plusDays(30));

        await memo.recordReview(3, ReviewQuality.good);
        row = await progress(3);
        expect(row['next_review_date'], plusDays(30));
      },
    );

    test(
      'due today shows every page due today but at most 5 overdue ones',
      () async {
        final db = await DatabaseHelper.instance.database;
        for (var page = 1; page <= 3; page++) {
          await db.insert('memorization_units', {
            'id': 100 + page,
            'surah_start': 3,
            'ayah_start': page,
            'surah_end': 3,
            'ayah_end': page,
          }, conflictAlgorithm: ConflictAlgorithm.replace);
        }
        final overdue = [1, 2, 3, 101, 102, 103, 603];
        for (var i = 0; i < overdue.length; i++) {
          await db.insert('memorization_progress', {
            'unit_id': overdue[i],
            'status': 'reviewing',
            'station': 2,
            'next_review_date': plusDays(-1 - i),
          });
        }
        await db.insert('memorization_progress', {
          'unit_id': 604,
          'status': 'reviewing',
          'station': 2,
          'next_review_date': todayDate(),
        });
        final due = await memo.dueToday();
        expect(due.length, 6);
        expect(due.first.id, 604);
      },
    );

    test('a review counts as today\'s check-in', () async {
      await memo.markMemorized(2);
      final db = await DatabaseHelper.instance.database;
      await db.delete('hifz_daily_log');
      await memo.recordReview(2, ReviewQuality.good);
      expect(await HifzRepository().hasCheckedInToday(todayDate()), isTrue);
    });
  });

  group('one memorization record (HFZ-P1)', () {
    final hifz = HifzRepository();

    test('a page in the engine ticks every surah on it', () async {
      await MemorizationRepository().markMemorized(604);
      expect(await hifz.surahsCoveredByPages(), {112, 113, 114});
      expect(await hifz.memorizedSurahNumbers(), {112, 113, 114});
    });

    test(
      'old ticks stay ticked and are offered as old hifz, nothing moved by itself',
      () async {
        await hifz.setMemorized(1, true, todayDate());
        expect(await hifz.memorizedSurahNumbers(), {1});
        expect(await hifz.pagesInEngine(), isEmpty);
        expect(await hifz.tickedPagesNotInReview(), [1]);
      },
    );

    test(
      'a shared page is added only when every surah on it is memorized',
      () async {
        expect(await hifz.pagesToAddForSurah(114, {114}), isEmpty);
        expect(await hifz.pagesToAddForSurah(114, {112, 113, 114}), [604]);
        expect(await hifz.pagesOfSurah(2), [2, 3]);
      },
    );

    test('adding pages never overwrites one already in review', () async {
      await MemorizationRepository().markMemorized(2);
      final added = await hifz.addPagesToReview([2, 3], oldHifz: true);
      expect(added, 1);
      expect((await progress(2))['station'], 1);
      final old = await progress(3);
      expect(old['status'], 'established');
      expect(old['station'], isNull);
      expect(old['next_review_date'], plusDays(1));
      expect(await hifz.memorizedSurahNumbers(), contains(2));
    });

    test('old hifz first reviews are spread over 30 days', () async {
      final db = await DatabaseHelper.instance.database;
      final pages = [for (var k = 1; k <= 40; k++) 200 + k];
      for (final page in pages) {
        await db.insert('memorization_units', {
          'id': page,
          'surah_start': 4,
          'ayah_start': page,
          'surah_end': 4,
          'ayah_end': page,
        }, conflictAlgorithm: ConflictAlgorithm.replace);
      }
      await hifz.addPagesToReview(pages, oldHifz: true);
      final dates = (await db.query(
        'memorization_progress',
        columns: ['next_review_date'],
      )).map((r) => r['next_review_date']).toSet();
      expect(dates.length, 30);
      expect(dates.contains(todayDate()), isFalse);
    });

    test('new hifz starts at station 1', () async {
      await hifz.addPagesToReview([1], oldHifz: false);
      final row = await progress(1);
      expect(row['station'], 1);
      expect(row['next_review_date'], plusDays(1));
    });
  });

  group('schedule follows what was memorized (HFZ-P8)', () {
    const ayat = [
      AyahLines(surah: 1, ayah: 1, juz: 1, lines: 1),
      AyahLines(surah: 1, ayah: 2, juz: 1, lines: 1),
      AyahLines(surah: 2, ayah: 1, juz: 1, lines: 1),
      AyahLines(surah: 2, ayah: 6, juz: 1, lines: 1),
    ];

    test('ayat on memorized pages are found by range', () {
      expect(ayatInRanges(ayat, [(1001, 1007)]), {(1, 1), (1, 2)});
      expect(ayatInRanges(ayat, []), isEmpty);
    });

    test(
      'portions planned before today that are not memorized count as behind',
      () {
        const s = HifzSchedule(
          days: [
            DayPlan(
              day: 1,
              kind: DayKind.newPortion,
              from: (1, 1),
              to: (1, 2),
              lines: 2,
            ),
            DayPlan(day: 2, kind: DayKind.weekly),
            DayPlan(
              day: 3,
              kind: DayKind.newPortion,
              from: (2, 1),
              to: (2, 6),
              lines: 2,
            ),
            DayPlan(
              day: 4,
              kind: DayKind.newPortion,
              from: (2, 7),
              to: (2, 9),
              lines: 2,
            ),
          ],
          linesPerDay: 2,
          scheduleDays: 4,
        );
        expect(countPortionsBehind(s, 4, {(1, 1), (1, 2)}), 1);
        expect(countPortionsBehind(s, 4, {(1, 1), (1, 2), (2, 1), (2, 6)}), 0);
        expect(countPortionsBehind(s, 1, {}), 0);
      },
    );

    test('a re-planned choice keeps its pages and shorter length', () {
      final c = HifzPlanChoice(
        direction: HifzDirection.hybrid,
        timeline: HifzTimeline.months24,
        start: DateTime(2026, 12, 19),
        memorizedSurahs: {1},
        memorizedPages: {2, 3},
        totalDays: 100,
      );
      final back = HifzPlanChoice.fromJson(c.toJson())!;
      expect(back.memorizedPages, {2, 3});
      expect(back.totalDays, 100);
      expect(back.planDays, 100);
      expect(back.finalPhaseDays, 25);
      final old = HifzPlanChoice.fromJson({
        'direction': 'mushaf',
        'timeline': 'months6',
        'start': '2026-1-1',
        'memorized': <int>[],
      })!;
      expect(old.memorizedPages, isEmpty);
      expect(old.planDays, HifzTimeline.months6.totalDays);
    });

    test('re-planning keeps the end date or restarts the timeline', () async {
      await MemorizationRepository().markMemorized(2);
      final now = DateTime.now();
      final start = DateTime(
        now.year,
        now.month,
        now.day,
      ).subtract(const Duration(days: 10));
      final old = HifzPlanChoice(
        direction: HifzDirection.mushaf,
        timeline: HifzTimeline.months6,
        start: start,
      );
      final repo = HifzScheduleRepository();
      final keep = await repo.replan(old, keepEndDate: true);
      expect(keep.totalDays, HifzTimeline.months6.totalDays - 10);
      expect(keep.memorizedPages, {2});
      final restart = await repo.replan(old, keepEndDate: false);
      expect(restart.totalDays, isNull);
      expect((await repo.choice())!.totalDays, isNull);
    });
  });

  group('journey plan (HFZ-P10, HFZ-P11, HFZ-P24)', () {
    final journey = JourneyPlanRepository();

    test(
      'intensify keeps the end date and sets the recalculated daily target',
      () async {
        await journey.create(targetYears: 2, level: 'beginner');
        final before = (await journey.status())!;
        final target = await journey.intensifyToOriginalTarget(before.goal);
        final after = (await journey.status())!;
        expect(after.goal.targetDate, before.goal.targetDate);
        expect(after.goal.dailyTarget, closeTo(target, 1e-9));
        expect(target, closeTo(604 / before.goalStatus.daysLeft, 1e-6));
      },
    );

    test('edit plan changes years and level without starting over', () async {
      await journey.create(targetYears: 3, level: 'beginner');
      final goalId = (await journey.status())!.goal.id;
      await journey.editPlan(yearsLeft: 2, level: 'advanced');
      final s = (await journey.status())!;
      expect(s.goal.id, goalId);
      expect(s.plan.level, 'advanced');
      expect(s.goal.targetDate, plusDays(730));
      expect(await journey.yearsLeft(), closeTo(2, 0.01));
    });

    test('changing only the level keeps a plan longer than 10 years', () async {
      await journey.create(targetYears: 3, level: 'beginner');
      await journey.editPlan(yearsLeft: 15, level: 'beginner');
      final before = (await journey.status())!.goal.targetDate;
      await journey.editPlan(yearsLeft: null, level: 'advanced');
      final s = (await journey.status())!;
      expect(s.goal.targetDate, before);
      expect(s.plan.level, 'advanced');
    });

    test('extend at the current pace pushes the end date out', () async {
      await journey.create(targetYears: 1, level: 'beginner');
      final s = (await journey.status())!;
      await journey.extendAtCurrentPace(s.goal, 604);
      final after = (await journey.status())!;
      expect(
        after.goal.targetDate,
        plusDays((604 / s.goal.dailyTarget).ceil()),
      );
    });
  });

  group('quiz «I need to review» (HFZ-P12)', () {
    test(
      'logs the page as a weak spot without moving its review date',
      () async {
        final memo = MemorizationRepository();
        await memo.markMemorized(1);
        final due = (await progress(1))['next_review_date'];
        await memo.logWeakSpot(1, note: 'quiz 1:3');
        await memo.logWeakSpot(1, note: 'quiz 1:4');
        expect((await progress(1))['next_review_date'], due);
        final weak = await memo.recurringWeakSpots();
        expect(weak.single.$1.id, 1);
        expect(weak.single.$2, 2);
      },
    );

    test(
      'a question comes from a memorized page and names the next ayah',
      () async {
        final db = await DatabaseHelper.instance.database;
        for (var a = 1; a <= 7; a++) {
          await db.insert('quran_ayat', {
            'surah': 1,
            'ayah': a,
            'text_uthmani': 'ayah $a',
            'text_normalized': 'ayah $a',
            'page_number': 1,
          });
        }
        await db.insert('quran_ayat', {
          'surah': 2,
          'ayah': 1,
          'text_uthmani': 'next',
          'text_normalized': 'next',
          'page_number': 2,
        });
        await MemorizationRepository().markMemorized(1);
        final q = (await QuizRepository().randomQuestion())!;
        expect(q.surah, 1);
        expect(q.nextText, q.ayah == 7 ? 'next' : 'ayah ${q.ayah + 1}');
      },
    );
  });
}
