import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:talib_alilm_app/db/database_helper.dart';
import 'package:talib_alilm_app/l10n/basic_translations.dart';
import 'package:talib_alilm_app/models/life_plan.dart';
import 'package:talib_alilm_app/repositories/adhkar_repository.dart';
import 'package:talib_alilm_app/repositories/life_plan_repository.dart';
import 'package:talib_alilm_app/screens/adhkar_category_screen.dart';
import 'package:talib_alilm_app/screens/tahfeez_session_setup_screen.dart';

import 'fixtures/life_plan_fixture.dart';

/// Five bugs found while writing the how-to video scripts (2026-12-23):
/// days 43, 130, 143, 150 and the pillar menu.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  sqfliteFfiInit();
  databaseFactory = databaseFactoryFfi;

  setUpAll(() async {
    DatabaseHelper.databaseName = 'talib_scripts_found_fixes_test.db';
    final f = File(p.join('.dart_tool', 'sqflite_common_ffi', 'databases', DatabaseHelper.databaseName));
    if (f.existsSync()) f.deleteSync();
    await LifePlanRepository().ensureStarted();
    await loadFixturePlan();
  });

  group('Tahfeez: changing the start surah keeps the range playable (day 43)', () {
    int count(int s) => const {1: 7, 110: 3, 112: 4}[s] ?? 10;

    test('an end before the new start moves to the start surah\'s last ayah', () {
      final (surah, ayah) = tahfeezEndAfterStartSurah(surahFrom: 112, surahTo: 1, ayahTo: 7, ayahCountOf: count);
      expect((surah, ayah), (112, 4));
      expect(tahfeezRangeIsValid(surahFrom: 112, ayahFrom: 1, surahTo: surah, ayahTo: ayah, ayahCountOf: count), isTrue);
    });

    test('an end ayah past its surah is pulled back, and a good end is kept', () {
      expect(tahfeezEndAfterStartSurah(surahFrom: 110, surahTo: 112, ayahTo: 7, ayahCountOf: count), (112, 4));
      expect(tahfeezEndAfterStartSurah(surahFrom: 1, surahTo: 112, ayahTo: 3, ayahCountOf: count), (112, 3));
    });
  });

  test('adhkar: reopening keeps what was counted, not what was swiped past (day 130)', () {
    final items = [
      for (var i = 1; i <= 4; i++) AdhkarItem(id: i, text: 'ذكر $i', repeatCount: i == 2 ? 3 : 1),
    ];
    Map<int, int> open({String? saved, bool done = false}) =>
        adhkarRemainingOnOpen(items, saved: saved, today: '2026-12-24', doneToday: done);

    // 1 finished, 2 counted once, 3 and 4 swiped past.
    final saved = encodeAdhkarCounts({1: 0, 2: 2, 3: 1, 4: 1}, '2026-12-24');
    expect(open(saved: saved), {1: 0, 2: 2, 3: 1, 4: 1});
    expect(open(), {1: 1, 2: 3, 3: 1, 4: 1});
    expect(open(saved: encodeAdhkarCounts({1: 0, 2: 0, 3: 0, 4: 0}, '2026-12-23')), {1: 1, 2: 3, 3: 1, 4: 1},
        reason: 'yesterday does not count today');
    expect(open(saved: '2026-12-24|bad,9:4,2:99'), {1: 1, 2: 3, 3: 1, 4: 1}, reason: 'a damaged value is ignored');
    expect(open(done: true).values, everyElement(0));
  });

  test('the medicine exact-alarm sheet has its own title (day 143)', () {
    expect(basicText('notif_exact_title_med', 'ar'), contains('الدواء'));
    expect(basicText('notif_exact_title_med', 'en'), contains('medicine'));
    final sheet = File('lib/widgets/notification_permission_sheet.dart').readAsStringSync();
    expect(sheet, contains("NotificationReason.medication, 'notif_exact_title_med'"));
  });

  test('a new block takes its place by time, not at the top (day 150)', () async {
    final repo = LifePlanRepository();
    final before = await repo.slots();
    final no = await repo.upsertSlot(const LifeSlot(slotNo: 0, startMin: 21 * 60 + 10, endMin: 21 * 60 + 20, activity: 'فترة الفحص'));
    final after = await repo.slots();
    expect(after.length, before.length + 1);
    final at = after.indexWhere((s) => s.slotNo == no);
    expect(at, greaterThan(0));
    expect(after[at - 1].startMin, lessThanOrEqualTo(21 * 60 + 10));
    if (at + 1 < after.length) expect(after[at + 1].startMin, greaterThan(21 * 60 + 10));
  });

  test('a pillar whose label starts with its emoji shows it once', () {
    expect(const LifePillar(key: 'salah', label: '🕌 الصلاة والذكر', emoji: '🕌').display, '🕌 الصلاة والذكر');
    expect(const LifePillar(key: 'x', label: 'برمجة', emoji: '💻').display, '💻 برمجة');
    expect(const LifePillar(key: 'y', label: 'برمجة').display, 'برمجة');
  });
}
