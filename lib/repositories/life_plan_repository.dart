import 'package:sqflite/sqflite.dart';

import '../data/life_plan_suggestions.dart';
import '../db/database_helper.dart';
import '../models/life_plan.dart';
import '../utils/calendar_days.dart';

/// «مُحرّك الحياة» — L1 (`docs/LIFE_ENGINE.md`). The continuous daily engine
/// over `life_pillars` / `life_slots` / `life_day_slots` (migration v55).
///
/// Nothing here is bounded to 90 days: the day number is `date − startDate`,
/// progress is rolling windows, and the streak tolerates a miss. Local
/// sqflite is the source of truth for ticks (offline‑first); the Sheet /
/// Supabase bridges (L6/L7) layer on top without changing this contract.
class LifePlanRepository {
  Future<Database> get _db async => DatabaseHelper.instance.database;

  static String ymd(DateTime d) =>
      '${d.year.toString().padLeft(4, '0')}-'
      '${d.month.toString().padLeft(2, '0')}-'
      '${d.day.toString().padLeft(2, '0')}';

  static String today() => ymd(DateTime.now());

  static DateTime parseYmd(String s) {
    final p = s.split('-');
    return DateTime(int.parse(p[0]), int.parse(p[1]), int.parse(p[2]));
  }

  // ── seed / meta ──────────────────────────────────────────────────────

  /// Starts the engine for a new user: the day count and the defaults —
  /// and NO plan. Since 2026‑11‑12 every user starts with an empty plan and
  /// picks from [kLifeSuggestionPacks] (or builds their own); an existing
  /// install keeps whatever plan it already has.
  Future<void> ensureStarted() async {
    final db = await _db;
    final b = db.batch();
    for (final e in {
      'start_date': today(),
      'cycle_len': '90',
      'streak_threshold': '0.6',
      'grace_per_week': '1',
    }.entries) {
      b.insert('life_meta', {'k': e.key, 'v': e.value},
          conflictAlgorithm: ConflictAlgorithm.ignore);
    }
    await b.commit(noResult: true);
  }

  Future<String?> meta(String key) async {
    final db = await _db;
    final r = await db.query('life_meta',
        columns: ['v'], where: 'k = ?', whereArgs: [key], limit: 1);
    return r.isEmpty ? null : r.first['v'] as String?;
  }

  Future<void> setMeta(String key, String value) async {
    final db = await _db;
    await db.insert('life_meta', {'k': key, 'v': value},
        conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<DateTime> startDate() async {
    final s = await meta('start_date');
    if (s == null) {
      await ensureStarted();
      return parseYmd((await meta('start_date')) ?? today());
    }
    return parseYmd(s);
  }

  Future<int> dayIndex([DateTime? on]) async {
    final start = await startDate();
    final d = on ?? DateTime.now();
    return calendarDaysBetween(start, d);
  }

  // ── structure ────────────────────────────────────────────────────────

  Future<List<LifePillar>> pillars({bool includeArchived = false}) async {
    final db = await _db;
    final rows = await db.query('life_pillars',
        where: includeArchived ? null : 'archived = 0',
        orderBy: 'sort ASC, key ASC');
    return rows.map(LifePillar.fromRow).toList();
  }

  Future<List<LifeSlot>> slots({bool includeArchived = false}) async {
    final db = await _db;
    final rows = await db.query('life_slots',
        where: includeArchived ? null : 'archived = 0',
        orderBy: 'sort ASC, start_min ASC');
    return rows.map(LifeSlot.fromRow).toList();
  }

  /// The slot whose window contains `now` (local), or null (before/after the
  /// day, or in a gap).
  Future<LifeSlot?> currentSlot([DateTime? now]) async {
    final t = now ?? DateTime.now();
    final m = t.hour * 60 + t.minute;
    for (final s in await slots()) {
      if (s.containsMinute(m)) return s;
    }
    return null;
  }

  // ── authoring (L6-DYN #1) ────────────────────────────────────────────
  //
  // The plan is the user's to shape, not a frozen copy of the sheet. All
  // writes are local + immediate. Deletes are **soft** (`archived = 1`) so
  // past progress and old ticks stay meaningful; a hard delete is offered
  // only for a custom row that was never ticked.

  static const _pillarCols = {
    'key', 'label', 'emoji', 'target_text', 'cadence', 'weekly_target',
    'sort', 'color', 'archived'
  };
  static const _slotCols = {
    'slot_no', 'start_min', 'end_min', 'activity', 'mihwar', 'pillar_key',
    'sort', 'archived', 'qty_target', 'qty_unit'
  };

  Future<void> upsertPillar(LifePillar p) async {
    final db = await _db;
    final row = {
      for (final e in p.toRow().entries)
        if (_pillarCols.contains(e.key)) e.key: e.value,
    };
    await db.insert('life_pillars', row,
        conflictAlgorithm: ConflictAlgorithm.replace);
  }

  /// A fresh key for a user-made pillar: `custom_1`, `custom_2`, … (never
  /// collides with a seed key or an archived one).
  Future<String> newPillarKey() async {
    final db = await _db;
    final rows = await db.query('life_pillars', columns: ['key']);
    final used = {for (final r in rows) r['key'] as String};
    var n = 1;
    while (used.contains('custom_$n')) {
      n++;
    }
    return 'custom_$n';
  }

  Future<void> setPillarArchived(String key, bool archived) async {
    final db = await _db;
    await db.update('life_pillars', {'archived': archived ? 1 : 0},
        where: 'key = ?', whereArgs: [key]);
    if (archived) {
      // a retired pillar must not keep pointing slots at itself
      await db.update('life_slots', {'pillar_key': null},
          where: 'pillar_key = ?', whereArgs: [key]);
    }
  }

  /// True only for a user-made (or suggestion-added) pillar with no slot pointing at it and no
  /// historical tick under any such slot — safe to remove outright.
  Future<bool> canHardDeletePillar(String key) async {
    if (!key.startsWith('custom_') && !key.startsWith('sug_')) return false;
    final db = await _db;
    final slotUse = Sqflite.firstIntValue(await db.rawQuery(
        'SELECT COUNT(*) FROM life_slots WHERE pillar_key = ?', [key]));
    return (slotUse ?? 0) == 0;
  }

  Future<void> hardDeletePillar(String key) async {
    if (!await canHardDeletePillar(key)) {
      await setPillarArchived(key, true);
      return;
    }
    final db = await _db;
    await db.delete('life_pillars', where: 'key = ?', whereArgs: [key]);
  }

  /// Persist a new `sort` for each key, in the given order (0-based).
  Future<void> reorderPillars(List<String> keysInOrder) async {
    final db = await _db;
    await db.transaction((txn) async {
      for (var i = 0; i < keysInOrder.length; i++) {
        await txn.update('life_pillars', {'sort': i},
            where: 'key = ?', whereArgs: [keysInOrder[i]]);
      }
    });
  }

  /// Insert or update a slot. `slotNo <= 0` means "new" — a stable id is
  /// allocated as `max(slot_no) + 1` (archived rows included, so an id is
  /// never reused and old ticks can't be reattached).
  Future<int> upsertSlot(LifeSlot s) async {
    final db = await _db;
    var no = s.slotNo;
    if (no <= 0) {
      no = (Sqflite.firstIntValue(await db.rawQuery(
                  'SELECT MAX(slot_no) FROM life_slots')) ??
              0) +
          1;
    }
    final isNew = s.slotNo <= 0;
    final row = {
      for (final e in s.copyWith().toRow().entries)
        if (_slotCols.contains(e.key)) e.key: e.value,
    }..['slot_no'] = no;
    await db.insert('life_slots', row,
        conflictAlgorithm: ConflictAlgorithm.replace);
    if (isNew) await _placeByTime(no, s.startMin);
    return no;
  }

  /// A new block takes its place by its start time among the live blocks,
  /// after any that start at the same time, keeping the order the student
  /// dragged. It used to be saved with sort 0, and the day lists blocks by
  /// sort first, so «أضِف فترة» at 21:00 showed at the top (found while
  /// writing the day 150 how-to video, 2026-12-23).
  Future<void> _placeByTime(int slotNo, int startMin) async {
    final db = await _db;
    await db.transaction((txn) async {
      final rows = await txn.query('life_slots',
          columns: ['slot_no', 'start_min'],
          where: 'archived = 0 AND slot_no != ?',
          whereArgs: [slotNo],
          orderBy: 'sort ASC, start_min ASC');
      final order = [for (final r in rows) r['slot_no'] as int];
      var at = rows.indexWhere((r) => (r['start_min'] as int) > startMin);
      if (at < 0) at = order.length;
      order.insert(at, slotNo);
      for (var i = 0; i < order.length; i++) {
        await txn.update('life_slots', {'sort': i},
            where: 'slot_no = ?', whereArgs: [order[i]]);
      }
    });
  }

  Future<void> setSlotArchived(int slotNo, bool archived) async {
    final db = await _db;
    await db.update('life_slots', {'archived': archived ? 1 : 0},
        where: 'slot_no = ?', whereArgs: [slotNo]);
  }

  Future<bool> canHardDeleteSlot(int slotNo) async {
    final db = await _db;
    final ticks = Sqflite.firstIntValue(await db.rawQuery(
        'SELECT COUNT(*) FROM life_day_slots WHERE slot_no = ?', [slotNo]));
    return (ticks ?? 0) == 0;
  }

  Future<void> hardDeleteSlot(int slotNo) async {
    if (!await canHardDeleteSlot(slotNo)) {
      await setSlotArchived(slotNo, true);
      return;
    }
    final db = await _db;
    await db.delete('life_slots', where: 'slot_no = ?', whereArgs: [slotNo]);
  }

  Future<void> reorderSlots(List<int> slotNosInOrder) async {
    final db = await _db;
    await db.transaction((txn) async {
      for (var i = 0; i < slotNosInOrder.length; i++) {
        await txn.update('life_slots', {'sort': i},
            where: 'slot_no = ?', whereArgs: [slotNosInOrder[i]]);
      }
    });
  }

  // ── suggestions (2026‑11‑12) ─────────────────────────────────────────

  /// The suggestion packs not yet in the plan (a pack whose pillar is live
  /// is hidden; an archived one may be added back).
  Future<List<LifeSuggestionPack>> availableSuggestions() async {
    final live = {for (final p in await pillars()) p.key};
    return [
      for (final s in kLifeSuggestionPacks)
        if (!live.contains(s.key)) s,
    ];
  }

  /// Add the chosen packs: each pillar (after the existing ones) and its
  /// blocks (new ids, after the existing blocks, in time order). Packs
  /// already live are skipped, so a double tap never duplicates.
  Future<void> addSuggestions(Iterable<LifeSuggestionPack> packs, String lang) async {
    final live = {for (final p in await pillars()) p.key};
    final todo = [for (final p in packs) if (!live.contains(p.key)) p];
    if (todo.isEmpty) return;
    final db = await _db;
    await db.transaction((txn) async {
      var pSort = (Sqflite.firstIntValue(
                  await txn.rawQuery('SELECT MAX(sort) FROM life_pillars')) ??
              -1) +
          1;
      var no = Sqflite.firstIntValue(
              await txn.rawQuery('SELECT MAX(slot_no) FROM life_slots')) ??
          0;
      var sSort = (Sqflite.firstIntValue(
                  await txn.rawQuery('SELECT MAX(sort) FROM life_slots')) ??
              -1) +
          1;
      final newSlots = [for (final p in todo) ...p.slots(lang)]
        ..sort((a, b) => a.startMin.compareTo(b.startMin));
      for (final p in todo) {
        await txn.insert('life_pillars', p.pillar(lang, sort: pSort++).toRow(),
            conflictAlgorithm: ConflictAlgorithm.replace);
      }
      for (final s in newSlots) {
        final row = {
          for (final e in s.toRow().entries)
            if (_slotCols.contains(e.key)) e.key: e.value,
        }
          ..['slot_no'] = ++no
          ..['sort'] = sSort++;
        await txn.insert('life_slots', row);
      }
    });
  }

  // ── tasks & MITs (L6-DYN #3) ─────────────────────────────────────────
  //
  // A layer above the schedule: recurring habits + one-time milestones
  // (`life_tasks` / `life_task_log`) and the "most important 3" for a date
  // (`life_day_mit`). All optional — the engine runs the same without any.

  Future<List<LifeTask>> tasks({bool includeArchived = false}) async {
    final db = await _db;
    final rows = await db.query('life_tasks',
        where: includeArchived ? null : 'archived = 0',
        orderBy: 'sort ASC, id ASC');
    return rows.map(LifeTask.fromRow).toList();
  }

  Future<int> upsertTask(LifeTask t) async {
    final db = await _db;
    final row = t.toRow();
    if (t.id == 0 && (row['created_date'] as String? ?? '').isEmpty) {
      row['created_date'] = today();
    }
    if (t.id == 0) {
      return db.insert('life_tasks', row);
    }
    await db.update('life_tasks', row, where: 'id = ?', whereArgs: [t.id]);
    return t.id;
  }

  Future<void> setTaskArchived(int id, bool archived) async {
    final db = await _db;
    await db.update('life_tasks', {'archived': archived ? 1 : 0},
        where: 'id = ?', whereArgs: [id]);
  }

  Future<bool> canHardDeleteTask(int id) async {
    final db = await _db;
    final logs = Sqflite.firstIntValue(await db.rawQuery(
        'SELECT COUNT(*) FROM life_task_log WHERE task_id = ?', [id]));
    return (logs ?? 0) == 0;
  }

  Future<void> hardDeleteTask(int id) async {
    if (!await canHardDeleteTask(id)) {
      await setTaskArchived(id, true);
      return;
    }
    final db = await _db;
    await db.delete('life_tasks', where: 'id = ?', whereArgs: [id]);
  }

  Future<void> reorderTasks(List<int> idsInOrder) async {
    final db = await _db;
    await db.transaction((txn) async {
      for (var i = 0; i < idsInOrder.length; i++) {
        await txn.update('life_tasks', {'sort': i},
            where: 'id = ?', whereArgs: [idsInOrder[i]]);
      }
    });
  }

  /// Per-task state on [date]: `progress` 0..1 (a bare log row with no
  /// `progress` counts as 1) and the raw `qty`.
  Future<Map<int, ({double progress, int qty})>> taskStates(String date) async {
    final db = await _db;
    final rows = await db.query('life_task_log',
        columns: ['task_id', 'progress', 'qty'],
        where: 'date = ?',
        whereArgs: [date]);
    final out = <int, ({double progress, int qty})>{};
    for (final r in rows) {
      final p = (r['progress'] as num?)?.toDouble() ?? 1.0;
      out[(r['task_id'] as num).toInt()] =
          (progress: p.clamp(0.0, 1.0), qty: (r['qty'] as num?)?.toInt() ?? 0);
    }
    return out;
  }

  /// Recurring-task ids that are **fully** done on [date].
  Future<Set<int>> taskLog(String date) async {
    final st = await taskStates(date);
    return {
      for (final e in st.entries)
        if (e.value.progress >= 1.0) e.key,
    };
  }

  Future<void> _writeTaskLog(
      String date, int taskId, double progress, int? qty) async {
    final db = await _db;
    if (progress <= 0) {
      await db.delete('life_task_log',
          where: 'date = ? AND task_id = ?', whereArgs: [date, taskId]);
      return;
    }
    await db.insert(
      'life_task_log',
      {
        'date': date,
        'task_id': taskId,
        'done_at': DateTime.now().millisecondsSinceEpoch,
        'progress': progress.clamp(0.0, 1.0),
        'qty': qty,
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<bool> toggleTask(String date, int taskId) async {
    final on = (await taskStates(date))[taskId] != null;
    await _writeTaskLog(date, taskId, on ? 0.0 : 1.0, null);
    return !on;
  }

  /// Tap-cycle a daily recurring task: 0 → 0.5 → 1 → 0.
  Future<double> cycleTask(String date, int taskId) async {
    final cur = (await taskStates(date))[taskId]?.progress ?? 0.0;
    final next = cur >= 1.0
        ? 0.0
        : cur >= 0.5
            ? 1.0
            : 0.5;
    await _writeTaskLog(date, taskId, next, null);
    return next;
  }

  Future<void> setTaskQty(String date, int taskId, int qty) async {
    final t = (await tasks(includeArchived: true))
        .firstWhere((e) => e.id == taskId,
            orElse: () => const LifeTask(title: ''));
    final target = t.qtyTarget;
    final q = target > 0 ? qty.clamp(0, target) : (qty < 0 ? 0 : qty);
    final p = target > 0 ? (q / target).clamp(0.0, 1.0) : (q > 0 ? 1.0 : 0.0);
    await _writeTaskLog(date, taskId, p.toDouble(), q);
  }

  /// Completions of a weekly recurring task inside the 7 days ending
  /// [weekEnding] (inclusive) — for the "2 / 5 this week" readout. A day
  /// counts once it has any log row (partial or full).
  Future<int> weeklyTaskDone(int taskId, String weekEnding) async {
    final end = parseYmd(weekEnding);
    final start = ymd(end.subtract(const Duration(days: 6)));
    final db = await _db;
    return Sqflite.firstIntValue(await db.rawQuery(
          'SELECT COUNT(*) FROM life_task_log '
          'WHERE task_id = ? AND date BETWEEN ? AND ?',
          [taskId, start, weekEnding],
        )) ??
        0;
  }

  Future<void> setMilestoneDone(int id, bool done) async {
    final db = await _db;
    await db.update('life_tasks', {'done_date': done ? today() : null},
        where: 'id = ?', whereArgs: [id]);
  }

  /// The whole task picture for [date], composed so the UI does no math.
  Future<LifeDayTasks> tasksForDay(String date) async {
    final all = await tasks();
    final st = await taskStates(date);
    final daily = all.where((t) => t.isDailyRecurring).toList();
    final weekly = [
      for (final t in all.where((t) => t.isWeekly))
        (task: t, doneThisWeek: await weeklyTaskDone(t.id, date)),
    ];
    final milestones = all.where((t) => t.isMilestone).toList();
    return LifeDayTasks(
      date: date,
      daily: daily,
      dailyDone: {
        for (final t in daily)
          if ((st[t.id]?.progress ?? 0) >= 1.0) t.id,
      },
      dailyProgress: {for (final t in daily) t.id: st[t.id]?.progress ?? 0.0},
      dailyQty: {
        for (final t in daily)
          if (st[t.id] != null) t.id: st[t.id]!.qty,
      },
      weekly: weekly,
      milestonesOpen: milestones.where((t) => !t.milestoneDone).toList(),
      milestonesDoneToday:
          milestones.where((t) => t.doneDate == date).toList(),
    );
  }

  // ── MITs — the "most important 3" for a date ──────────────────────────

  Future<List<LifeMit>> mitFor(String date) async {
    final db = await _db;
    final rows = await db.query('life_day_mit',
        where: 'date = ?', whereArgs: [date], orderBy: 'slot ASC');
    final bySlot = {
      for (final r in rows) (r['slot'] as num).toInt(): LifeMit.fromRow(r),
    };
    return [
      for (var i = 0; i < 3; i++)
        bySlot[i] ?? LifeMit(date: date, slot: i),
    ];
  }

  Future<void> setMitText(String date, int slot, String text) async {
    final db = await _db;
    final t = text.trim();
    if (t.isEmpty) {
      // clearing the text retires the row (and its done flag)
      await db.delete('life_day_mit',
          where: 'date = ? AND slot = ?', whereArgs: [date, slot]);
      return;
    }
    final existing = await db.query('life_day_mit',
        where: 'date = ? AND slot = ?', whereArgs: [date, slot], limit: 1);
    await db.insert(
      'life_day_mit',
      {
        'date': date,
        'slot': slot,
        'text': t,
        'done': existing.isEmpty ? 0 : existing.first['done'],
        'done_at': existing.isEmpty ? null : existing.first['done_at'],
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  /// Flip a MIT's done flag. No-op on an empty slot (nothing to complete).
  Future<bool> toggleMit(String date, int slot) async {
    final db = await _db;
    final rows = await db.query('life_day_mit',
        where: 'date = ? AND slot = ?', whereArgs: [date, slot], limit: 1);
    if (rows.isEmpty || ((rows.first['text'] ?? '') as String).trim().isEmpty) {
      return false;
    }
    final next = ((rows.first['done'] as num?)?.toInt() ?? 0) == 0;
    await db.update(
      'life_day_mit',
      {
        'done': next ? 1 : 0,
        'done_at': next ? DateTime.now().millisecondsSinceEpoch : null,
      },
      where: 'date = ? AND slot = ?',
      whereArgs: [date, slot],
    );
    return next;
  }

  /// `(done, total)` over the non-empty MITs of [date].
  Future<({int done, int total})> mitProgress(String date) async {
    final m = (await mitFor(date)).where((e) => !e.isEmpty).toList();
    return (done: m.where((e) => e.done).length, total: m.length);
  }

  // ── ticks (L6-DYN #4 · tap-cycle + quantity) ─────────────────────────

  /// A slot's stored state for [date]: `progress` 0..1 and the raw `qty`
  /// (for a quantity slot). A slot absent from the map is untouched (0).
  /// `progress` reads the new column, falling back to the legacy `done`
  /// flag for rows written before v60.
  Future<Map<int, ({double progress, int qty})>> slotStates(String date) async {
    final db = await _db;
    final rows = await db.query('life_day_slots',
        columns: ['slot_no', 'done', 'progress', 'qty'],
        where: 'date = ?',
        whereArgs: [date]);
    final out = <int, ({double progress, int qty})>{};
    for (final r in rows) {
      final p = (r['progress'] as num?)?.toDouble() ??
          (((r['done'] as num?)?.toInt() ?? 0) == 1 ? 1.0 : 0.0);
      out[(r['slot_no'] as num).toInt()] =
          (progress: p.clamp(0.0, 1.0), qty: (r['qty'] as num?)?.toInt() ?? 0);
    }
    return out;
  }

  /// Slots at 100% on [date] — kept for callers that only care about "done".
  Future<Set<int>> doneSlots(String date) async {
    final st = await slotStates(date);
    return {
      for (final e in st.entries)
        if (e.value.progress >= 1.0) e.key,
    };
  }

  Future<void> _writeSlot(
      String date, int slotNo, double progress, int? qty) async {
    final db = await _db;
    final full = progress >= 1.0;
    await db.insert(
      'life_day_slots',
      {
        'date': date,
        'slot_no': slotNo,
        'done': full ? 1 : 0,
        'done_at': full ? DateTime.now().millisecondsSinceEpoch : null,
        'progress': progress.clamp(0.0, 1.0),
        'qty': qty,
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> setSlotDone(String date, int slotNo, bool done) =>
      _writeSlot(date, slotNo, done ? 1.0 : 0.0, null);

  Future<bool> toggleSlot(String date, int slotNo) async {
    final cur = (await slotStates(date))[slotNo]?.progress ?? 0.0;
    final next = cur < 1.0;
    await setSlotDone(date, slotNo, next);
    return next;
  }

  /// Tap-cycle a non-quantity slot: 0 → 0.5 → 1 → 0. Returns the new value.
  Future<double> cycleSlot(String date, int slotNo) async {
    final cur = (await slotStates(date))[slotNo]?.progress ?? 0.0;
    final next = cur >= 1.0
        ? 0.0
        : cur >= 0.5
            ? 1.0
            : 0.5;
    await _writeSlot(date, slotNo, next, null);
    return next;
  }

  /// Set the count for a quantity slot; progress = qty / target.
  Future<void> setSlotQty(String date, int slotNo, int qty) async {
    final s = (await slots(includeArchived: true))
        .firstWhere((e) => e.slotNo == slotNo, orElse: () => const LifeSlot(
            slotNo: 0, startMin: 0, endMin: 0, activity: ''));
    final target = s.qtyTarget;
    final q = target > 0 ? qty.clamp(0, target) : (qty < 0 ? 0 : qty);
    final p = target > 0 ? (q / target).clamp(0.0, 1.0) : (q > 0 ? 1.0 : 0.0);
    await _writeSlot(date, slotNo, p.toDouble(), q);
  }

  // ── progress ─────────────────────────────────────────────────────────

  Future<LifeDayProgress> progress(String date) async {
    final all = await slots();
    final st = await slotStates(date);
    final slotProgress = <int, double>{};
    final slotQty = <int, int>{};
    final byPillarSum = <String, double>{};
    final byPillarTot = <String, int>{};
    for (final s in all) {
      final p = st[s.slotNo]?.progress ?? 0.0;
      slotProgress[s.slotNo] = p;
      if (st[s.slotNo] != null) slotQty[s.slotNo] = st[s.slotNo]!.qty;
      if (s.isTracked) {
        final k = s.pillarKey!;
        byPillarSum[k] = (byPillarSum[k] ?? 0) + p;
        byPillarTot[k] = (byPillarTot[k] ?? 0) + 1;
      }
    }
    final doneNos = {
      for (final e in slotProgress.entries)
        if (e.value >= 1.0) e.key,
    };
    return LifeDayProgress(
      date: date,
      dayIndex: await dayIndex(parseYmd(date)),
      doneCount: doneNos.length,
      totalCount: all.length,
      doneSlotNos: doneNos,
      slotProgress: slotProgress,
      slotQty: slotQty,
      byPillar: {
        for (final k in byPillarTot.keys)
          k: byPillarTot[k] == 0 ? 0.0 : byPillarSum[k]! / byPillarTot[k]!,
      },
    );
  }

  /// Whole‑day fraction for every date in `[from, to]` (inclusive), in ONE
  /// query — for the heatmap. Sums each slot's `progress` (or the legacy
  /// `done`) over the day. Dates with no rows are absent (→ 0).
  Future<Map<String, double>> dayPercents(String from, String to) async {
    final total = (await slots()).length;
    if (total == 0) return {};
    final db = await _db;
    final rows = await db.rawQuery(
      'SELECT date, SUM(COALESCE(progress, done)) AS s FROM life_day_slots '
      'WHERE date BETWEEN ? AND ? GROUP BY date',
      [from, to],
    );
    final out = <String, double>{};
    for (final r in rows) {
      out[r['date'] as String] =
          (((r['s'] as num?)?.toDouble() ?? 0) / total).clamp(0.0, 1.0);
    }
    return out;
  }

  /// Per‑pillar momentum now (last 7 days) vs the previous 7 — L3 forecast.
  /// `{key: (now, prev, slipping)}` where `slipping` marks a real drop.
  Future<Map<String, ({double now, double prev, bool slipping})>>
      pillarMomentumTrend() async {
    final ps = await pillars();
    final today = DateTime.now();
    Future<Map<String, double>> windowAvg(int offset) async {
      final acc = {for (final p in ps) p.key: 0.0};
      for (var i = 0; i < 7; i++) {
        final byP = (await progress(
                ymd(today.subtract(Duration(days: offset + i)))))
            .byPillar;
        for (final p in ps) {
          acc[p.key] = acc[p.key]! + (byP[p.key] ?? 0.0);
        }
      }
      return {for (final p in ps) p.key: acc[p.key]! / 7};
    }

    final now = await windowAvg(0);
    final prev = await windowAvg(7);
    return {
      for (final p in ps)
        p.key: (
          now: now[p.key]!,
          prev: prev[p.key]!,
          slipping: now[p.key]! < prev[p.key]! * 0.6 ||
              (prev[p.key]! >= 0.3 && now[p.key]! < 0.3),
        ),
    };
  }

  /// Average whole‑day percent over the last [days] days ending today.
  Future<double> rollingAverage(int days) async {
    if (days <= 0) return 0;
    final now = DateTime.now();
    final byDate = await _dayTotals(ymd(addCalendarDays(now, -(days - 1))), ymd(now));
    var sum = 0.0;
    for (var i = 0; i < days; i++) {
      sum += byDate[ymd(addCalendarDays(now, -i))]?.percent ?? 0.0;
    }
    return sum / days;
  }

  /// Per date in `[from, to]`: the same whole‑day percent and done count
  /// [progress] gives (each current slot clamped to 0..1, rows of deleted
  /// slots ignored), in ONE query — [rollingAverage] and [streak] used to
  /// call [progress] once per day, several thousand queries for a user a
  /// year in.
  Future<Map<String, ({double percent, int doneCount})>> _dayTotals(String from, String to) async {
    final all = await slots();
    if (all.isEmpty) return {};
    final live = {for (final s in all) s.slotNo};
    final db = await _db;
    final rows = await db.query('life_day_slots',
        columns: ['date', 'slot_no', 'done', 'progress'],
        where: 'date BETWEEN ? AND ?',
        whereArgs: [from, to]);
    final sum = <String, double>{};
    final done = <String, int>{};
    for (final r in rows) {
      if (!live.contains((r['slot_no'] as num).toInt())) continue;
      final p = ((r['progress'] as num?)?.toDouble() ??
              (((r['done'] as num?)?.toInt() ?? 0) == 1 ? 1.0 : 0.0))
          .clamp(0.0, 1.0);
      final d = r['date'] as String;
      sum[d] = (sum[d] ?? 0) + p;
      if (p >= 1.0) done[d] = (done[d] ?? 0) + 1;
    }
    return {
      for (final d in sum.keys)
        d: (percent: (sum[d]! / all.length).clamp(0.0, 1.0), doneCount: done[d] ?? 0),
    };
  }

  /// Consecutive days (ending today, or yesterday if today is still empty)
  /// at or above `streak_threshold`. A sub‑threshold day costs one "grace";
  /// more than `grace_per_week` graces inside any trailing 7‑day window
  /// breaks the streak.
  Future<int> streak() async {
    final threshold =
        double.tryParse(await meta('streak_threshold') ?? '') ?? 0.6;
    final gracePerWeek =
        int.tryParse(await meta('grace_per_week') ?? '') ?? 1;
    final now = DateTime.now();
    final byDate = await _dayTotals(ymd(addCalendarDays(now, -400)), ymd(now));
    final startIdx =
        (byDate[ymd(now)]?.doneCount ?? 0) > 0 ? 0 : 1; // skip an empty today
    var count = 0;
    final graceDates = <int>[];
    for (var i = startIdx; i < 400; i++) {
      final pct = byDate[ymd(addCalendarDays(now, -i))]?.percent ?? 0.0;
      if (pct >= threshold) {
        count++;
        continue;
      }
      // a miss — spend a grace if this week still has one
      graceDates.removeWhere((g) => g > i + 6);
      if (graceDates.length < gracePerWeek) {
        graceDates.add(i);
        count++;
        continue;
      }
      break;
    }
    return count;
  }

  /// Per‑pillar momentum over the last 7 days — recent days weighted more
  /// (7,6,…,1). 0..1. Lets L3 forecast "this pillar is slipping".
  Future<Map<String, double>> pillarMomentum() async {
    final ps = await pillars();
    final now = DateTime.now();
    final acc = {for (final p in ps) p.key: 0.0};
    final wsum = {for (final p in ps) p.key: 0.0};
    for (var i = 0; i < 7; i++) {
      final w = (7 - i).toDouble();
      final byP = (await progress(ymd(now.subtract(Duration(days: i))))).byPillar;
      for (final p in ps) {
        acc[p.key] = acc[p.key]! + w * (byP[p.key] ?? 0.0);
        wsum[p.key] = wsum[p.key]! + w;
      }
    }
    return {
      for (final p in ps)
        p.key: wsum[p.key] == 0 ? 0.0 : acc[p.key]! / wsum[p.key]!,
    };
  }

  // ── reflection ───────────────────────────────────────────────────────

  Future<LifeDayNote?> note(String date) async {
    final db = await _db;
    final r = await db.query('life_day_notes',
        where: 'date = ?', whereArgs: [date], limit: 1);
    return r.isEmpty ? null : LifeDayNote.fromRow(r.first);
  }

  Future<void> saveNote(String date,
      {String? note, String? tomorrowGoal, int? mood}) async {
    final db = await _db;
    final prev = await this.note(date);
    await db.insert(
      'life_day_notes',
      {
        'date': date,
        'note': note ?? prev?.note ?? '',
        'tomorrow_goal': tomorrowGoal ?? prev?.tomorrowGoal ?? '',
        'mood': mood ?? prev?.mood,
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  // ── weekly review ────────────────────────────────────────────────────

  /// «ملخص الأسبوع» (L5) — the last 7 days (ending today) composed into one
  /// struct so the review screen does no arithmetic. Pillar standings are
  /// always "last 7 days vs the 7 before", relative to today.
  Future<LifeWeekSummary> weeklyReview() async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final threshold =
        double.tryParse(await meta('streak_threshold') ?? '') ?? 0.6;

    // one query covers both the shown week and the prior week (for the delta)
    final pcts = await dayPercents(
        ymd(today.subtract(const Duration(days: 13))), ymd(today));

    final days = <({DateTime date, double pct})>[];
    var hit = 0;
    for (var i = 6; i >= 0; i--) {
      final d = today.subtract(Duration(days: i));
      final p = pcts[ymd(d)] ?? 0.0;
      days.add((date: d, pct: p));
      if (p >= threshold) hit++;
    }
    final thisAvg = days.fold<double>(0, (s, e) => s + e.pct) / 7;
    var prevSum = 0.0;
    for (var i = 13; i >= 7; i--) {
      prevSum += pcts[ymd(today.subtract(Duration(days: i)))] ?? 0.0;
    }

    final ps = await pillars();
    final trend = await pillarMomentumTrend();
    final pillarWeeks = [
      for (final p in ps)
        LifePillarWeek(
          key: p.key,
          label: p.label,
          emoji: p.emoji,
          now: trend[p.key]?.now ?? 0.0,
          prev: trend[p.key]?.prev ?? 0.0,
          slipping: trend[p.key]?.slipping ?? false,
        ),
    ]..sort((a, b) => b.now.compareTo(a.now));

    final db = await _db;
    final noteRows = await db.query('life_day_notes',
        where: 'date BETWEEN ? AND ?',
        whereArgs: [ymd(today.subtract(const Duration(days: 6))), ymd(today)],
        orderBy: 'date DESC');
    final notes = noteRows
        .map(LifeDayNote.fromRow)
        .where((n) => n.note.isNotEmpty || n.tomorrowGoal.isNotEmpty)
        .toList();

    return LifeWeekSummary(
      fromDate: ymd(today.subtract(const Duration(days: 6))),
      toDate: ymd(today),
      days: days,
      avgPercent: thisAvg,
      prevAvgPercent: prevSum / 7,
      daysHitThreshold: hit,
      streak: await streak(),
      pillars: pillarWeeks,
      notes: notes,
    );
  }

  // ── cycle rollover ritual ────────────────────────────────────────────

  Future<int> cycleLen() async =>
      int.tryParse(await meta('cycle_len') ?? '') ?? 90;

  /// The oldest *completed* cycle that still hasn't had its rollover
  /// ritual, or null. Cycle N completes the moment `dayIndex` hits N·len;
  /// cycles are acknowledged in order via [markCycleReviewed]. A cycle is
  /// a milestone, never an end — the ritual is reflect + evolve + carry on.
  Future<int?> pendingCycleReview() async {
    final len = await cycleLen();
    if (len <= 0) return null;
    final completed = (await dayIndex()) ~/ len;
    if (completed < 1) return null;
    final lastReviewed =
        int.tryParse(await meta('last_cycle_reviewed') ?? '') ?? 0;
    return completed > lastReviewed ? lastReviewed + 1 : null;
  }

  Future<void> markCycleReviewed(int cycle) async {
    final lastReviewed =
        int.tryParse(await meta('last_cycle_reviewed') ?? '') ?? 0;
    if (cycle > lastReviewed) {
      await setMeta('last_cycle_reviewed', '$cycle');
    }
  }

  Future<String?> cycleNote(int cycle) => meta('cycle_note_$cycle');

  Future<void> saveCycleNote(int cycle, String note) =>
      setMeta('cycle_note_$cycle', note);

  /// Roll-up of one completed cycle [n] (1-based) — its date range, average
  /// day %, total blocks ticked, and per-pillar done counts.
  Future<LifeCycleSummary> cycleSummary(int n) async {
    final len = await cycleLen();
    final start = await startDate();
    final cStart = DateTime(start.year, start.month, start.day)
        .add(Duration(days: (n - 1) * len));
    final cEnd = cStart.add(Duration(days: len - 1));
    final fromYmd = ymd(cStart);
    final toYmd = ymd(cEnd);

    final pcts = await dayPercents(fromYmd, toYmd);
    var sum = 0.0;
    for (var i = 0; i < len; i++) {
      sum += pcts[ymd(cStart.add(Duration(days: i)))] ?? 0.0;
    }

    final db = await _db;
    final blocksDone = Sqflite.firstIntValue(await db.rawQuery(
          'SELECT COUNT(*) FROM life_day_slots '
          'WHERE done = 1 AND date BETWEEN ? AND ?',
          [fromYmd, toYmd],
        )) ??
        0;
    final byPillarRows = await db.rawQuery(
      'SELECT s.pillar_key AS k, COUNT(*) AS c '
      'FROM life_day_slots d JOIN life_slots s ON s.slot_no = d.slot_no '
      'WHERE d.done = 1 AND d.date BETWEEN ? AND ? AND s.pillar_key IS NOT NULL '
      'GROUP BY s.pillar_key ORDER BY c DESC',
      [fromYmd, toYmd],
    );

    return LifeCycleSummary(
      cycle: n,
      fromDate: fromYmd,
      toDate: toYmd,
      lengthDays: len,
      avgPercent: len == 0 ? 0 : sum / len,
      blocksDone: blocksDone,
      byPillarDone: {
        for (final r in byPillarRows)
          r['k'] as String: (r['c'] as num).toInt(),
      },
    );
  }
}
