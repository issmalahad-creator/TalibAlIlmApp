/// KHATM_SYSTEM_AND_STYLE_REFERENCE.md §2.3 field 7أ — "توزيع ديناميكي للورد
/// على جلسات مرتبطة بالصلاة". A goal's daily target split across named
/// reading sessions, each anchored either to a real prayer time (read live
/// every day from the existing prayer-time engine, ± an optional minute
/// offset) or a fixed clock time (for sessions with no prayer concept, e.g.
/// "بعد الاستيقاظ"/"قبل النوم", or any session the student adds manually).
///
/// Purely a data record — no prayer-time lookup happens here (that's
/// [PrayerTimesRepository], read live by whatever renders/schedules a
/// session, never cached on the row itself, so a session always reflects
/// today's real prayer times, not the time they happened to be on when the
/// session was created).
class CompletionGoalSession {
  final int? id;
  final int goalId;
  final int sortOrder;
  final String label;
  final String anchorType; // 'prayer' | 'fixed'
  final String? anchorPrayer; // fajr|sunrise|dhuhr|asr|maghrib|isha — anchorType == 'prayer' only
  final int offsetMinutes; // anchorType == 'prayer' only; +after / -before
  final int? fixedHour; // anchorType == 'fixed' only
  final int? fixedMinute; // anchorType == 'fixed' only
  final int units;

  /// 'session' (§2.3.7أ, the wizard's intra-day prayer-time split — the
  /// same portion every day) or 'werd' (§2.5, one row per actual plan day,
  /// a roadmap across the whole goal — see [dailyWerdPattern]). Both kinds
  /// share this one table/model/editor ("نفس محرك الجلسات") but are always
  /// queried and replaced separately (`list_kind` filter), since a goal can
  /// have both at once and they answer different questions.
  final String listKind;

  /// Whether this row has a reminder at all — a werd, unlike a session,
  /// defaults to none (§2.5: "استطيع أن أعطيه توقيت وتنبيه، أو أن يكون بلا
  /// توقيت أو تنبيه"). A session (the original §2.3.7أ use) always has one,
  /// since the whole point of that list is prayer-time anchoring.
  final bool reminderEnabled;

  const CompletionGoalSession({
    this.id,
    required this.goalId,
    required this.sortOrder,
    required this.label,
    required this.anchorType,
    this.anchorPrayer,
    this.offsetMinutes = 0,
    this.fixedHour,
    this.fixedMinute,
    required this.units,
    this.listKind = 'session',
    this.reminderEnabled = true,
  });

  CompletionGoalSession copyWith({
    String? label,
    String? anchorType,
    String? anchorPrayer,
    int? offsetMinutes,
    int? fixedHour,
    int? fixedMinute,
    int? units,
    int? sortOrder,
    bool? reminderEnabled,
  }) =>
      CompletionGoalSession(
        id: id,
        goalId: goalId,
        sortOrder: sortOrder ?? this.sortOrder,
        label: label ?? this.label,
        anchorType: anchorType ?? this.anchorType,
        anchorPrayer: anchorType == 'fixed' ? null : (anchorPrayer ?? this.anchorPrayer),
        offsetMinutes: offsetMinutes ?? this.offsetMinutes,
        fixedHour: anchorType == 'prayer' ? null : (fixedHour ?? this.fixedHour),
        fixedMinute: anchorType == 'prayer' ? null : (fixedMinute ?? this.fixedMinute),
        units: units ?? this.units,
        listKind: listKind,
        reminderEnabled: reminderEnabled ?? this.reminderEnabled,
      );

  Map<String, Object?> toRow() => {
        'goal_id': goalId,
        'sort_order': sortOrder,
        'label': label,
        'anchor_type': anchorType,
        'anchor_prayer': anchorPrayer,
        'offset_minutes': offsetMinutes,
        'fixed_hour': fixedHour,
        'fixed_minute': fixedMinute,
        'units': units,
        'list_kind': listKind,
        'reminder_enabled': reminderEnabled ? 1 : 0,
      };

  factory CompletionGoalSession.fromRow(Map<String, Object?> row) => CompletionGoalSession(
        id: row['id'] as int,
        goalId: row['goal_id'] as int,
        sortOrder: row['sort_order'] as int,
        label: row['label'] as String,
        anchorType: row['anchor_type'] as String,
        anchorPrayer: row['anchor_prayer'] as String?,
        offsetMinutes: row['offset_minutes'] as int? ?? 0,
        fixedHour: row['fixed_hour'] as int?,
        fixedMinute: row['fixed_minute'] as int?,
        units: row['units'] as int,
        listKind: row['list_kind'] as String? ?? 'session',
        reminderEnabled: (row['reminder_enabled'] as int?) != 0,
      );
}

/// The two ready-made distribution patterns from §2.3.7أ — pure functions,
/// no AI/heuristic guessing, matching the app's existing "explicit rules
/// only" philosophy (`WorshipCoachRepository.focusAreaFor()`). Each returns
/// unsaved sessions (`goalId: 0`, no `id`) for the wizard's live preview;
/// the caller assigns the real `goalId` at save time.

/// النمط أ — 7 جلسات شبه متساوية: 5 صلوات + بعد الاستيقاظ + قبل النوم.
/// `base = target ÷ 7` (floor), الباقي يوزَّع صفحة واحدة لكل جلسة من الأول.
/// Always applicable for any `target >= 1`.
List<CompletionGoalSession> equalSessionPattern(int dailyTarget) {
  final target = dailyTarget < 1 ? 1 : dailyTarget;
  const labels = ['بعد الاستيقاظ', 'الفجر', 'الظهر', 'العصر', 'المغرب', 'العشاء', 'قبل النوم'];
  const prayers = [null, 'fajr', 'dhuhr', 'asr', 'maghrib', 'isha', null];
  final base = target ~/ 7;
  final remainder = target % 7;
  return List.generate(7, (i) {
    final prayer = prayers[i];
    return CompletionGoalSession(
      goalId: 0,
      sortOrder: i,
      label: labels[i],
      anchorType: prayer == null ? 'fixed' : 'prayer',
      anchorPrayer: prayer,
      fixedHour: prayer == null ? (i == 0 ? 6 : 22) : null,
      fixedMinute: prayer == null ? 0 : null,
      units: base + (i < remainder ? 1 : 0),
    );
  });
}

/// النمط ب — 4 جلسات رئيسية (الفجر/الظهر/العصر/العشاء) + 3 خفيفة ثابتة
/// (الشروق/المغرب/قبل النوم، صفحتان لكل منها). الباقي بعد الخفيفة الثلاث
/// يُقسَّم على الأربع الرئيسية، وكسر القسمة كاملًا لجلسة العشاء. Hidden by
/// the caller (not computed here) when `dailyTarget < 7`.
List<CompletionGoalSession> focusedSessionPattern(int dailyTarget) {
  const lightUnits = 2;
  final remaining = dailyTarget - (lightUnits * 3);
  final mainBase = remaining ~/ 4;
  final mainRemainder = remaining % 4;
  // fajr, sunrise(light), dhuhr, asr, maghrib(light), isha(+remainder), sleep(light)
  return [
    CompletionGoalSession(goalId: 0, sortOrder: 0, label: 'الفجر', anchorType: 'prayer', anchorPrayer: 'fajr', units: mainBase),
    CompletionGoalSession(goalId: 0, sortOrder: 1, label: 'الشروق', anchorType: 'prayer', anchorPrayer: 'sunrise', units: lightUnits),
    CompletionGoalSession(goalId: 0, sortOrder: 2, label: 'الظهر', anchorType: 'prayer', anchorPrayer: 'dhuhr', units: mainBase),
    CompletionGoalSession(goalId: 0, sortOrder: 3, label: 'العصر', anchorType: 'prayer', anchorPrayer: 'asr', units: mainBase),
    CompletionGoalSession(goalId: 0, sortOrder: 4, label: 'المغرب', anchorType: 'prayer', anchorPrayer: 'maghrib', units: lightUnits),
    CompletionGoalSession(goalId: 0, sortOrder: 5, label: 'العشاء', anchorType: 'prayer', anchorPrayer: 'isha', units: mainBase + mainRemainder),
    CompletionGoalSession(goalId: 0, sortOrder: 6, label: 'قبل النوم', anchorType: 'fixed', fixedHour: 22, fixedMinute: 0, units: lightUnits),
  ];
}

/// §2.3.7أ's حالة حدّية — "يُخفى تلقائيًا إن كان daily_target < 7 ... لا قيم
/// سالبة أبدًا".
bool focusedPatternApplicable(int dailyTarget) => dailyTarget >= 7;

/// §2.5 (merged into this engine 2026-09-18 per Ismail's own words: "أريده
/// أن يكون ديناميكي متغير ويُحسب") — one werd per actual plan day, not a
/// fixed 7. Same floor+remainder split as [equalSessionPattern] (no
/// AI/heuristic — a plain even division with the remainder given to the
/// first days, in order), generalized from 7 to [days]. No reminder by
/// default (`reminderEnabled: false` — see [CompletionGoalSession]'s own
/// doc comment for why a werd's timing is opt-in, unlike a session's).
/// `dailyWerdPattern.length == days` always, for any `totalUnits >= days`
/// or not — the split never produces a negative or skips a day.
List<CompletionGoalSession> dailyWerdPattern(int totalUnits, int days) {
  final n = days < 1 ? 1 : days;
  final base = totalUnits ~/ n;
  final remainder = totalUnits % n;
  return List.generate(n, (i) {
    return CompletionGoalSession(
      goalId: 0,
      sortOrder: i,
      label: 'الورد ${i + 1}',
      anchorType: 'fixed',
      fixedHour: 20,
      fixedMinute: 0,
      units: base + (i < remainder ? 1 : 0),
      listKind: 'werd',
      reminderEnabled: false,
    );
  });
}

/// Keeps a session list summing to a new daily target after the target
/// changes (duration, range or preset) — FIX_PLAN QTL-P6. The difference
/// goes to the last session; when the target drops, it comes off the last
/// sessions first, never below zero. The sessions the person set up stay.
List<CompletionGoalSession> rebalanceSessionsToTarget(List<CompletionGoalSession> sessions, int target) {
  if (sessions.isEmpty) return sessions;
  final goal = target < 0 ? 0 : target;
  final next = [...sessions];
  var diff = goal - next.fold<int>(0, (sum, s) => sum + s.units);
  if (diff > 0) {
    next[next.length - 1] = next.last.copyWith(units: next.last.units + diff);
    return next;
  }
  for (var i = next.length - 1; i >= 0 && diff < 0; i--) {
    final take = next[i].units < -diff ? next[i].units : -diff;
    next[i] = next[i].copyWith(units: next[i].units - take);
    diff += take;
  }
  return next;
}
