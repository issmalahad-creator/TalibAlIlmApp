import 'package:sqflite/sqflite.dart';

import '../db/database_helper.dart';
import '../utils/hijri_date.dart';
import '../utils/month.dart';

/// «الحفظ»: which surahs are memorized and which days the student checked
/// in (the streak).
///
/// **One memorization record (HFZ-P1, Ismail's decision 2026-12-19).** The
/// page engine's `memorization_progress` is the source of truth. Before,
/// surah ticks lived only in `hifz_surah_status`, so a student who ticked 30
/// surahs saw 0% in review, رحلتي, the quiz and the certificates, and pages
/// finished in the 3×3 session never ticked a surah. Now:
///  - a surah counts as memorized when it is ticked here OR every page it
///    sits on is in the page engine ([memorizedSurahNumbers]);
///  - ticking a surah offers to add its pages to review ([addPagesToReview]);
///  - surahs ticked before this change keep their tick (nothing is moved or
///    deleted) and the «الحفظ» screen offers to add their pages as old hifz;
///  - a review or a 3×3 session counts as today's check-in ([checkIn] is
///    called from `MemorizationRepository`).
class HifzRepository {
  /// Surahs ticked by hand in «الحفظ» (the old record, kept as it is).
  Future<Set<int>> tickedSurahNumbers() async {
    final db = await DatabaseHelper.instance.database;
    final rows = await db.query('hifz_surah_status', where: 'memorized = 1');
    return rows.map((r) => r['surah_number'] as int).toSet();
  }

  /// Every memorized surah: ticked by hand, or all of its pages are in the
  /// page engine. Feeds the ring, the juzʼ shelf, the home card and the
  /// schedule's «skip what I memorized».
  Future<Set<int>> memorizedSurahNumbers() async {
    final ticked = await tickedSurahNumbers();
    return {...ticked, ...await surahsCoveredByPages()};
  }

  /// Surahs whose every page has a `memorization_progress` row.
  Future<Set<int>> surahsCoveredByPages() async {
    final inEngine = await pagesInEngine();
    if (inEngine.isEmpty) return {};
    final units = await _units();
    final pagesOf = <int, List<int>>{};
    for (final u in units) {
      for (var s = u.surahStart; s <= u.surahEnd; s++) {
        pagesOf.putIfAbsent(s, () => []).add(u.id);
      }
    }
    return {
      for (final e in pagesOf.entries)
        if (e.value.every(inEngine.contains)) e.key,
    };
  }

  /// Page ids that are in the page engine (any status).
  Future<Set<int>> pagesInEngine() async {
    final db = await DatabaseHelper.instance.database;
    final rows = await db.query('memorization_progress', columns: ['unit_id']);
    return rows.map((r) => r['unit_id'] as int).toSet();
  }

  /// The pages [surah] sits on, in muṣḥaf order.
  Future<List<int>> pagesOfSurah(int surah) async {
    final units = await _units();
    return [
      for (final u in units)
        if (u.surahStart <= surah && surah <= u.surahEnd) u.id,
    ];
  }

  /// Pages of [surah] that ticking it would add to review: not in the
  /// engine yet, and every surah on the page counts as memorized in
  /// [memorized] — so ticking an-Nās alone doesn't put al-Ikhlāṣ and
  /// al-Falaq (same page) into review behind the student's back.
  Future<List<int>> pagesToAddForSurah(int surah, Set<int> memorized) async {
    final units = await _units();
    final inEngine = await pagesInEngine();
    return [
      for (final u in units)
        if (u.surahStart <= surah &&
            surah <= u.surahEnd &&
            !inEngine.contains(u.id) &&
            [for (var s = u.surahStart; s <= u.surahEnd; s++) s].every(memorized.contains))
          u.id,
    ];
  }

  /// Pages of every hand-ticked surah that are not in review yet — what the
  /// «الحفظ» screen offers to add once, as old hifz.
  Future<List<int>> tickedPagesNotInReview() async {
    final memorized = await memorizedSurahNumbers();
    final ticked = await tickedSurahNumbers();
    final out = <int>{};
    for (final s in ticked) {
      out.addAll(await pagesToAddForSurah(s, memorized));
    }
    return out.toList()..sort();
  }

  /// Adds [pages] to the review engine. Never overwrites a page that is
  /// already there (its review history stays as it is).
  ///  - new hifz: station 1, first review tomorrow — like «حفظتها»;
  ///  - old hifz ([oldHifz]): established, in the 30-day rotation, with the
  ///    first reviews spread over the next 30 days so they don't all fall
  ///    on one day.
  /// Returns how many pages were added.
  Future<int> addPagesToReview(List<int> pages, {required bool oldHifz}) async {
    if (pages.isEmpty) return 0;
    final db = await DatabaseHelper.instance.database;
    final today = todayDate();
    final inEngine = await pagesInEngine();
    final batch = db.batch();
    var added = 0;
    for (final page in pages) {
      if (inEngine.contains(page)) continue;
      batch.insert(
        'memorization_progress',
        oldHifz
            ? {
                'unit_id': page,
                'status': 'established',
                'memorized_date': today,
                'last_review_date': today,
                'next_review_date': _addDays(today, 1 + added % 30),
                'station': null,
                'consecutive_good_count': 0,
              }
            : {
                'unit_id': page,
                'status': 'new',
                'memorized_date': today,
                'last_review_date': today,
                'next_review_date': _addDays(today, 1),
                'station': 1,
                'consecutive_good_count': 0,
              },
        conflictAlgorithm: ConflictAlgorithm.ignore,
      );
      added++;
    }
    await batch.commit(noResult: true);
    return added;
  }

  Future<void> setMemorized(int surahNumber, bool memorized, String todayHijri) async {
    final db = await DatabaseHelper.instance.database;
    await db.insert(
      'hifz_surah_status',
      {'surah_number': surahNumber, 'memorized': memorized ? 1 : 0, 'memorized_date': memorized ? todayHijri : null},
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> checkIn(String todayHijri) async {
    final db = await DatabaseHelper.instance.database;
    await db.insert('hifz_daily_log', {'date': todayHijri}, conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<bool> hasCheckedInToday(String todayHijri) async {
    final db = await DatabaseHelper.instance.database;
    final rows = await db.query('hifz_daily_log', where: 'date = ?', whereArgs: [todayHijri]);
    return rows.isNotEmpty;
  }

  /// All checked-in dates (Hijri `YYYY-MM-DD` strings), newest first — used
  /// to compute the current streak (consecutive-day logic lives in the
  /// screen since it needs the Hijri calendar helpers).
  Future<List<String>> allCheckInDates() async {
    final db = await DatabaseHelper.instance.database;
    final rows = await db.query('hifz_daily_log', orderBy: 'date DESC');
    return rows.map((r) => r['date'] as String).toList();
  }

  Future<List<_Unit>> _units() async {
    final db = await DatabaseHelper.instance.database;
    final rows = await db.query('memorization_units', columns: ['id', 'surah_start', 'surah_end'], orderBy: 'id');
    return [for (final r in rows) _Unit(r['id'] as int, r['surah_start'] as int, r['surah_end'] as int)];
  }

  String _addDays(String hijriDate, int days) {
    final dt = gregorianFromHijriDateTime(hijriDate, null).add(Duration(days: days));
    return hijriDateStringForDate(dt);
  }
}

class _Unit {
  final int id, surahStart, surahEnd;
  const _Unit(this.id, this.surahStart, this.surahEnd);
}
