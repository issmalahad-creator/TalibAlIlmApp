import 'package:flutter/material.dart';

import '../data/quran_surahs.dart';
import '../l10n/basic_translations.dart';
import '../repositories/hifz_repository.dart';
import '../repositories/memorization_repository.dart';
import '../services/language_preference_service.dart';
import '../services/notification_service.dart';
import '../theme/app_theme.dart';
import '../utils/hijri_date.dart';
import '../utils/month.dart';
import '../widgets/hifz/juz_shelf_3d.dart';
import '../widgets/loading_view.dart';
import '../utils/calendar_days.dart';
import 'hifz_schedule_screen.dart';

/// This screen's strings — `basicText` in the current app language.
String _t(String key) => basicText(key, LanguagePreferenceService.currentLanguage);


/// "حفظ القرآن" — deliberately simple, for a self-studying memorizer, not a
/// Hifz-academy management system: mark which Surahs you've memorized, see
/// your percentage toward 100%, and check in daily to build a streak and
/// keep the reminder from firing. No plans, no spaced-repetition scheduler,
/// no teacher dashboard, no audio — Ismail explicitly asked to keep this
/// simple ("بدون تعقيد").
class HifzScreen extends StatefulWidget {
  const HifzScreen({super.key});

  @override
  State<HifzScreen> createState() => _HifzScreenState();
}

class _HifzScreenState extends State<HifzScreen> {
  final _repo = HifzRepository();
  final _notificationService = NotificationService();
  final _searchController = TextEditingController();

  Set<int> _memorized = {};

  /// Pages of hand-ticked surahs that aren't in review yet (HFZ-P1).
  List<int> _pendingOldPages = [];
  List<String> _checkInDates = [];
  bool _loading = true;
  String _search = '';

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    final memorized = await _repo.memorizedSurahNumbers();
    final pending = await _repo.tickedPagesNotInReview();
    final dates = await _repo.allCheckInDates();
    if (!mounted) return;
    setState(() {
      _memorized = memorized;
      _pendingOldPages = pending;
      _checkInDates = dates;
      _loading = false;
    });
  }

  int get _streak {
    if (_checkInDates.isEmpty) return 0;
    // Hijri date strings ("1447-01-15") sort lexicographically the same as
    // chronologically since every part is zero-padded — safe to compare as
    // plain strings without parsing.
    var streak = 0;
    var expected = todayDate();
    final set = _checkInDates.toSet();
    // If today isn't checked in yet, the streak still counts up through
    // yesterday (so it doesn't reset to 0 the moment a new day starts).
    if (!set.contains(expected)) {
      expected = _dayBefore(expected);
    }
    while (set.contains(expected)) {
      streak++;
      expected = _dayBefore(expected);
    }
    return streak;
  }

  String _dayBefore(String hijriDate) {
    final dt = addCalendarDays(gregorianFromHijriDateTime(hijriDate, null), -1);
    return hijriDateStringForDate(dt);
  }

  double get _percent => quranSurahs.isEmpty ? 0 : _memorized.length / quranSurahs.length;

  String get _motivation {
    final p = _percent;
    if (p == 0) return _t('hz_enc_0');
    if (p < 0.25) return _t('hz_enc_1');
    if (p < 0.5) return _t('hz_enc_2');
    if (p < 0.75) return _t('hz_enc_3');
    if (p < 1.0) return _t('hz_enc_4');
    return _t('hz_enc_5');
  }

  Future<void> _checkIn() async {
    final today = todayDate();
    await _repo.checkIn(today);
    await _notificationService.scheduleHifzReminder();
    await _load();
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(_t('hz_checked_snack'))));
  }

  /// One record (HFZ-P1): ticking a surah offers to put its pages into
  /// review, so the tick reaches مراجعة الحفظ, رحلتي, the quiz and the
  /// certificates. Unticking a surah whose pages are in review asks before
  /// it takes them out (that clears their review history).
  Future<void> _toggleSurah(QuranSurah surah) async {
    final nowMemorized = !_memorized.contains(surah.number);
    if (nowMemorized) {
      setState(() => _memorized = {..._memorized, surah.number});
      await _repo.setMemorized(surah.number, true, todayDate());
      final pages = await _repo.pagesToAddForSurah(surah.number, _memorized);
      if (pages.isNotEmpty && mounted) {
        final oldHifz = await _askAddPages(pages.length);
        if (oldHifz != null) await _addPages(pages, oldHifz: oldHifz);
      }
      await _load();
      return;
    }
    final covered = await _repo.surahsCoveredByPages();
    if (covered.contains(surah.number)) {
      if (!mounted) return;
      final remove = await showDialog<bool>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          title: Text(_t('hz1_remove_title')),
          content: Text(_t('hz1_remove_body')),
          actions: [
            TextButton(onPressed: () => Navigator.pop(dialogContext, false), child: Text(_t('cancel_action'))),
            TextButton(onPressed: () => Navigator.pop(dialogContext, true), child: Text(_t('hz1_remove'))),
          ],
        ),
      );
      if (remove != true) return;
      final memo = MemorizationRepository();
      final inEngine = await _repo.pagesInEngine();
      for (final page in await _repo.pagesOfSurah(surah.number)) {
        if (inEngine.contains(page)) await memo.resetProgress(page);
      }
    }
    await _repo.setMemorized(surah.number, false, todayDate());
    await _load();
  }

  /// New hifz (true = old hifz), or null for «ليس الآن».
  Future<bool?> _askAddPages(int count) => showDialog<bool>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          title: Text(_t('hz1_add_title')),
          content: Text(_t('hz1_add_body').replaceAll('{n}', '$count')),
          actions: [
            TextButton(onPressed: () => Navigator.pop(dialogContext), child: Text(_t('hz1_not_now'))),
            TextButton(onPressed: () => Navigator.pop(dialogContext, true), child: Text(_t('hz1_old'))),
            FilledButton(onPressed: () => Navigator.pop(dialogContext, false), child: Text(_t('hz1_new'))),
          ],
        ),
      );

  Future<void> _addPages(List<int> pages, {required bool oldHifz}) async {
    final added = await _repo.addPagesToReview(pages, oldHifz: oldHifz);
    if (!mounted || added == 0) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(_t('hz1_added').replaceAll('{n}', '$added'))));
  }

  Future<void> _addPendingOld() async {
    await _addPages(_pendingOldPages, oldHifz: true);
    await _load();
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return Scaffold(appBar: AppBar(title: Text(_t('hz_title'))), body: AppLoadingView(icon: Icons.hourglass_empty_rounded, message: basicText('loading_quran', LanguagePreferenceService.currentLanguage)));
    }
    final checkedInToday = _checkInDates.contains(todayDate());
    final percentValue = (_percent * 100).round();
    final visibleSurahs =
        _search.trim().isEmpty ? quranSurahs : quranSurahs.where((s) => s.name.contains(_search.trim())).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(_t('hz_title')),
        actions: [
          IconButton(
            tooltip: _t('hs_title'),
            icon: const Icon(Icons.calendar_month_outlined),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const HifzScheduleScreen())),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(color: AppColors.primaryLight, borderRadius: BorderRadius.circular(22)),
            child: Column(children: [
            Row(
              children: [
                SizedBox(
                  width: 84,
                  height: 84,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      SizedBox(
                        width: 84,
                        height: 84,
                        child: CircularProgressIndicator(
                          value: _percent,
                          strokeWidth: 8,
                          backgroundColor: AppColors.primary.withValues(alpha: 0.15),
                          valueColor: const AlwaysStoppedAnimation(AppColors.primary),
                        ),
                      ),
                      Text('$percentValue%',
                          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: AppColors.primaryDark)),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(_t('hz_surah_progress').replaceAll('{n}', '${_memorized.length}').replaceAll('{total}', '${quranSurahs.length}'),
                          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: AppColors.textDark)),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          const Icon(Icons.local_fire_department_rounded, size: 16, color: Colors.deepOrange),
                          const SizedBox(width: 4),
                          Text(_t('hz_streak').replaceAll('{n}', '$_streak'), style: const TextStyle(fontSize: 12.5, color: AppColors.textMuted)),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(_motivation, style: const TextStyle(fontSize: 12, color: AppColors.textMuted)),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            // the muṣḥaf's 30 ajzāʼ, each filling as it is memorized
            JuzShelf3D(
              fractions: juzMemorizedFractions(_memorized),
              labelFor: (juz, f) =>
                  _t('hz_juz_share').replaceAll('{n}', '$juz').replaceAll('{p}', '${(f * 100).round()}'),
            ),
            ]),
          ),
          if (_pendingOldPages.isNotEmpty) ...[
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.divider),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(_t('hz1_pending').replaceAll('{n}', '${_pendingOldPages.length}'),
                      style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.textDark)),
                  const SizedBox(height: 8),
                  Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: OutlinedButton.icon(
                      onPressed: _addPendingOld,
                      icon: const Icon(Icons.playlist_add_rounded, size: 18),
                      label: Text(_t('hz1_add_old')),
                    ),
                  ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: checkedInToday ? null : _checkIn,
              icon: Icon(checkedInToday ? Icons.check_circle_rounded : Icons.check_rounded),
              label: Text(checkedInToday ? _t('hz_checked_today') : _t('hz_check_in')),
            ),
          ),
          const SizedBox(height: 24),
          Text(_t('hz_surahs_header'), style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          TextField(
            controller: _searchController,
            onChanged: (v) => setState(() => _search = v),
            decoration: InputDecoration(
              isDense: true,
              hintText: _t('hz_search_surah'),
              prefixIcon: const Icon(Icons.search_rounded, size: 20),
            ),
          ),
          const SizedBox(height: 8),
          ...visibleSurahs.map((s) {
            final done = _memorized.contains(s.number);
            return Card(
              margin: const EdgeInsets.only(bottom: 6),
              child: CheckboxListTile(
                value: done,
                onChanged: (_) => _toggleSurah(s),
                controlAffinity: ListTileControlAffinity.leading,
                title: Text('${s.number}. ${s.name}', style: const TextStyle(fontWeight: FontWeight.w600)),
                subtitle: Text(_t('hz_ayat_count').replaceAll('{n}', '${s.ayahCount}'), style: const TextStyle(fontSize: 11)),
              ),
            );
          }),
        ],
      ),
    );
  }
}
