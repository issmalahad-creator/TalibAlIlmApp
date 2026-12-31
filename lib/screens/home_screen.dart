import 'package:flutter/material.dart';
import 'desktop/desktop_library_screen.dart';
import 'package:flutter/rendering.dart' show ScrollCacheExtent;

import '../data/quran_surahs.dart';
import '../models/activity_entry.dart';
import '../models/book_content.dart';
import '../models/daily_task.dart';
import '../models/goal.dart';
import '../models/mosque.dart';
import '../repositories/activity_repository.dart';
import '../repositories/daily_task_repository.dart';
import '../repositories/goal_repository.dart';
import '../repositories/hifz_repository.dart';
import '../repositories/memorization_repository.dart';
import '../repositories/mosque_repository.dart';
import '../l10n/basic_translations.dart';
import '../repositories/profile_repository.dart';
import '../services/book_content_service.dart';
import '../services/boot/boot_scheduler.dart';
import '../services/language_preference_service.dart';
import '../services/notification_service.dart';
import '../theme/app_theme.dart';
import '../theme/depth.dart';
import '../utils/month.dart';
import '../widgets/animated_banner.dart';
import '../widgets/category_pill.dart';
import '../widgets/companion_card.dart';
import '../widgets/daily_companion_card.dart';
import 'companion_chat_screen.dart';
import '../widgets/daily_journey_card.dart';
import '../widgets/feedback/talib_skeleton.dart';
import '../widgets/knowledge_review_entry_card.dart';
import '../widgets/nav_tile.dart';
import '../widgets/time_accountability_dashboard.dart';
import '../widgets/worship_coach_card.dart';
import 'akhlaq/akhlaq_home_screen.dart';
import 'life_plan_screen.dart';
import 'main_shell.dart' show openSideMenu;
import 'medications_screen.dart';
import 'worship_coach_screen.dart';
import 'add_task_screen.dart';
import 'daily_tasks_screen.dart';
import 'hifz_screen.dart';
import 'onboarding_screen.dart';
import 'adhkar_screen.dart';
import 'daily_session_screen.dart';
import 'prayer_times_screen.dart';
import 'mosque/mosque_profile_screen.dart';
import 'mosque/mosques_screen.dart';
import 'tasbih_screen.dart';
import 'profile_screen.dart';
import 'qibla_screen.dart';
import 'salah_tracker_screen.dart';
import 'audio_library_screen.dart';
import 'mushaf_semantic_reader_screen.dart';
import 'review_screen.dart';
import 'search_screen.dart';
import 'time_awareness_screen.dart';
import 'curriculum_map_screen.dart';
import '../widgets/daily_benefit_card.dart';
import '../widgets/enable_reminders_card.dart';
import '../widgets/feedback/talib_navigation.dart';
import '../widgets/feedback/talib_pressable.dart';

/// Bumped by [MainShell] when the user comes back to the Home tab.
final homeRefreshTick = ValueNotifier<int>(0);

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // bumped after returning from «مساجدنا» so `_MyMosqueCard` (which loads
  // its own "مسجدي" state once in initState) remounts fresh instead of
  // silently staying stale after the user sets/changes their mosque there.
  int _mosqueRefreshTick = 0;

  final _activityRepo = ActivityRepository();
  final _goalRepo = GoalRepository();
  final _profileRepo = ProfileRepository();
  final _taskRepo = DailyTaskRepository();
  final _notificationService = NotificationService();
  final _bookContentService = BookContentService();
  final _hifzRepo = HifzRepository();
  final _memorizationRepo = MemorizationRepository();
  List<ActivityEntry> _recentActivities = [];
  List<Goal> _goals = [];
  List<DailyTask> _todayTasks = [];
  String _fullName = '';
  bool _loading = true;
  int _hifzMemorizedCount = 0;
  int _reviewDueCount = 0;
  BannerInfo? _banner;

  @override
  void initState() {
    super.initState();
    homeRefreshTick.addListener(_onReturn);
    _load();
  }

  @override
  void dispose() {
    homeRefreshTick.removeListener(_onReturn);
    super.dispose();
  }

  /// Back on Home from another tab: goals / activities may have changed
  /// there (Home stays mounted in MainShell's IndexedStack, so it showed
  /// the old ring and lists until a manual pull-to-refresh).
  void _onReturn() => _load(full: false);

  /// True when the last load could not read one or more parts of Home
  /// (FIX_PLAN STR-P2). Home still shows what it could read, with a small
  /// retry row, instead of staying on the skeleton.
  bool _loadFailed = false;

  Future<void> _load({bool full = true}) async {
    final failures = <String>[];
    try {
      // Each part is read on its own: one failing table (a DB or migration
      // error) must not hide the rest of Home or hold the splash.
      final entries = await homeLoadPart('activities', () => _activityRepo.forMonth(currentMonth()), _recentActivities, failures);
      final goals = await homeLoadPart('goals', () => _goalRepo.forMonth(currentMonth()), _goals, failures);
      final fullName = await homeLoadPart('profile', () async => (await _profileRepo.get()).fullName, _fullName, failures);
      final todayTasks = await homeLoadPart('tasks', () => _taskRepo.forDate(todayDate()), _todayTasks, failures);
      final hifzCount = await homeLoadPart('hifz', () async => (await _hifzRepo.memorizedSurahNumbers()).length, _hifzMemorizedCount, failures);
      final reviewCount = await homeLoadPart('review', () async => (await _memorizationRepo.dueToday()).length, _reviewDueCount, failures);
      if (!mounted) return;
      setState(() {
        _recentActivities = entries.take(5).toList();
        _goals = goals;
        _todayTasks = todayTasks;
        _fullName = fullName;
        _hifzMemorizedCount = hifzCount;
        _reviewDueCount = reviewCount;
        _loadFailed = failures.isNotEmpty;
      });
    } finally {
      // Always leave the skeleton, even if something above threw.
      if (mounted && _loading) setState(() => _loading = false);
      // Home is on screen (possibly with a retry row) — let deferred
      // startup work begin and release the splash. Safe to call twice.
      if (full) BootScheduler.instance.markHomeReady();
    }
    if (!full || !mounted) return;
    // Best-effort, non-blocking: the banner is a nice-to-have and must never
    // delay/hide the rest of the home screen if the network is unavailable.
    _bookContentService.fetch().then((feed) {
      if (!mounted) return;
      final b = feed.banner;
      final hasBanner = b != null && b.url.isNotEmpty;
      setState(() => _banner = hasBanner ? b : null);
    }).catchError((Object e) {
      debugPrint('home banner fetch failed: $e');
    });
  }

  Future<void> _quickToggleTask(DailyTask task) async {
    if (task.checklist.isNotEmpty && !task.completed) {
      // Has a review checklist — open the full tasks screen instead of
      // silently completing without letting the student see it.
      // Reload whatever the Tasks screen returns: it never pops `true`, so
      // ticks, adds and deletes there used to stay invisible here (STR-P4).
      await Navigator.push<bool>(context, MaterialPageRoute(builder: (_) => const DailyTasksScreen()));
      _load(full: false);
      return;
    }
    await _taskRepo.setCompleted(task.id!, !task.completed);
    if (!task.completed) await _notificationService.cancelTaskReminder(task.id!);
    _load();
  }

  double get _overallProgress {
    if (_goals.isNotEmpty) {
      final sum = _goals.fold<double>(0, (s, g) => s + g.progress);
      return sum / _goals.length;
    }
    // No goals set: fall back to a soft activity-count target so the ring
    // still means something.
    return (_recentActivities.length / 10).clamp(0, 1).toDouble();
  }

  @override
  Widget build(BuildContext context) {
    final percent = (_overallProgress * 100).round();
    // 2026-08-17 (Ismail: "أرى في الصفحة الرئيسية كلمات عربية بعد تغير
    // اللغة") — this `ValueListenableBuilder` used to wrap only the nav-grid
    // section; now wraps the ENTIRE page body so every widget below reads
    // the live `lang`, not just the ones that happened to be inside the old
    // narrower wrapper.
    return Scaffold(
      body: ValueListenableBuilder<String>(
        valueListenable: LanguagePreferenceService.languageNotifier,
        builder: (context, lang, _) => _loading
          ? TalibSkeleton(semanticLabel: basicText('home_loading_message', lang), child: const SkeletonHome())
          : RefreshIndicator(
              onRefresh: _load,
              // Built once, kept alive: a lazy ListView disposed each card as
              // it scrolled away and re-created it on the way back — every
              // card loads its data in initState and starts at height 0, so
              // the page jumped up and down while scrolling (Ismail's phone,
              // 2026-10-13). ~17 sections; building them all is cheap.
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 20, 16, 16),
                physics: const AlwaysScrollableScrollPhysics(),
                scrollCacheExtent: const ScrollCacheExtent.pixels(100000),
                children: [
                  if (_loadFailed)
                    HomeLoadErrorRow(lang: lang, onRetry: _load),
                  _GreetingHeader(
                    name: _fullName.isEmpty ? basicText('default_user_name', lang) : _fullName,
                    greetingPrefix: basicText('home_greeting_prefix', lang),
                    subtitle: basicText('home_greeting_subtitle', lang),
                    helpTooltip: basicText('app_help_tooltip', lang),
                    onAvatarTap: () async {
                      await Navigator.push(
                          context, MaterialPageRoute(builder: (_) => const ProfileScreen()));
                      _load();
                    },
                    onHelpTap: () => Navigator.push(
                        context, MaterialPageRoute(builder: (_) => const OnboardingScreen(reviewMode: true))),
                  ),
                  const SizedBox(height: 14),
                  const SearchEntryBar(),
                  const SizedBox(height: 16),
                  TalibPressable(
                    onTap: null,
                    child: _QuranHeroCard(
                      memorizedCount: _hifzMemorizedCount,
                      lang: lang,
                      onTap: () async {
                        // Deduplicated: fast repeated taps open one mushaf (IF-1).
                        await talibPush(context, 'open_quran', (_) => const MushafSemanticReaderScreen());
                        _load();
                      },
                    ),
                  ),
                  const SizedBox(height: 12),
                  // A fresh sourced hadith / dhikr / ayah / faida every launch.
                  const DailyBenefitCard(),
                  const SizedBox(height: 12),
                  const EnableRemindersCard(),
                  const CompanionCard(),
                  DailyCompanionCard(
                    onOpenPrayerTimes: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const PrayerTimesScreen())),
                    onOpenQibla: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const QiblaScreen())),
                  ),
                  const SizedBox(height: 12),
                  const DailyJourneyCard(),
                  const SizedBox(height: 12),
                  const KnowledgeReviewEntryCard(),
                  const SizedBox(height: 12),
                  WorshipCoachCard(
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const WorshipCoachScreen())),
                  ),
                  const SizedBox(height: 12),
                  _LifeEngineCard(lang: lang),
                  const SizedBox(height: 12),
                  _AkhlaqCard(lang: lang),
                  const SizedBox(height: 12),
                  _CompanionChatCard(lang: lang),
                  const SizedBox(height: 12),
                  _MyMosqueCard(
                      key: ValueKey('my_mosque_$_mosqueRefreshTick'),
                      lang: lang), // self-hides until a mosque is chosen
                  Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        FilledButton.icon(
                          onPressed: () async {
                            await Navigator.push(context, MaterialPageRoute(builder: (_) => const DailySessionScreen()));
                            _load();
                          },
                          icon: const Icon(Icons.wb_sunny_outlined, size: 18),
                          label: Text(basicText('daily_session', lang)),
                          style: FilledButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 14)),
                        ),
                        const SizedBox(height: 6),
                        NavGrid(items: [
                          NavTileData(
                            icon: Icons.access_time_outlined,
                            label: basicText('prayer_times', lang),
                            color: NavColors.blue,
                            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const PrayerTimesScreen())),
                          ),
                          NavTileData(
                            icon: Icons.explore_outlined,
                            label: basicText('qibla', lang),
                            color: NavColors.purple,
                            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const QiblaScreen())),
                          ),
                          NavTileData(
                            icon: Icons.nights_stay_outlined,
                            label: basicText('adhkar', lang),
                            color: NavColors.indigo,
                            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AdhkarScreen())),
                          ),
                          NavTileData(
                            icon: Icons.medication_outlined,
                            label: basicText('med_title', lang),
                            color: NavColors.coral,
                            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const MedicationsScreen())),
                          ),
                    NavTileData(
                      icon: Icons.mosque_outlined,
                      label: basicText('salah_companion', lang),
                      color: NavColors.teal,
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SalahTrackerScreen())),
                    ),
                    NavTileData(
                      icon: Icons.podcasts_outlined,
                      label: basicText('audio_library', lang),
                      color: NavColors.orange,
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AudioLibraryScreen())),
                    ),
                    NavTileData(
                      icon: Icons.map_rounded,
                      label: basicText('curriculum_map', lang),
                      color: NavColors.gold,
                      onTap: () async {
                        await Navigator.push(context, MaterialPageRoute(builder: (_) => const CurriculumMapScreen()));
                        _load();
                      },
                    ),
                    NavTileData(
                      icon: Icons.touch_app_outlined,
                      label: basicText('tasbih', lang),
                      color: NavColors.cyan,
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const TasbihScreen())),
                    ),
                    NavTileData(
                      icon: Icons.local_library_outlined,
                      label: basicText('turath_library_title', lang),
                      color: NavColors.brown,
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => turathLibraryEntry())),
                    ),
                    NavTileData(
                      icon: Icons.mosque_outlined,
                      label: basicText('mosques_title', lang),
                      color: NavColors.green,
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const MosquesScreen()))
                          .then((_) {
                        if (mounted) setState(() => _mosqueRefreshTick++);
                      }),
                    ),
                        ]),
                      ],
                    ),
                  if (_banner != null) ...[
                    const SizedBox(height: 16),
                    AnimatedBanner(imageUrl: _banner!.url, caption: _banner!.caption),
                  ],
                  const SizedBox(height: 16),
                  TimeAccountabilityDashboard(
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const TimeAwarenessScreen())),
                  ),
                  _EndOfDayCompanionCard(
                    lang: lang,
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const TimeAwarenessScreen())),
                  ),
                  const SizedBox(height: 20),
                  _ProgressCard(percent: percent, month: monthLabel(currentMonth()), goals: _goals, lang: lang),
                  const SizedBox(height: 24),
                  Row(
                    children: [
                      Text(basicText('today_tasks_label', lang), style: Theme.of(context).textTheme.titleMedium),
                      const Spacer(),
                      TextButton(
                        onPressed: () async {
                          await Navigator.push<bool>(
                              context, MaterialPageRoute(builder: (_) => const DailyTasksScreen()));
                          _load(full: false);
                        },
                        child: Text(basicText('view_all', lang)),
                      ),
                    ],
                  ),
                  if (_todayTasks.isEmpty)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 4),
                      child: TextButton.icon(
                        onPressed: () async {
                          final added = await Navigator.push<bool>(
                              context, MaterialPageRoute(builder: (_) => const AddTaskScreen()));
                          if (added == true) _load();
                        },
                        icon: const Icon(Icons.add, size: 18),
                        label: Text(basicText('add_task_today', lang)),
                      ),
                    )
                  else
                    ..._todayTasks.map((t) => Card(
                          margin: const EdgeInsets.only(bottom: 8),
                          child: ListTile(
                            dense: true,
                            leading: Checkbox(value: t.completed, onChanged: (_) => _quickToggleTask(t)),
                            title: Text(t.title,
                                style: TextStyle(
                                    decoration: t.completed ? TextDecoration.lineThrough : null,
                                    color: t.completed ? AppColors.textMuted : AppColors.textDark,
                                    fontWeight: FontWeight.w600)),
                            subtitle: t.time != null ? Text(t.time!, style: const TextStyle(fontSize: 11)) : null,
                          ),
                        )),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Text(basicText('recent_activities_label', lang), style: Theme.of(context).textTheme.titleMedium),
                      const Spacer(),
                    ],
                  ),
                  const SizedBox(height: 10),
                  if (_recentActivities.isEmpty)
                    _EmptyHint(text: basicText('no_activities_this_month', lang))
                  else
                    ..._recentActivities.map((e) => _ActivityRow(entry: e)),
                  const SizedBox(height: 16),
                  _HifzCard(
                    memorizedCount: _hifzMemorizedCount,
                    lang: lang,
                    onTap: () async {
                      await Navigator.push(context, MaterialPageRoute(builder: (_) => const HifzScreen()));
                      _load();
                    },
                  ),
                  const SizedBox(height: 10),
                  _ReviewCard(
                    dueCount: _reviewDueCount,
                    lang: lang,
                    onTap: () async {
                      await Navigator.push(context, MaterialPageRoute(builder: (_) => const ReviewScreen()));
                      _load();
                    },
                  ),
                ],
              ),
            ),
      ),
    );
  }
}

/// "نهاية اليوم" companion placement — Ismail's 2026-08-17 spec example
/// ("انتهت رحلة اليوم 🌙 ماذا أنجزت اليوم؟"). Time-gated (evening only),
/// not the rule engine (`companion_engine.dart`) — this is about the time
/// of day, not the student's overall state, same "static per-context tip"
/// idiom as `guided_session_screen.dart`'s phase tips.
class _EndOfDayCompanionCard extends StatelessWidget {
  final VoidCallback onTap;
  final String lang;
  const _EndOfDayCompanionCard({required this.onTap, required this.lang});

  @override
  Widget build(BuildContext context) {
    if (DateTime.now().hour < 20) return const SizedBox.shrink();
    return InkWell(
      borderRadius: BorderRadius.circular(AppRadius.lg),
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(top: 12),
        width: double.infinity,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(color: AppColors.primaryLight, borderRadius: BorderRadius.circular(AppRadius.lg)),
        child: Row(
          children: [
            const Text('🌙', style: TextStyle(fontSize: 18)),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(basicText('end_of_day_title', lang), style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 13.5)),
                  const SizedBox(height: 2),
                  Text(basicText('end_of_day_subtitle', lang), style: const TextStyle(fontSize: 11.5, color: AppColors.textMuted)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// "بطاقة القرآن" — Ismail's 2026-08-17 request: the Quran entry point was
/// a plain small `OutlinedButton` at the very bottom of the home screen,
/// which felt wrong for "أكبر إنجازاتنا" (our biggest achievement). Moved
/// to the top of the page ("صدر الصفحة"), and made deliberately the most
/// ornamented element on the home screen ("أكثر شيء مدلّع في التصميم") —
/// gold ring border, a faint oversized watermark glyph, a pulsing glow,
/// and a slow diagonal shimmer sweep. All driven by the same
/// `AnimationController` (no extra tickers), same "BoxShadow
/// blur/spread oscillating" spirit as the Qibla compass's "light up when
/// facing Qibla" glow built earlier this session, just layered further.
class _QuranHeroCard extends StatefulWidget {
  final VoidCallback onTap;
  final int memorizedCount;
  final String lang;
  const _QuranHeroCard({required this.onTap, required this.memorizedCount, required this.lang});

  @override
  State<_QuranHeroCard> createState() => _QuranHeroCardState();
}

class _QuranHeroCardState extends State<_QuranHeroCard> with SingleTickerProviderStateMixin {
  late final AnimationController _glowController;

  @override
  void initState() {
    super.initState();
    _glowController = AnimationController(vsync: this, duration: const Duration(milliseconds: 2600))..repeat();
  }

  @override
  void dispose() {
    _glowController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const gold = Color(0xFFD9A441);
    return AnimatedBuilder(
      animation: _glowController,
      builder: (context, child) {
        // Glow pulses on a half-cycle, shimmer sweeps across on the full cycle.
        final pulse = (1 - (2 * _glowController.value - 1).abs());
        final glow = 0.3 + (pulse * 0.35);
        final shimmerX = -1.2 + _glowController.value * 2.4;
        return InkWell(
          borderRadius: BorderRadius.circular(AppRadius.xl),
          onTap: widget.onTap,
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                begin: Alignment.topRight,
                end: Alignment.bottomLeft,
                colors: [AppColors.primaryDark, AppColors.primary],
              ),
              borderRadius: BorderRadius.circular(AppRadius.xl),
              border: Border.all(color: gold.withValues(alpha: 0.7), width: 2),
              boxShadow: [
                BoxShadow(color: gold.withValues(alpha: glow), blurRadius: 28, spreadRadius: 3),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(AppRadius.xl - 2),
              child: Stack(
                children: [
                  Positioned(
                    right: -20,
                    bottom: -20,
                    child: Icon(Icons.auto_stories_rounded, size: 130, color: Colors.white.withValues(alpha: 0.08)),
                  ),
                  Positioned.fill(
                    child: Align(
                      alignment: Alignment(shimmerX, 0),
                      child: Transform.rotate(
                        angle: 0.5,
                        child: Container(
                          width: 60,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [Colors.white.withValues(alpha: 0), Colors.white.withValues(alpha: 0.14), Colors.white.withValues(alpha: 0)],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  child!,
                ],
              ),
            ),
          ),
        );
      },
      child: Row(
        children: [
          const Icon(Icons.auto_stories_rounded, color: gold, size: 44),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(basicText('quran_hero_title', widget.lang), style: const TextStyle(color: Colors.white, fontSize: 23, fontWeight: FontWeight.w800)),
                const SizedBox(height: 4),
                Text(basicText('quran_hero_subtitle', widget.lang), style: const TextStyle(color: Colors.white70, fontSize: 12.5)),
                if (widget.memorizedCount > 0) ...[
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(color: gold.withValues(alpha: 0.22), borderRadius: BorderRadius.circular(999)),
                    child: Text('🔥 ${widget.memorizedCount} ${basicText('surahs_memorized_so_far', widget.lang)}', style: const TextStyle(color: gold, fontSize: 11, fontWeight: FontWeight.w700)),
                  ),
                ],
              ],
            ),
          ),
          const Icon(Icons.chevron_left_rounded, color: gold, size: 28),
        ],
      ),
    );
  }
}

class _GreetingHeader extends StatelessWidget {
  final String name;
  final String greetingPrefix;
  final String subtitle;
  final String helpTooltip;
  final VoidCallback onAvatarTap;
  final VoidCallback? onHelpTap;
  const _GreetingHeader({
    required this.name,
    required this.greetingPrefix,
    required this.subtitle,
    required this.helpTooltip,
    required this.onAvatarTap,
    this.onHelpTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IconButton(
          onPressed: () => openSideMenu(context),
          icon: const Icon(Icons.menu_rounded, color: AppColors.primaryDark),
          tooltip: MaterialLocalizations.of(context).openAppDrawerTooltip,
        ),
        GestureDetector(
          onTap: onAvatarTap,
          child: CircleAvatar(
            radius: 28,
            backgroundColor: AppColors.primaryLight,
            child: Text(
              name.isNotEmpty ? name.substring(0, 1) : '؟',
              style: const TextStyle(color: AppColors.primary, fontSize: 22, fontWeight: FontWeight.w800),
            ),
          ),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('$greetingPrefix $name',
                  style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w800, color: AppColors.textDark)),
              const SizedBox(height: 2),
              Text(subtitle,
                  style: const TextStyle(fontSize: 13, color: AppColors.textMuted)),
            ],
          ),
        ),
        if (onHelpTap != null)
          IconButton(
            onPressed: onHelpTap,
            icon: const Icon(Icons.help_outline_rounded, color: AppColors.textMuted),
            tooltip: helpTooltip,
          ),
      ],
    );
  }
}

class _ProgressCard extends StatelessWidget {
  final int percent;
  final String month;
  final List<Goal> goals;
  final String lang;
  const _ProgressCard({required this.percent, required this.month, required this.goals, required this.lang});

  @override
  Widget build(BuildContext context) {
    final completed = goals.where((g) => g.isComplete).length;
    final remaining = goals.length - completed;
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.primaryLight,
        borderRadius: BorderRadius.circular(22),
        // "نظام التصميم ثلاثي الأبعاد" (quirky-gliding-shell.md's global
        // design-language plan) — first real-screen application of the
        // new `DepthShadows` tokens, proving the pattern on the الرئيسية
        // (Dashboard) section before extending to more screens.
        boxShadow: DepthShadows.floating(DepthPalette.dashboard.accent),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 96,
            height: 96,
            child: Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 96,
                  height: 96,
                  child: CircularProgressIndicator(
                    value: percent / 100,
                    strokeWidth: 9,
                    backgroundColor: AppColors.primary.withValues(alpha: 0.15),
                    valueColor: const AlwaysStoppedAnimation(AppColors.primary),
                  ),
                ),
                Text('$percent%',
                    style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: AppColors.primaryDark)),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('${basicText('month_progress_label', lang)} $month',
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: AppColors.textDark)),
                const SizedBox(height: 6),
                Text(basicText('stay_on_track_goals', lang),
                    style: const TextStyle(fontSize: 12.5, color: AppColors.textMuted)),
                const SizedBox(height: 10),
                if (goals.isNotEmpty)
                  Row(
                    children: [
                      _MiniStat(value: '$completed', label: basicText('completed_label', lang), icon: Icons.check_circle, color: AppColors.primary),
                      const SizedBox(width: 18),
                      _MiniStat(value: '$remaining', label: basicText('remaining_label', lang), icon: Icons.hourglass_bottom, color: AppColors.textMuted),
                    ],
                  )
                else
                  Text(basicText('add_goals_this_month', lang),
                      style: const TextStyle(fontSize: 12, color: AppColors.textMuted)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MiniStat extends StatelessWidget {
  final String value;
  final String label;
  final IconData icon;
  final Color color;
  const _MiniStat({required this.value, required this.label, required this.icon, required this.color});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 16, color: color),
        const SizedBox(width: 4),
        Text('$value $label', style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700, color: color)),
      ],
    );
  }
}

class _ActivityRow extends StatelessWidget {
  final ActivityEntry entry;
  const _ActivityRow({required this.entry});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(entry.title,
                      maxLines: 1, overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.textDark)),
                  const SizedBox(height: 4),
                  Text(entry.date, style: const TextStyle(fontSize: 12, color: AppColors.textMuted)),
                ],
              ),
            ),
            const SizedBox(width: 8),
            CategoryPill(category: entry.category),
          ],
        ),
      ),
    );
  }
}

class _HifzCard extends StatelessWidget {
  final int memorizedCount;
  final VoidCallback onTap;
  final String lang;
  const _HifzCard({required this.memorizedCount, required this.onTap, required this.lang});

  @override
  Widget build(BuildContext context) {
    final percent = quranSurahs.isEmpty ? 0 : ((memorizedCount / quranSurahs.length) * 100).round();
    return Card(
      color: AppColors.surfaceCard,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.xl), side: const BorderSide(color: AppColors.divider)),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.xl),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: const BoxDecoration(color: AppColors.primaryLight, shape: BoxShape.circle),
                child: const Icon(Icons.menu_book_rounded, color: AppColors.primary),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(basicText('quran_memorization_label', lang), style: const TextStyle(fontWeight: FontWeight.w800, color: AppColors.textDark)),
                    const SizedBox(height: 2),
                    Text('$memorizedCount ${basicText('of_label', lang)} ${quranSurahs.length} ${basicText('surah_unit_label', lang)} ($percent%)',
                        style: const TextStyle(fontSize: 12, color: AppColors.textMuted)),
                  ],
                ),
              ),
              const Icon(Icons.chevron_left_rounded, color: AppColors.textMuted),
            ],
          ),
        ),
      ),
    );
  }
}

class _ReviewCard extends StatelessWidget {
  final int dueCount;
  final VoidCallback onTap;
  final String lang;
  const _ReviewCard({required this.dueCount, required this.onTap, required this.lang});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.surfaceCard,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.xl), side: const BorderSide(color: AppColors.divider)),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.xl),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: const BoxDecoration(color: AppColors.primaryLight, shape: BoxShape.circle),
                child: const Icon(Icons.refresh_rounded, color: AppColors.primary),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(basicText('review_label', lang), style: const TextStyle(fontWeight: FontWeight.w800, color: AppColors.textDark)),
                    const SizedBox(height: 2),
                    Text(
                      dueCount > 0 ? '$dueCount ${basicText('pages_due_today', lang)}' : basicText('no_reviews_due_today', lang),
                      style: const TextStyle(fontSize: 12, color: AppColors.textMuted),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_left_rounded, color: AppColors.textMuted),
            ],
          ),
        ),
      ),
    );
  }
}

class _EmptyHint extends StatelessWidget {
  final String text;
  const _EmptyHint({required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.divider),
      ),
      child: Text(text, textAlign: TextAlign.center, style: const TextStyle(color: AppColors.textMuted)),
    );
  }
}

/// Home entry to «مُحرّك الحياة» (docs/LIFE_ENGINE.md, L2).
/// «مسجدي» on the home screen — the mosque the user picked in «مساجدنا»,
/// with its single most recent item. Self-hides (an empty box) until a
/// mosque is chosen. Reloads each time the home screen rebuilds.
class _MyMosqueCard extends StatefulWidget {
  final String lang;
  const _MyMosqueCard({super.key, required this.lang});

  @override
  State<_MyMosqueCard> createState() => _MyMosqueCardState();
}

class _MyMosqueCardState extends State<_MyMosqueCard> {
  final _repo = MosqueRepository();
  ({Mosque mosque, MosqueContent? latest})? _brief;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final b = await _repo.myMosqueBrief();
    if (mounted) setState(() => _brief = b);
  }

  @override
  Widget build(BuildContext context) {
    final b = _brief;
    if (b == null) return const SizedBox.shrink();
    final lang = widget.lang;
    final latest = b.latest;
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(
              builder: (_) => MosqueProfileScreen(mosqueId: b.mosque.id)),
        ).then((_) => _load()),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: AppColors.divider),
          ),
          child: Row(
            textDirection: TextDirection.rtl,
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: AppColors.primaryLight,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.mosque_outlined,
                    color: AppColors.primaryDark),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      textDirection: TextDirection.rtl,
                      children: [
                        Text(basicText('mosque_my_mosque', lang),
                            textDirection: TextDirection.rtl,
                            style: const TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w700,
                                color: AppColors.primary)),
                        const SizedBox(width: 6),
                        Flexible(
                          child: Text(b.mosque.name,
                              textDirection: TextDirection.rtl,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                  fontFamily: 'Amiri',
                                  fontWeight: FontWeight.w800,
                                  fontSize: 14,
                                  color: AppColors.textDark)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(
                      latest?.title?.trim().isNotEmpty == true
                          ? latest!.title!
                          : basicText('mosque_open_page', lang),
                      textDirection: TextDirection.rtl,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                          fontSize: 11.5, color: AppColors.textMuted),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_left_rounded,
                  color: AppColors.textMuted),
            ],
          ),
        ),
      ),
    );
  }
}

class _LifeEngineCard extends StatelessWidget {
  final String lang;
  const _LifeEngineCard({required this.lang});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: () => Navigator.push(context,
          MaterialPageRoute(builder: (_) => const LifePlanScreen())),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: const Color(0x33D9A441)),
          boxShadow: const [
            BoxShadow(
                color: Color(0x1FD9A441),
                blurRadius: 16,
                offset: Offset(0, 5)),
          ],
        ),
        child: Row(
          textDirection: TextDirection.rtl,
          children: [
            const Text('🌱', style: TextStyle(fontSize: 26)),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(basicText('life_engine_title', lang),
                      textDirection: TextDirection.rtl,
                      style: const TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 15,
                          color: AppColors.textDark)),
                  const SizedBox(height: 2),
                  Text(basicText('life_engine_tagline', lang),
                      textDirection: TextDirection.rtl,
                      style: const TextStyle(
                          fontSize: 11.5, color: AppColors.textMuted)),
                ],
              ),
            ),
            const Icon(Icons.chevron_left_rounded, color: AppColors.textMuted),
          ],
        ),
      ),
    );
  }
}

/// "الرفيق" — moved here from a global floating bubble overlaid on every
/// screen (Ismail, 2026-09-18: it sat above other things and caused
/// problems). A fixed home card is reachable just as easily without
/// floating over content elsewhere; opens the same full-page
/// `CompanionChatScreen` the old bubble's bottom sheet used underneath.
class _CompanionChatCard extends StatelessWidget {
  final String lang;
  const _CompanionChatCard({required this.lang});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: () => Navigator.push(context,
          MaterialPageRoute(builder: (_) => const CompanionChatScreen())),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: const Color(0x33D9A441)),
          boxShadow: const [
            BoxShadow(
                color: Color(0x1FD9A441),
                blurRadius: 16,
                offset: Offset(0, 5)),
          ],
        ),
        child: Row(
          textDirection: TextDirection.rtl,
          children: [
            const Icon(Icons.chat_bubble_outline_rounded, color: AppColors.primary, size: 26),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(basicText('companion_chat_title', lang),
                      textDirection: TextDirection.rtl,
                      style: const TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 15,
                          color: AppColors.textDark)),
                  const SizedBox(height: 2),
                  Text(basicText('companion_chat_home_tagline', lang),
                      textDirection: TextDirection.rtl,
                      style: const TextStyle(
                          fontSize: 11.5, color: AppColors.textMuted)),
                ],
              ),
            ),
            const Icon(Icons.chevron_left_rounded, color: AppColors.textMuted),
          ],
        ),
      ),
    );
  }
}

class _AkhlaqCard extends StatelessWidget {
  final String lang;
  const _AkhlaqCard({required this.lang});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: () => Navigator.push(context,
          MaterialPageRoute(builder: (_) => const AkhlaqHomeScreen())),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: const Color(0x334E8368)),
          boxShadow: const [
            BoxShadow(
                color: Color(0x1F4E8368),
                blurRadius: 16,
                offset: Offset(0, 5)),
          ],
        ),
        child: Row(
          textDirection: TextDirection.rtl,
          children: [
            const Text('🌿', style: TextStyle(fontSize: 26)),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(basicText('akhlaq_card_title', lang),
                      textDirection: TextDirection.rtl,
                      style: const TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 15,
                          color: AppColors.textDark)),
                  const SizedBox(height: 2),
                  Text(basicText('akhlaq_card_tagline', lang),
                      textDirection: TextDirection.rtl,
                      style: const TextStyle(
                          fontSize: 11.5, color: AppColors.textMuted)),
                ],
              ),
            ),
            const Icon(Icons.chevron_left_rounded, color: AppColors.textMuted),
          ],
        ),
      ),
    );
  }
}

/// Reads one part of Home. On failure it records [name] in [failures],
/// logs the error and returns [fallback] (the value already on screen), so
/// the rest of Home still loads (FIX_PLAN STR-P2).
Future<T> homeLoadPart<T>(String name, Future<T> Function() read, T fallback, List<String> failures) async {
  try {
    return await read();
  } catch (e, st) {
    failures.add(name);
    debugPrint('home load "$name" failed: $e\n$st');
    return fallback;
  }
}

/// Small row shown above Home when part of it could not be read.
class HomeLoadErrorRow extends StatelessWidget {
  final String lang;
  final Future<void> Function() onRetry;
  const HomeLoadErrorRow({super.key, required this.lang, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: scheme.errorContainer,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          child: Row(
            children: [
              Icon(Icons.error_outline, color: scheme.onErrorContainer),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  basicText('home_load_failed', lang),
                  style: TextStyle(color: scheme.onErrorContainer),
                ),
              ),
              TextButton(
                onPressed: onRetry,
                child: Text(basicText('retry_action', lang)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
