import 'package:flutter/material.dart';

import '../l10n/basic_translations.dart';
import '../repositories/reading_days_repository.dart';
import '../services/language_preference_service.dart';
import '../theme/app_theme.dart';

/// «أيام القراءة» (READER_WORK_MAP R7c): every day the student read the
/// muṣḥaf, coloured by how many pages — the same gold week-columns as
/// «التقدّم» in the life engine — with the current and longest streaks.
/// Nothing here scolds: a broken streak reads as a fresh start.
class ReadingDaysScreen extends StatefulWidget {
  const ReadingDaysScreen({super.key, this.today});

  /// For tests; the real screen uses now.
  final DateTime? today;

  @override
  State<ReadingDaysScreen> createState() => _ReadingDaysScreenState();
}

class _ReadingDaysScreenState extends State<ReadingDaysScreen> {
  ReadingDaysSummary? _s;

  /// A juz' a day fills the cell; fewer pages, a lighter gold.
  static const _fullPages = 20;

  DateTime get _today {
    final t = widget.today ?? DateTime.now();
    return DateTime(t.year, t.month, t.day);
  }

  @override
  void initState() {
    super.initState();
    ReadingDaysRepository().summary(today: widget.today).then((s) {
      if (mounted) setState(() => _s = s);
    }).catchError((_) {
      if (mounted) {
        setState(() => _s = const ReadingDaysSummary(pagesByDay: {}, currentStreak: 0, longestStreak: 0));
      }
    });
  }

  String _t(String k) => basicText(k, LanguagePreferenceService.currentLanguage);

  @override
  Widget build(BuildContext context) {
    final s = _s;
    return Scaffold(
      appBar: AppBar(title: Text(_t('rd_title'))),
      body: s == null
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Row(
                  children: [
                    _tile('${s.daysRead}', _t('rd_days_read')),
                    _tile('${s.totalPages}', _t('rd_pages')),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    _tile('${s.currentStreak}', _t('rd_current')),
                    _tile('${s.longestStreak}', _t('rd_longest')),
                  ],
                ),
                const SizedBox(height: 14),
                if (s.daysRead == 0)
                  _note(_t('rd_empty'))
                else if (s.currentStreak == 0)
                  _note(_t('rd_fresh')),
                const SizedBox(height: 6),
                _heatmap(s),
                const SizedBox(height: 10),
                Text(
                  _t('rd_how'),
                  style: const TextStyle(fontSize: 12, height: 1.7, color: AppColors.textMuted),
                ),
              ],
            ),
    );
  }

  Widget _tile(String value, String label) => Expanded(
    child: Container(
      margin: const EdgeInsetsDirectional.only(end: 8),
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(color: AppColors.divider),
      ),
      child: Column(
        children: [
          Text(value, style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w800, color: Color(0xFF2F5C46))),
          const SizedBox(height: 2),
          Text(label, textAlign: TextAlign.center, style: const TextStyle(fontSize: 12.5, color: AppColors.textMuted)),
        ],
      ),
    ),
  );

  Widget _note(String text) => Container(
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: const Color(0xFFD9A441).withValues(alpha: 0.10),
      borderRadius: BorderRadius.circular(AppRadius.md),
    ),
    child: Text(text, style: const TextStyle(fontSize: 13.5, height: 1.7, color: AppColors.textDark)),
  );

  /// Week columns (7 days each) ending today, newest at the start; from the
  /// first day read, at least half a year back.
  Widget _heatmap(ReadingDaysSummary s) {
    final today = _today;
    var start = today.subtract(const Duration(days: 7 * 26 - 1));
    for (final k in s.pagesByDay.keys) {
      final p = k.split('-').map(int.parse).toList();
      final d = DateTime(p[0], p[1], p[2]);
      if (d.isBefore(start)) start = d;
    }
    final total = today.difference(start).inDays + 1;
    final pad = (7 - total % 7) % 7; // whole weeks, today in the last one
    start = start.subtract(Duration(days: pad));
    final days = [for (var i = 0; i < total + pad; i++) DateTime(start.year, start.month, start.day + i)];
    final weeks = [for (var i = 0; i < days.length; i += 7) days.sublist(i, i + 7)];
    final todayKey = ReadingDaysRepository.ymd(today);

    Color cell(int pages) {
      if (pages <= 0) return const Color(0xFFEDE7DC);
      return Color.lerp(const Color(0xFFF0DDB0), const Color(0xFFD9A441), (pages / _fullPages).clamp(0.15, 1.0))!;
    }

    return SizedBox(
      height: 7 * 18 + 8,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        reverse: true,
        itemCount: weeks.length,
        separatorBuilder: (_, _) => const SizedBox(width: 4),
        itemBuilder: (_, wi) {
          final week = weeks[weeks.length - 1 - wi];
          return Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              for (final d in week)
                Builder(builder: (context) {
                  final key = ReadingDaysRepository.ymd(d);
                  final n = s.pagesByDay[key] ?? 0;
                  final future = d.isAfter(today);
                  return GestureDetector(
                    onTap: future
                        ? null
                        : () => ScaffoldMessenger.of(context)
                          ..hideCurrentSnackBar()
                          ..showSnackBar(SnackBar(
                            content: Text(_t('rd_cell').replaceAll('{d}', key).replaceAll('{n}', '$n')),
                          )),
                    child: Container(
                      width: 15,
                      height: 15,
                      margin: const EdgeInsets.symmetric(vertical: 1.5),
                      decoration: BoxDecoration(
                        color: future ? Colors.transparent : cell(n),
                        borderRadius: BorderRadius.circular(3),
                        border: key == todayKey ? Border.all(color: const Color(0xFF2F5C46), width: 1.4) : null,
                      ),
                    ),
                  );
                }),
            ],
          );
        },
      ),
    );
  }
}
