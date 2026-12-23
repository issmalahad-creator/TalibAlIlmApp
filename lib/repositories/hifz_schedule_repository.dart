import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../data/quran_surahs.dart';
import '../db/database_helper.dart';
import '../services/hifz/schedule_generator.dart';
import '../utils/calendar_days.dart';
import 'hifz_repository.dart';

/// The student's chosen hifz plan (ح2 of
/// `docs/memorization/HIFZ_SCHEDULE_ARCHITECTURE.md`). Only the choice is
/// stored — the days themselves are always generated from it (§5.1).
class HifzPlanChoice {
  final HifzDirection direction;
  final HifzTimeline timeline;
  final DateTime start;

  /// Surahs already memorized when the plan was made (from «الحفظ»); their
  /// ayat are not scheduled again.
  final Set<int> memorizedSurahs;

  /// Pages already in the review engine when the plan was made (3×3
  /// sessions, «حفظتها», old hifz added from «الحفظ») — HFZ-P8: these are
  /// not scheduled again either.
  final Set<int> memorizedPages;

  /// Days of this plan when it was re-planned to keep the old end date
  /// («أدرِك الموعد»); null = the [timeline]'s own length.
  final int? totalDays;

  const HifzPlanChoice({
    required this.direction,
    required this.timeline,
    required this.start,
    this.memorizedSurahs = const {},
    this.memorizedPages = const {},
    this.totalDays,
  });

  int get planDays => totalDays ?? timeline.totalDays;

  /// The closing khatm phase, shortened for a short re-plan.
  int get finalPhaseDays => totalDays == null
      ? timeline.finalPhaseDays
      : (timeline.finalPhaseDays < totalDays! ~/ 4 ? timeline.finalPhaseDays : totalDays! ~/ 4);

  Map<String, Object> toJson() => {
        'direction': direction.name,
        'timeline': timeline.name,
        'start': '${start.year}-${start.month}-${start.day}',
        'memorized': memorizedSurahs.toList(),
        if (memorizedPages.isNotEmpty) 'pages': memorizedPages.toList(),
        'total_days': ?totalDays,
      };

  static HifzPlanChoice? fromJson(Map<String, dynamic> j) {
    try {
      final d = (j['start'] as String).split('-').map(int.parse).toList();
      return HifzPlanChoice(
        direction: HifzDirection.values.byName(j['direction'] as String),
        timeline: HifzTimeline.values.byName(j['timeline'] as String),
        start: DateTime(d[0], d[1], d[2]),
        memorizedSurahs: {for (final s in j['memorized'] as List) s as int},
        memorizedPages: {for (final s in (j['pages'] as List?) ?? const []) s as int},
        totalDays: j['total_days'] as int?,
      );
    } catch (_) {
      return null;
    }
  }

  /// 1-based day of the plan today (0 before it starts).
  int dayNumber(DateTime today) => calendarDaysBetween(start, today) + 1;
}

class _GenArgs {
  final List<AyahLines> ayat;
  final HifzDirection direction;
  final HifzTimeline timeline;
  final Set<(int, int)> skip;
  final int? totalDays;
  final int? finalPhaseDays;
  const _GenArgs(this.ayat, this.direction, this.timeline, this.skip, {this.totalDays, this.finalPhaseDays});
}

HifzSchedule _generate(_GenArgs a) => generateSchedule(
      mushafOrder: a.ayat,
      direction: a.direction,
      timeline: a.timeline,
      alreadyMemorized: a.skip,
      totalDays: a.totalDays,
      finalPhaseDays: a.finalPhaseDays,
    );

Map<HifzTimeline, double> _estimate(_GenArgs a) => {
      for (final t in HifzTimeline.values)
        t: generateSchedule(mushafOrder: a.ayat, direction: a.direction, timeline: t, alreadyMemorized: a.skip).linesPerDay,
    };

List<AyahLines> _measure((List<(int, int, int, int)>, Map<(int, int), int>) a) =>
    ayahLinesFromWords(a.$1, (s, ayah) => a.$2[(s, ayah)] ?? 1);

class HifzScheduleRepository {
  static const _prefKey = 'hifz_schedule_plan_v1';

  /// Average text lines on a muṣḥaf page (8,820 / 604) — for «≈ N pages».
  static const linesPerPage = 14.6;

  static List<AyahLines>? _ayatCache;

  /// Every ayah's share of muṣḥaf lines, from `mushaf_words` (no new asset),
  /// with its juzʼ from `quran_ayat`. Measured once off the UI isolate.
  Future<List<AyahLines>> ayahLines() async {
    if (_ayatCache != null) return _ayatCache!;
    final db = await DatabaseHelper.instance.database;
    final rows = await db.rawQuery('SELECT page, line, surah, ayah FROM mushaf_words ORDER BY page, word_order');
    final juzRows = await db.rawQuery('SELECT surah, ayah, juz_number FROM quran_ayat WHERE juz_number IS NOT NULL');
    final words = [
      for (final r in rows) ((r['page'] as num).toInt(), (r['line'] as num).toInt(), (r['surah'] as num).toInt(), (r['ayah'] as num).toInt()),
    ];
    final juz = {for (final r in juzRows) ((r['surah'] as num).toInt(), (r['ayah'] as num).toInt()): (r['juz_number'] as num).toInt()};
    final measured = await compute(_measure, (words, juz));
    _ayatCache = measured;
    return measured;
  }

  Future<HifzPlanChoice?> choice() async {
    final p = await SharedPreferences.getInstance();
    final raw = p.getString(_prefKey);
    if (raw == null) return null;
    return HifzPlanChoice.fromJson(jsonDecode(raw) as Map<String, dynamic>);
  }

  Future<void> save(HifzPlanChoice c) async {
    final p = await SharedPreferences.getInstance();
    await p.setString(_prefKey, jsonEncode(c.toJson()));
  }

  Future<void> clear() async {
    final p = await SharedPreferences.getInstance();
    await p.remove(_prefKey);
  }

  /// Memorized surahs: ticked in «الحفظ» or fully in the page engine.
  Future<Set<int>> memorizedSurahs() => HifzRepository().memorizedSurahNumbers();

  /// Pages in the review engine.
  Future<Set<int>> memorizedPages() => HifzRepository().pagesInEngine();

  /// `(surah, ayah)` of every ayah on [pages], from `memorization_units`.
  Future<Set<(int, int)>> _ayatOnPages(List<AyahLines> ayat, Set<int> pages) async {
    if (pages.isEmpty) return {};
    final db = await DatabaseHelper.instance.database;
    final rows = await db.query('memorization_units', orderBy: 'id');
    final ranges = [
      for (final r in rows)
        if (pages.contains(r['id'] as int))
          ((r['surah_start'] as int) * 1000 + (r['ayah_start'] as int), (r['surah_end'] as int) * 1000 + (r['ayah_end'] as int)),
    ];
    return ayatInRanges(ayat, ranges);
  }

  Set<(int, int)> _skip(List<AyahLines> ayat, Set<int> surahs) => {
        for (final a in ayat)
          if (surahs.contains(a.surah)) (a.surah, a.ayah),
      };

  Future<Set<(int, int)>> _skipFor(List<AyahLines> ayat, Set<int> surahs, Set<int> pages) async =>
      {..._skip(ayat, surahs), ...await _ayatOnPages(ayat, pages)};

  Future<HifzSchedule> schedule(HifzPlanChoice c) async {
    final ayat = await ayahLines();
    final skip = await _skipFor(ayat, c.memorizedSurahs, c.memorizedPages);
    return compute(
      _generate,
      _GenArgs(ayat, c.direction, c.timeline, skip, totalDays: c.totalDays, finalPhaseDays: c.totalDays == null ? null : c.finalPhaseDays),
    );
  }

  /// Lines per day each timeline would need — for the plan chooser.
  Future<Map<HifzTimeline, double>> estimates(HifzDirection direction, Set<int> memorizedSurahs, {Set<int> memorizedPages = const {}}) async {
    final ayat = await ayahLines();
    final skip = await _skipFor(ayat, memorizedSurahs, memorizedPages);
    return compute(_estimate, _GenArgs(ayat, direction, HifzTimeline.months24, skip));
  }

  /// Every ayah memorized right now: surahs from «الحفظ» and pages in the
  /// review engine.
  Future<Set<(int, int)>> memorizedAyatNow() async {
    final ayat = await ayahLines();
    return _skipFor(ayat, await memorizedSurahs(), await memorizedPages());
  }

  /// HFZ-P8: new portions planned before today that are not memorized yet
  /// (measured from what was actually memorized, not from the calendar).
  Future<int> portionsBehind(HifzSchedule s, int dayNumber) async =>
      countPortionsBehind(s, dayNumber, await memorizedAyatNow());

  /// Starts the plan again from today, skipping everything memorized now.
  /// [keepEndDate] («أدرِك الموعد») keeps the old end date, so the daily
  /// portion grows; otherwise the plan gets its timeline's full length
  /// again from today. Returns the saved choice.
  Future<HifzPlanChoice> replan(HifzPlanChoice old, {required bool keepEndDate}) async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    int? total;
    if (keepEndDate) {
      final left = old.planDays - (old.dayNumber(today) - 1);
      total = left < minReplanDays ? minReplanDays : left;
    }
    final c = HifzPlanChoice(
      direction: old.direction,
      timeline: old.timeline,
      start: today,
      memorizedSurahs: await memorizedSurahs(),
      memorizedPages: await memorizedPages(),
      totalDays: total,
    );
    await save(c);
    return c;
  }

  /// The shortest plan «أدرِك الموعد» makes, so a plan that is nearly over
  /// still gets a sane daily portion.
  static const minReplanDays = 14;

  /// A surah's name for display.
  static String surahName(int n) => quranSurahs.firstWhere((s) => s.number == n, orElse: () => quranSurahs.first).name;
}

/// The four tracks of one plan day (§3.1): today's new portion (sabaq), the
/// link from yesterday's ending (rabṭ), the last [sabqiWindow] new portions
/// (sabqī), and the manzil — everything older, a [manzilCycle]-th per day.
class HifzToday {
  final DayPlan plan;
  final DayPlan? previousNew;
  final List<DayPlan> sabqi;
  final double manzilLines;
  const HifzToday({required this.plan, required this.previousNew, required this.sabqi, required this.manzilLines});

  /// Minutes, by the §3.4 model (2 min/line new, 2.5 min/page review) —
  /// `INFERENCE` until calibrated on real use.
  int get minutes {
    final newMin = plan.kind == DayKind.newPortion ? plan.lines * 2 : 0;
    final reviewPages = (sabqi.fold<double>(0, (s, d) => s + d.lines) + manzilLines) / HifzScheduleRepository.linesPerPage;
    return (newMin + reviewPages * 2.5).round();
  }

  static const sabqiWindow = 7;
  static const manzilCycle = 30;

  static HifzToday? of(HifzSchedule s, int dayNumber) {
    if (dayNumber < 1 || dayNumber > s.days.length) return null;
    final idx = dayNumber - 1;
    final before = s.days.take(idx).where((d) => d.kind == DayKind.newPortion).toList();
    final sabqi = before.length <= sabqiWindow ? before : before.sublist(before.length - sabqiWindow);
    final older = before.length <= sabqiWindow ? <DayPlan>[] : before.sublist(0, before.length - sabqiWindow);
    final olderLines = older.fold<double>(0, (t, d) => t + d.lines);
    return HifzToday(
      plan: s.days[idx],
      previousNew: before.isEmpty ? null : before.last,
      sabqi: sabqi,
      manzilLines: olderLines / manzilCycle,
    );
  }
}

/// `(surah, ayah)` of every ayah of [ayat] inside one of [ranges] (each
/// range `surah*1000+ayah` from–to, inclusive).
Set<(int, int)> ayatInRanges(List<AyahLines> ayat, List<(int, int)> ranges) {
  if (ranges.isEmpty) return {};
  final out = <(int, int)>{};
  for (final a in ayat) {
    final key = a.surah * 1000 + a.ayah;
    for (final r in ranges) {
      if (key >= r.$1 && key <= r.$2) {
        out.add((a.surah, a.ayah));
        break;
      }
    }
  }
  return out;
}

/// New portions of [s] planned before [dayNumber] whose first or last ayah
/// is not in [memorized].
int countPortionsBehind(HifzSchedule s, int dayNumber, Set<(int, int)> memorized) {
  var behind = 0;
  for (final d in s.days) {
    if (d.day >= dayNumber) break;
    if (d.kind != DayKind.newPortion) continue;
    if (!memorized.contains(d.from) || !memorized.contains(d.to)) behind++;
  }
  return behind;
}
