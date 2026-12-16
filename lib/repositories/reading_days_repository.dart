import 'package:sqflite/sqflite.dart';

import '../db/database_helper.dart';

/// «أيام القراءة» — which days the student read the muṣḥaf, and how many
/// distinct pages (READER_WORK_MAP R7c / FEATURE_PLAN_20 #8). Written by the
/// reader when it stays on a page ([kReadingDwell]); never a guess, never a
/// reproach: a broken streak is just a new start.
class ReadingDaysSummary {
  const ReadingDaysSummary({
    required this.pagesByDay,
    required this.currentStreak,
    required this.longestStreak,
  });

  /// `yyyy-MM-dd` → distinct pages read that day.
  final Map<String, int> pagesByDay;
  final int currentStreak;
  final int longestStreak;

  int get daysRead => pagesByDay.length;
  int get totalPages => pagesByDay.values.fold(0, (a, b) => a + b);
}

/// How long the reader must stay on a page for it to count as read — long
/// enough that flipping through to find a surah doesn't count.
const kReadingDwell = Duration(seconds: 20);

class ReadingDaysRepository {
  static String ymd(DateTime d) =>
      '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

  Future<void> markPage(int page, {DateTime? now}) async {
    final t = now ?? DateTime.now();
    final db = await DatabaseHelper.instance.database;
    await db.insert(
      'quran_reading_days',
      {'day': ymd(t), 'page': page, 'read_at': t.millisecondsSinceEpoch},
      conflictAlgorithm: ConflictAlgorithm.ignore,
    );
  }

  Future<ReadingDaysSummary> summary({DateTime? today}) async {
    final db = await DatabaseHelper.instance.database;
    final rows = await db.rawQuery('SELECT day, COUNT(*) AS n FROM quran_reading_days GROUP BY day');
    final byDay = {for (final r in rows) r['day'] as String: (r['n'] as num).toInt()};
    final (current, longest) = streaks(byDay.keys, today ?? DateTime.now());
    return ReadingDaysSummary(pagesByDay: byDay, currentStreak: current, longestStreak: longest);
  }

  /// (current, longest) runs of consecutive days. The current run counts
  /// up to today, or up to yesterday when today has no reading yet — the
  /// day isn't over, so it isn't broken.
  static (int, int) streaks(Iterable<String> days, DateTime today) {
    final set = days.toSet();
    if (set.isEmpty) return (0, 0);
    DateTime parse(String s) {
      final p = s.split('-').map(int.parse).toList();
      return DateTime.utc(p[0], p[1], p[2]);
    }

    final sorted = set.map(parse).toList()..sort();
    var longest = 1, run = 1;
    for (var i = 1; i < sorted.length; i++) {
      run = sorted[i].difference(sorted[i - 1]).inDays == 1 ? run + 1 : 1;
      if (run > longest) longest = run;
    }
    var d = DateTime.utc(today.year, today.month, today.day);
    if (!set.contains(ymd(d))) d = d.subtract(const Duration(days: 1));
    var current = 0;
    while (set.contains(ymd(d))) {
      current++;
      d = d.subtract(const Duration(days: 1));
    }
    return (current, longest);
  }
}
