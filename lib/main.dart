import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'repositories/adhkar_repository.dart';
import 'repositories/custom_adhkar_reminder_repository.dart';
import 'repositories/milestone_repository.dart';
import 'repositories/mushaf_layout_sync.dart';
import 'repositories/quran_corpus_sync.dart';
import 'repositories/quran_learning_sync.dart';
import 'repositories/turath_catalog_sync.dart';
import 'screens/adhkar_screen.dart';
import 'screens/completion_goals_screen.dart';
import 'screens/knowledge_review_screen.dart';
import 'screens/life_plan_screen.dart';
import 'screens/medications_screen.dart';
import 'screens/personal_library_screen.dart';
import 'screens/prayer_times_screen.dart';
import 'screens/quran_browse_screen.dart';
import 'screens/startup_gate.dart';
import 'services/start_screen_preference_service.dart';
import 'services/app_update_service.dart';
import 'services/boot/boot_scheduler.dart';
import 'services/book_content_service.dart';
import 'services/calendar_preference_service.dart';
import 'services/companion_context_service.dart';
import 'services/companion_engine.dart';
import 'services/content_badge_service.dart';
import 'services/daily_benefit_service.dart';
import 'services/language_preference_service.dart';
import 'services/packs/content_pack_engine.dart';
import 'services/packs/pack_installers.dart';
import 'services/platform/desktop_database.dart';
import 'services/platform/desktop_window.dart';
import 'services/notification_service.dart';
import 'services/quran_corpus_download_service.dart';
import 'services/quran_import_service.dart';
import 'services/text_scale_preference_service.dart';
import 'theme/app_theme.dart';
import 'utils/hijri_date.dart';
import 'widgets/app_update_prompt.dart';
import 'widgets/brand_splash.dart';
import 'widgets/corpus_download_prompt.dart';
import 'widgets/restart_widget.dart';

/// Global navigator so a tapped notification's `payload` can open the
/// right screen even from outside the widget tree (background tap /
/// cold-start launch) — 2026-08-17 deep-linking pass. Every payload maps
/// to a screen that already exists; unrecognized payloads (or 'home') do
/// nothing, since the tap has already brought the app to its default
/// screen.
final navigatorKey = GlobalKey<NavigatorState>();

void _routeForPayload(String payload) {
  final navigator = navigatorKey.currentState;
  if (navigator == null) return;
  final category = payload.split(':').first;
  final Widget? screen = switch (category) {
    'prayer_times' => const PrayerTimesScreen(),
    'adhkar' => const AdhkarScreen(),
    'quran_review' || 'companion' => const KnowledgeReviewScreen(),
    'goal' => const CompletionGoalsScreen(),
    'hifz' => const QuranBrowseScreen(),
    'reading' => const PersonalLibraryScreen(),
    'life' => const LifePlanScreen(),
    'life_note' => const LifePlanScreen(openNote: true),
    'meds' => const MedicationsScreen(),
    _ => null,
  };
  if (screen != null) navigator.push(MaterialPageRoute(builder: (_) => screen));
}

/// 2026-08-17 (Ismail's "زرار ابدأ يودي إلى صفحة فارغة" report on
/// `quran_browse_screen.dart`, a screen that already has a documented
/// prior "shows blank instead of the list, no reliable repro" bug):
/// Flutter's *default* `ErrorWidget` — what actually renders if a
/// screen's `build()` throws partway through — is a near-invisible grey
/// box with no text in release builds, which looks exactly like "a blank
/// page" from a screenshot. This makes any future render crash, anywhere
/// in the app, show a real message instead of silently looking empty —
/// turns an undiagnosable "blank" report into an actionable one.
void _installErrorWidgetBuilder() {
  ErrorWidget.builder = (details) => Material(
        color: const Color(0xFFFBF6EE),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.error_outline, color: Colors.redAccent, size: 32),
                const SizedBox(height: 10),
                Text(
                  'حدث خطأ غير متوقع في عرض هذه الشاشة:\n${details.exceptionAsString()}',
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 12),
                ),
              ],
            ),
          ),
        ),
      );
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  BootScheduler.instance; // starts the boot stopwatch as early as possible
  _installErrorWidgetBuilder();
  // Windows/Linux: SQLite through FFI, before any repository opens a DB.
  await initDesktopDatabase();
  initHijriLocale();
  await CalendarPreferenceService.load();
  await TextScalePreferenceService.load();
  await StartScreenPreferenceService.load();
  // Was never actually called before 2026-08-17 — the saved language
  // preference silently never took effect on relaunch. See
  // `LanguagePreferenceService`'s doc comment for the full bug list.
  await LanguagePreferenceService.load();
  // Desktop only: translated window title + remembered size (D1).
  await DesktopWindow.init();
  // Android keeps its splash (same mark) up until the Flutter mark is decoded
  // (≤1.2 s) — no blank frame at the hand-off.
  holdFirstFrameUntilBrandMarkReady();
  // Fresh hadith/faida for this launch's splash — small asset, not awaited.
  DailyBenefitService.instance.preloadForSplash();
  registerPackInstallers();
  QuranCorpusDownloadService.instance.confirmDownload = (c, id, bytes) async {
    final ctx = navigatorKey.currentContext;
    return ctx == null ? false : askCorpusDownload(ctx, c, id, bytes);
  };
  runApp(const RestartWidget(child: TalibAlIlmApp()));
}

class TalibAlIlmApp extends StatefulWidget {
  const TalibAlIlmApp({super.key});

  @override
  State<TalibAlIlmApp> createState() => _TalibAlIlmAppState();
}

class _TalibAlIlmAppState extends State<TalibAlIlmApp> with WidgetsBindingObserver {
  StreamSubscription<List<ConnectivityResult>>? _connSub;
  final _notificationService = NotificationService();
  final _bookContentService = BookContentService();
  final _quranImportService = QuranImportService();
  final _turathCatalogSync = TurathCatalogSync();
  final _mushafLayoutSync = MushafLayoutSync();
  final _quranCorpusSync = QuranCorpusSync();
  final _quranLearningSync = QuranLearningSync();
  final _milestoneRepository = MilestoneRepository();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    // Zero-wait startup: none of this is needed for Home to appear, so it is
    // registered here and run sequentially once Home has painted (or after a
    // safety timeout). Screens that need a task first call `ensure(id)`.
    // docs/architecture/ZERO_WAIT_PROGRESSIVE_ARCHITECTURE.md §4.
    BootScheduler.instance
      ..register(BootTasks.quranImport, () => _quranImportService.importIfNeeded(includeLegacyTafsir: false), priority: 10)
      ..register(BootTasks.mushafLayout, _mushafLayoutSync.sync, priority: 20)
      ..register(BootTasks.quranCorpus, _quranCorpusSync.sync, priority: 30)
      ..register(BootTasks.quranLearning, _quranLearningSync.sync, priority: 40)
      ..register(BootTasks.milestones, _milestoneRepository.seedIfNeeded, priority: 50)
      ..register(BootTasks.turathCatalog, _turathCatalogSync.syncCatalog, priority: 60)
      ..register(BootTasks.notifications, _scheduleAllNotifications, priority: 70, afterHome: true)
      ..register(BootTasks.bookContent, () async {
        await _checkBookContent();
        _connSub = Connectivity().onConnectivityChanged.listen((results) {
          if (results.any((r) => r != ConnectivityResult.none)) {
            _checkBookContent();
          }
        });
      }, priority: 80)
      // Heaviest and least urgent: 49 bundled tafsir editions (~190 s cold).
      ..register(BootTasks.legacyTafsir, _quranImportService.importLegacyTafsirIfNeeded, priority: 90)
      // Downloads left queued last time resume here, Wi-Fi only (CONTENT_PACKS_ARCHITECTURE.md §3.4).
      ..register(BootTasks.contentPacks, ContentPackEngine.instance.resumePending, priority: 95, afterHome: true)
      // One small file from GitHub, once a day; silent when offline. Not awaited:
      // a slow network must not hold up the tasks behind it.
      ..register(BootTasks.appUpdate, () async => unawaited(_checkForAppUpdate()), priority: 75, afterHome: true)
      ..armSafetyTimer();
    // Light and needed now: routing a notification tap that launched the app.
    NotificationService.onNotificationTap = _routeForPayload;
    _notificationService.init().then((_) async {
      final launchPayload = await _notificationService.getLaunchPayload();
      if (launchPayload != null) _routeForPayload(launchPayload);
    });
  }

  /// Every startup (re)schedule, as one deferred boot task. Runs only after
  /// Home has appeared: prayer-time scheduling may ask for the location
  /// permission, which used to pop up in English over the first-launch
  /// language picker.
  Future<void> _scheduleAllNotifications() async {
    // Independent: one failing schedule must not skip the others.
    for (final schedule in <Future<void> Function()>[
      _notificationService.syncChannelNames,
      _notificationService.scheduleAdhkarReminders,
      _notificationService.scheduleTimeLogReminder,
      _notificationService.schedulePrayerTimeNotifications,
      _notificationService.scheduleLifePlanReminders,
      _notificationService.scheduleMedicationReminders,
      _scheduleCustomAdhkarReminders,
      _scheduleCompanionCheckIn,
    ]) {
      try {
        await schedule();
      } catch (e) {
        debugPrint('startup notification scheduling failed: $e');
      }
    }
  }

  /// "رفيق طالب العلم" push check-in (2026-08-17) — gathers the same
  /// context the in-app `CompanionCard` uses and only actually schedules a
  /// notification if the rule engine has something to say today.
  Future<void> _scheduleCompanionCheckIn() async {
    final message = companionMessageFor(await buildCompanionContext(), lang: LanguagePreferenceService.currentLanguage);
    await _notificationService.scheduleOrCancelCompanionMessage(message);
  }

  /// Re-applies every custom adhkar reminder on app start — Android alarms
  /// don't survive some device reboots/updates, and this file has no
  /// persistent background scheduler of its own (same reasoning as the
  /// fixed morning/evening/sleep reminders above).
  Future<void> _scheduleCustomAdhkarReminders() async {
    final saved = await CustomAdhkarReminderRepository().all();
    if (saved.isEmpty) return;
    final categories = await AdhkarRepository().allCategories();
    final titleFor = {for (final c in categories) c.id: c.title};
    await _notificationService.scheduleAllCustomAdhkarReminders([
      for (final r in saved)
        if (titleFor[r.categoryId] != null) (categoryId: r.categoryId, categoryTitle: titleFor[r.categoryId]!, hour: r.hour),
    ]);
  }

  /// Offers a newer version, but only over the first screen: never on top of
  /// something the student has already opened (the next daily check asks again).
  Future<void> _checkForAppUpdate() async {
    final update = await AppUpdateService().checkQuietly();
    final nav = navigatorKey.currentState;
    if (update == null || nav == null || !nav.mounted || nav.canPop()) return;
    await showAppUpdateDialog(nav.context, update);
  }

  Future<void> _checkBookContent() async {
    final feed = await _bookContentService.fetch();
    await ContentBadgeService.instance.checkForUnseen(feed);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _connSub?.cancel();
    super.dispose();
  }

  DateTime? _lastPrayerRefresh;

  /// Back in the foreground — maybe in a new city, timezone or day: let the
  /// adhan follow (cheap no-op when nothing changed; at most every 2 min).
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed) return;
    final now = DateTime.now();
    if (_lastPrayerRefresh != null && now.difference(_lastPrayerRefresh!) < const Duration(minutes: 2)) return;
    _lastPrayerRefresh = now;
    _notificationService.refreshPrayerScheduleIfStale().catchError((Object e) {
      debugPrint('prayer schedule refresh failed: $e');
      return false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<double>(
      valueListenable: TextScalePreferenceService.scaleNotifier,
      builder: (context, textScale, _) => ValueListenableBuilder<String>(
        valueListenable: LanguagePreferenceService.languageNotifier,
        builder: (context, language, _) {
          // Fall back to English chrome for the 2 offered languages
          // Flutter's own Material/Widgets/Cupertino localizations don't
          // cover (Hausa/Somali) — the app's own `basicText()` labels
          // still show correctly regardless, this only affects built-in
          // widgets like date pickers.
          final frameworkLocale = LanguagePreferenceService.frameworkSupportedLanguages.contains(language) ? language : 'en';
          final direction = LanguagePreferenceService.rtlLanguages.contains(language) ? TextDirection.rtl : TextDirection.ltr;
          return MaterialApp(
            navigatorKey: navigatorKey,
            title: 'طالب العلم',
            debugShowCheckedModeBanner: false,
            locale: Locale(frameworkLocale),
            supportedLocales: const [
              Locale('ar'), Locale('en'), Locale('am'), Locale('bn'), Locale('fa'),
              Locale('fr'), Locale('id'), Locale('ms'), Locale('sw'), Locale('tr'), Locale('ur'),
            ],
            localizationsDelegates: const [
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            theme: buildAppTheme(),
            builder: (context, child) => Directionality(
              textDirection: direction,
              child: MediaQuery(
                data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(textScale)),
                child: child!,
              ),
            ),
            home: const BrandSplashGate(child: StartupGate()),
          );
        },
      ),
    );
  }
}
