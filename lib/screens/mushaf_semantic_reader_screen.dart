import 'dart:async';

import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../data/quran_surahs.dart';
import '../data/tajweed_rules_ref.dart';
import '../l10n/basic_translations.dart';
import '../models/mushaf_layout.dart';
import '../models/quran_selection.dart';
import '../models/tajweed_span.dart';
import '../repositories/completion_goal_repository.dart';
import '../repositories/mushaf_layout_repository.dart';
import '../repositories/mushaf_layout_sync.dart';
import '../repositories/reading_days_repository.dart';
import 'reading_days_screen.dart';
import 'recitation_downloads_screen.dart';
import '../repositories/quran_corpus_repository.dart';
import '../services/text_scale_preference_service.dart';
import '../services/screen_awake.dart';
import '../services/boot/boot_scheduler.dart';
import '../services/mushaf/tajweed_svg.dart';
import '../repositories/quran_reading_repository.dart';
import '../repositories/quran_reading_session_repository.dart';
import '../services/language_preference_service.dart';
import '../services/quran_audio/quran_audio_provider_registry.dart';
import '../services/quran_audio_engine.dart';
import '../widgets/completion_goal_list_view.dart';
import '../widgets/mushaf/mushaf_ayah_menu.dart';
import '../widgets/mushaf/mushaf_chrome_style.dart';
import '../widgets/mushaf/mushaf_go_to_sheet.dart';
import '../widgets/reading_keys.dart';
import '../services/platform/platform_capabilities.dart';
import '../widgets/mushaf/pinch_zoom.dart';
import '../widgets/mushaf_page_view.dart';
import '../theme/app_theme.dart';
import '../theme/depth.dart';
import '../theme/tajweed_palette.dart';
import 'tajweed_tier_screen.dart';
import 'ayah_notebook_screen.dart';
import 'journey_screen.dart';
import 'mushaf_index_screen.dart';
import 'mushaf_search_screen.dart';
import 'page_hifz_session_screen.dart';
import 'page_recitation_screen.dart';
import 'quran_notebook_home_screen.dart';
import 'hifz_schedule_screen.dart';
import 'recitation_mistakes_screen.dart';
import 'tahfeez_session_setup_screen.dart';
import 'quran_learning/knowledge_surface.dart';
import 'quran_learning/sources_screen.dart';
import 'knowledge/surah_tree_screen.dart';
import 'quran_learning/topic_index_screen.dart';

/// This screen's strings — `basicText` in the current app language.
String _t(String key) => basicText(key, LanguagePreferenceService.currentLanguage);


/// خطة القارئ الموحّد — the one Quran reader, built on the Mushaf **Semantic
/// Layer** (`mushaf_*` → [MushafLayoutRepository] → [MushafPageView]) with
/// real MushafDatabase V1.01 art on all 604 pages.
///
/// P0 scope: browse 604 pages + the central [QuranSelection] + the two
/// Knowledge Surfaces. A single page-level hit-test resolves a tap to a
/// word body or a verse-end medallion — never proximity:
///   * word body  → `QuranSelection.word`  → Word Knowledge Surface
///   * medallion  → `QuranSelection.ayah`  → Ayah Knowledge Surface
///   * long-press → the ayah notebook (future ayah-panel shortcut)
class MushafSemanticReaderScreen extends StatefulWidget {
  /// 1..604. Null → reopen where the reader last stopped
  /// (`mushaf_last_page`), page 1 on a first run.
  final int? initialPage;

  /// An ayah to light up on arrival (e.g. from «سجل الأخطاء»); cleared by the
  /// first tap on the page.
  final ({int surah, int ayah})? focusAyah;

  /// The app's start screen (`MainShell`, «المصحف هو البيت»): the back arrow
  /// becomes «كل الأقسام» ([onOpenSections] opens the side menu), the side
  /// tab shows while the bars do, and the boot queue is told Home is up.
  final bool asHome;
  final VoidCallback? onOpenSections;

  const MushafSemanticReaderScreen({super.key, this.initialPage, this.focusAyah, this.asHome = false, this.onOpenSections});

  @override
  State<MushafSemanticReaderScreen> createState() =>
      _MushafSemanticReaderScreenState();
}

/// The page last read in ANY open reader (Ismail 2026-12-10: «القرآن عند
/// إغلاق التطبيق لا يعود من حيث توقفت»). The main shell keeps one reader
/// alive as Home while the home card / wird / companion push a second one;
/// both used to save `mushaf_last_page`, and the stale one, back on top,
/// saved its old page over the one just read. Every reader now follows
/// this, so there is one «where I stopped» for the whole app.
final ValueNotifier<int?> mushafLastPage = ValueNotifier<int?>(null);

class _MushafSemanticReaderScreenState
    extends State<MushafSemanticReaderScreen>
    with SingleTickerProviderStateMixin {
  static const _pageCount = 604;
  final _repo = MushafLayoutRepository();
  final _cache = <int, MushafPageLayout?>{};
  late PageController _controller;
  late int _current;
  bool? _ready;

  // ── view mode + pinch zoom (Ismail 2026-10-10) ─────────────────────
  /// «المصحف الرأسي»: one continuous vertical scroll of pages — scroll down
  /// to the next page. «المصحف الأفقي»: one page at a time, swipe to turn.
  static const _verticalPrefKey = 'mushaf_view_vertical';
  static const _zoomPrefKey = 'mushaf_vertical_zoom';
  bool _vertical = true;

  /// Page size multiplier from a two-finger pinch (1 = fit the width).
  /// Remembered in vertical mode (where reading continues zoomed — for older
  /// eyes); in horizontal mode it is per page and resets on a page turn.
  double _zoom = 1;
  double _pinchStartZoom = 1;
  bool _pinching = false;
  static const _maxZoom = 3.0;
  bool get _zoomed => _zoom > 1.001;

  /// Each page of the continuous view is exactly one screen tall (below the
  /// status bar) × zoom, its lines spread to fill it
  /// (`MushafPageView.spreadLines`) — one fixed extent → an exact
  /// page ↔ offset mapping.
  static const _pageGap = 12.0;
  ScrollController? _vScroll; // vertical mode — down the pages
  final _hScroll = ScrollController(); // vertical mode, zoomed — across
  final _zvScroll = ScrollController(); // horizontal mode, zoomed page
  final _zhScroll = ScrollController();
  double _vExtent = 0;
  double _vTopPad = 0;

  // ── last page · page colour · colored bookmarks · auto-scroll ───────
  static const _lastPagePrefKey = 'mushaf_last_page';
  static const _tonePrefKey = 'mushaf_paper_tone';
  static const _bookmarksPrefKey = 'mushaf_bookmarks_v1';
  static const _autoSpeedPrefKey = 'mushaf_auto_speed';

  /// «لون المصحف» — (page, surround). 0 keeps the original look.
  static const _tones = <(Color, Color)>[
    (AppColors.surface, Color(0xFFFBF6EE)),
    (Color(0xFFFFFBF1), Color(0xFFF3EAD8)), // cream
    (Color(0xFFF1F6EC), Color(0xFFE2EBD9)), // soft green
    (Color(0xFFEEF3F8), Color(0xFFDDE6EF)), // soft blue
    (Color(0xFFF6E9D2), Color(0xFFE9D9BC)), // sand
  ];
  int _tone = 0;

  /// Page bookmarks, one colour each — e.g. one colour per khatma.
  static const _bookmarkColors = <Color>[
    Color(0xFFD9534F), Color(0xFFD9A441), Color(0xFF4CAF50), Color(0xFF3F88C5), Color(0xFF9C5BB5),
  ];
  Map<int, int> _bookmarks = {};

  /// «التصفح التلقائي» (vertical mode): the pages glide up at a steady pace;
  /// any touch pauses it. Speeds in screen px/s at 100% (scaled by zoom).
  static const _autoSpeeds = [12.0, 20.0, 30.0, 44.0, 62.0];
  Ticker? _autoTicker;
  bool _autoScroll = false;
  bool _autoPaused = false;
  int _autoSpeed = 1;
  Duration? _autoLast;

  /// The ayah under the long-press menu — highlighted while it is open.
  ({int surah, int ayah})? _menuAyah;

  /// [MushafSemanticReaderScreen.focusAyah] until the first tap.
  late ({int surah, int ayah})? _focusAyah = widget.focusAyah;


  static const _nightPrefKey = 'quran_reading_night_mode';
  static const _reciterPrefKey = 'quran_reading_reciter';
  static const _tajweedPrefKey = 'mushaf_tajweed_mode';
  bool _night = false;
  bool _keepAwake = true;

  /// Phase G-t v2 — the opt-in glyph-level tajwīd colour layer, off by
  /// default. `_paintCache["$page|$night"]` memoises the page's path→hue
  /// map so `MushafPageCache`'s resolver is O(1) after the first turn.
  bool _tajweedMode = false;
  final _paintCache = <String, TajweedGlyphPaint>{};

  /// The one selection on the page — drives the Selection Layer and which
  /// surface is open. Cleared when a surface is dismissed.
  MushafWord? _selWord;
  MushafAyaMark? _selMark;

  /// QC7 — the one-line ṣarf/iʿrāb answer for [_selWord], shown as a small
  /// floating label in the line-gap above the word (never over the ink).
  /// Null until fetched / when there's no aligned QAC data.
  final _corpus = QuranCorpusRepository();
  String? _selWordCaption;

  // ── listen bar (استماع لقارئ — NOT tasmeeʿ / recitation-follow) ──────
  final _audio = QuranAudioEngine();
  bool _audioBar = false;
  bool _playing = false;
  bool _paused = false;
  int _audioIdx = 0;
  String _reciterId = QuranAudioProviderRegistry.reciters().first.id;

  /// The ayah currently being recited — highlighted on the page while it plays.
  ({int surah, int ayah})? _playingAyah;

  // ── timed reading session ──────────────────────────────────────────
  final _sessionRepo = QuranReadingSessionRepository();

  /// «أيام القراءة»: a page counts once the reader stays on it
  /// [kReadingDwell] — flipping through to find a surah doesn't.
  final _readingDays = ReadingDaysRepository();
  Timer? _dwell;
  void _armDwell() {
    _dwell?.cancel();
    final page = _current;
    _dwell = Timer(kReadingDwell, () {
      if (mounted && _current == page) _readingDays.markPage(page).catchError((_) {});
    });
  }
  Timer? _sessionTimer;
  int _sessionRemaining = 0;

  /// Immersive reading — Ismail 2026-09-18: tapping the page (a background
  /// tap, not a word) hides the app bar and bottom bars so the muṣḥaf fills
  /// the whole screen; tapping again brings the chrome back. Resets to
  /// visible on every screen open (not persisted — this is "get the chrome
  /// out of my way right now for this reading", not a saved preference).
  bool _chromeVisible = true;
  void _toggleChrome() => setState(() {
        _focusAyah = null;
        _chromeVisible = !_chromeVisible;
      });

  /// Another reader moved on — follow it (offstage or not), so this one is
  /// never the stale copy that saves an old page.
  void _followLastPage() {
    final p = mushafLastPage.value;
    if (p == null || p == _current || !mounted) return;
    _jumpToPage(p);
  }

  @override
  void initState() {
    super.initState();
    mushafLastPage.addListener(_followLastPage);
    // As the start screen, this is Home: release the after-Home boot tasks
    // (notification scheduling…) once the first frame is up.
    if (widget.asHome) {
      WidgetsBinding.instance.addPostFrameCallback((_) => BootScheduler.instance.markHomeReady());
    }
    _current = (widget.initialPage ?? 1).clamp(1, _pageCount);
    _controller = PageController(initialPage: _current - 1);
    _armDwell();
    // The layout may still be seeding on a first launch — jump it to the
    // front of the boot queue instead of reporting "not ready".
    _checkReady();
    // The tajwīd renderer asks this for a page's path→hue map; we memoise.
    MushafPageCache.instance.tajweedPaintResolver = _tajweedPaintFor;
    _loadKhatm();
    ScreenAwake.acquire();
    ScreenAwake.isEnabled().then((v) {
      if (mounted) setState(() => _keepAwake = v);
    });

    SharedPreferences.getInstance().then((p) {
      final v = p.getBool(_nightPrefKey);
      if (v != null && mounted) setState(() => _night = v);
      final tj = p.getBool(_tajweedPrefKey);
      if (tj == true && mounted) setState(() => _tajweedMode = true);
      final vert = p.getBool(_verticalPrefKey) ?? true;
      final z = (p.getDouble(_zoomPrefKey) ?? 1).clamp(1.0, _maxZoom);
      final last = widget.initialPage == null ? (mushafLastPage.value ?? p.getInt(_lastPagePrefKey)) : null;
      final resume = last != null && last > 1 && last <= _pageCount && last != _current;
      Map<int, int> marks = {};
      try {
        final raw = p.getString(_bookmarksPrefKey);
        if (raw != null) {
          marks = {
            for (final e in (jsonDecode(raw) as Map<String, dynamic>).entries)
              int.parse(e.key): (e.value as num).toInt(),
          };
        }
      } catch (_) {}
      if (!mounted) return;
      setState(() {
        _vertical = vert;
        _zoom = vert ? z : 1;
        _tone = (p.getInt(_tonePrefKey) ?? 0).clamp(0, _tones.length - 1);
        _autoSpeed = (p.getInt(_autoSpeedPrefKey) ?? 1).clamp(0, _autoSpeeds.length - 1);
        final rp = p.getInt(_repeatPrefKey) ?? 1;
        _repeat = _repeatSteps.contains(rp) ? rp : 1;
        _bookmarks = marks;
      });
      if (resume) {
        // after this frame the active view (list or PageView) is attached
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) _jumpToPage(last);
        });
        final lang = LanguagePreferenceService.currentLanguage;
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          duration: const Duration(seconds: 2),
          content: Text('${basicText('mushaf_resumed', lang)} · ${basicText('page_label', lang)} ${mushafDigits(last, lang)}'),
        ));
      }
    });
  }

  Future<void> _setNight(bool v) async {
    setState(() => _night = v);
    (await SharedPreferences.getInstance()).setBool(_nightPrefKey, v);
  }

  Future<void> _setTajweed(bool v) async {
    setState(() => _tajweedMode = v);
    (await SharedPreferences.getInstance()).setBool(_tajweedPrefKey, v);
  }

  /// Phase G-t v2 — resolve which glyph `<path>`s to colour on a page:
  /// its ayāt's rule spans (`quran_tajweed`) × the page's glyph geometry
  /// (`mushaf_glyphs` v2). Memoised per `(page, night)`.
  Future<TajweedGlyphPaint> _tajweedPaintFor(int page) async {
    final key = '$page|$_night';
    final hit = _paintCache[key];
    if (hit != null) return hit;
    final layout = await _layout(page);
    if (layout == null) return TajweedGlyphPaint.empty;
    final byAyah = <String, AyahTajweed>{};
    final seen = <String>{};
    for (final w in layout.words) {
      if (w.type != MushafWordType.text) continue;
      final k = '${w.surah}:${w.ayah}';
      if (!seen.add(k)) continue;
      byAyah[k] = await _corpus.tajweedForAyah(w.surah, w.ayah);
    }
    final glyphs = await _repo.glyphsForPage(page);
    final paint = resolveTajweedPaint(
      pageWords: layout.words,
      tajweedByAyah: byAyah,
      glyphsByWordOrder: glyphs,
      night: _night,
    );
    _paintCache[key] = paint;
    return paint;
  }

  @override
  void dispose() {
    mushafLastPage.removeListener(_followLastPage);
    _dwell?.cancel();
    ScreenAwake.release();
    _sessionTimer?.cancel();
    _audio.stop();
    _autoTicker?.dispose();
    _controller.dispose();
    _vScroll?.dispose();
    _hScroll.dispose();
    _zvScroll.dispose();
    _zhScroll.dispose();
    if (MushafPageCache.instance.tajweedPaintResolver == _tajweedPaintFor) {
      MushafPageCache.instance.tajweedPaintResolver = null;
      MushafPageCache.instance.invalidateTajweed();
    }
    super.dispose();
  }

  // ── listen bar ────────────────────────────────────────────────────

  Future<void> _toggleAudioBar() async {
    if (_audioBar) {
      _audio.stop();
      setState(() {
        _audioBar = false;
        _playing = false;
        _paused = false;
        _playingAyah = null;
      });
      return;
    }
    final saved =
        (await SharedPreferences.getInstance()).getString(_reciterPrefKey);
    if (saved != null &&
        QuranAudioProviderRegistry.reciters().any((r) => r.id == saved)) {
      _reciterId = saved;
    }
    if (mounted) setState(() => _audioBar = true);
  }

  List<({int surah, int ayah})> get _pageAyat =>
      _cache[_current]?.ayat ?? const [];

  /// «تكرار الآية» for memorization — each ayah is recited this many times
  /// before the next (∞ = 0: the same ayah until stopped). Remembered.
  static const _repeatPrefKey = 'mushaf_repeat_ayah';
  static const _repeatSteps = [1, 3, 5, 10, 0];
  int _repeat = 1;

  void _cycleRepeat() {
    final i = _repeatSteps.indexOf(_repeat);
    setState(() => _repeat = _repeatSteps[(i + 1) % _repeatSteps.length]);
    SharedPreferences.getInstance().then((p) => p.setInt(_repeatPrefKey, _repeat));
  }

  /// Bumped by every [_playFrom] — an older loop sees the change and exits,
  /// so «next/previous ayah» never leaves two recitation loops running.
  int _playGen = 0;

  /// Recites from [start] on this page and — like a muṣḥaf player should —
  /// turns the page and carries on with the next one (R5b), until the end
  /// of the Quran, ✕, or the student picks another ayah.
  Future<void> _playFrom(int start) async {
    var page = _current;
    var ayat = _pageAyat;
    if (ayat.isEmpty) return;
    final gen = ++_playGen;
    setState(() {
      _playing = true;
      _paused = false;
      _audioIdx = start.clamp(0, ayat.length - 1);
    });
    var from = _audioIdx;
    while (true) {
      for (var i = from; i < ayat.length; i++) {
        if (!mounted || !_playing || gen != _playGen) return;
        while (_paused) {
          await Future<void>.delayed(const Duration(milliseconds: 200));
          if (!mounted || !_playing || gen != _playGen) return;
        }
        setState(() {
          _audioIdx = i;
          _playingAyah = ayat[i];
        });
        for (var r = 0; _repeat == 0 || r < _repeat; r++) {
          if (!mounted || !_playing || gen != _playGen) return;
          while (_paused) {
            await Future<void>.delayed(const Duration(milliseconds: 200));
            if (!mounted || !_playing || gen != _playGen) return;
          }
          if (i + 1 < ayat.length) _audio.prefetch(_reciterId, ayat[i + 1].surah, ayat[i + 1].ayah);
          final ok = await _audio.playAyah(_reciterId, ayat[i].surah, ayat[i].ayah);
          if (!ok) {
            // Offline and not downloaded: say so and stop, don't spin forever.
            if (mounted && gen == _playGen) {
              setState(() {
                _playing = false;
                _playingAyah = null;
              });
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                content: Text(basicText('mushaf_audio_offline', LanguagePreferenceService.currentLanguage)),
              ));
            }
            return;
          }
        }
      }
      // The page is done: the next page follows on, the reader turns to it.
      if (!mounted || !_playing || gen != _playGen || page >= _pageCount) break;
      final next = await _layout(page + 1);
      if (!mounted || !_playing || gen != _playGen) return;
      if (next == null || next.ayat.isEmpty) break;
      page++;
      _jumpToPage(page);
      // An ayah carried over the page break is not recited twice.
      from = next.ayat.first == ayat.last ? 1 : 0;
      ayat = next.ayat;
    }
    if (mounted && gen == _playGen) {
      setState(() {
        _playing = false;
        _playingAyah = null;
      });
    }
  }

  void _playPause() {
    if (!_playing) {
      _playFrom(_audioIdx);
    } else {
      setState(() => _paused = !_paused);
      if (_paused) {
        _audio.pause();
      } else {
        _audio.resume();
      }
    }
  }

  void _stepAudio(int delta) {
    _audio.stop();
    final next = _audioIdx + delta;
    if (next >= 0 && next < _pageAyat.length) _playFrom(next);
  }

  Future<bool> _pickReciter(String lang) async {
    final reciters = QuranAudioProviderRegistry.reciters();
    final picked = await showModalBottomSheet<String>(
      context: context,
      builder: (_) => SafeArea(
        child: ListView(
          shrinkWrap: true,
          children: [
            for (final r in reciters)
              ListTile(
                dense: true,
                title: Text(r.nameAr, textDirection: TextDirection.rtl),
                trailing: r.id == _reciterId
                    ? const Icon(Icons.check_rounded, color: AppColors.primary)
                    : null,
                onTap: () => Navigator.pop(context, r.id),
              ),
          ],
        ),
      ),
    );
    if (picked == null || !mounted) return false;
    _audio.stop();
    setState(() {
      _reciterId = picked;
      _playing = false;
      _paused = false;
      _playingAyah = null;
    });
    (await SharedPreferences.getInstance()).setString(_reciterPrefKey, picked);
    return true;
  }

  // ── timed reading session ────────────────────────────────────────

  /// «سمّع» (ت6): one entry for recitation — this page, or the mistakes log
  /// (whose ayat re-recite just that ayah) — instead of two overlapping rows.
  Future<void> _openReciteSheet(String lang) async {
    final page = _current;
    final pick = await showModalBottomSheet<int>(
      context: context,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.mic_none_rounded),
              title: Text(basicText('recite_page_action', lang)),
              subtitle: Text('${basicText('page_label', lang)} $page'),
              onTap: () => Navigator.pop(ctx, 0),
            ),
            ListTile(
              leading: const Icon(Icons.history_edu_outlined),
              title: Text(basicText('recitation_mistakes_title', lang)),
              onTap: () => Navigator.pop(ctx, 1),
            ),
          ],
        ),
      ),
    );
    if (!mounted || pick == null) return;
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => pick == 0 ? PageRecitationScreen(pageNumber: page) : const RecitationMistakesScreen(),
      ),
    );
  }

  Future<void> _openSessionSheet(String lang) async {
    if (_sessionTimer != null) {
      setState(() {
        _sessionTimer?.cancel();
        _sessionTimer = null;
        _sessionRemaining = 0;
      });
      return;
    }
    const options = [5, 10, 15, 20, 30];
    final mins = await showModalBottomSheet<int>(
      context: context,
      builder: (_) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(basicText('reading_session_prompt', lang),
                  style: const TextStyle(
                      fontSize: 15, fontWeight: FontWeight.w800)),
              const SizedBox(height: 14),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                alignment: WrapAlignment.center,
                children: [
                  for (final m in options)
                    ActionChip(
                        label: Text('$m'),
                        onPressed: () => Navigator.pop(context, m)),
                ],
              ),
            ],
          ),
        ),
      ),
    );
    if (mins == null || !mounted) return;
    await _sessionRepo.setTargetMinutes(mins);
    if (!mounted) return;
    setState(() => _sessionRemaining = mins * 60);
    _sessionTimer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (_sessionRemaining <= 1) {
        t.cancel();
        _sessionRepo.recordCompletion(mins);
        if (mounted) {
          setState(() {
            _sessionTimer = null;
            _sessionRemaining = 0;
          });
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
              content: Text(basicText('reading_session_done', lang))));
        }
        return;
      }
      setState(() => _sessionRemaining--);
    });
  }

  /// First launch on a slow phone: the layout may still be seeding when the
  /// reader opens (Ismail's phone 2026-11-17 showed «لم تُجهَّز» for good).
  /// Wait for the boot task, run the sync once more ourselves if still empty,
  /// then keep re-checking a while — never leave a dead message on screen.
  Future<void> _checkReady({bool forceSync = false}) async {
    if (mounted && _ready == false) setState(() => _ready = null);
    try {
      await BootScheduler.instance.ensure(BootTasks.mushafLayout);
      var r = await _repo.isReady();
      if (!r || forceSync) {
        await MushafLayoutSync().sync();
        r = await _repo.isReady();
      }
      for (var i = 0; !r && i < 20 && mounted; i++) {
        await Future<void>.delayed(const Duration(seconds: 3));
        r = await _repo.isReady();
      }
      if (r) _cache.removeWhere((_, l) => l == null); // pages drawn before the seed landed
      if (mounted) setState(() => _ready = r);
    } catch (_) {
      if (mounted) setState(() => _ready = false);
    }
  }

  Future<MushafPageLayout?> _layout(int page) async {
    if (_cache.containsKey(page)) return _cache[page];
    final l = await _repo.pageLayout(page);
    _cache[page] = l;
    return l;
  }

  void _clearSelection() {
    if (_selWord != null || _selMark != null || _selWordCaption != null) {
      setState(() {
        _selWord = null;
        _selMark = null;
        _selWordCaption = null;
      });
    }
  }

  /// Fetch the tapped word's one-line ṣarf/iʿrāb (QAC) for the on-page label.
  Future<void> _loadWordCaption(MushafWord w) async {
    String? cap;
    try {
      final m = await _corpus.morphologyForWord(w.surah, w.ayah, w.wordIndex);
      if (m is Map) {
        final segs = (m['segments'] as List? ?? const [])
            .whereType<Map>()
            .toList();
        Map? stem;
        for (final s in segs) {
          if (s['role'] == 'stem') {
            stem = s;
            break;
          }
        }
        stem ??= segs.isNotEmpty ? segs.last : null;
        if (stem != null) {
          final parts = <String>[
            if ('${stem['pos'] ?? ''}'.isNotEmpty) '${stem['pos']}',
            if ('${stem['inflection'] ?? ''}'.isNotEmpty) '${stem['inflection']}',
            if ('${stem['root'] ?? ''}'.isNotEmpty) _t('x_root').replaceAll('{r}', '${stem['root']}'),
          ];
          if (parts.isNotEmpty) cap = parts.join(' · ');
        }
      }
    } catch (_) {
      cap = null;
    }
    if (mounted && identical(_selWord, w)) {
      setState(() => _selWordCaption = cap);
    }
  }

  /// «وضع التجويد» — the tapped word's rule names for the on-page label
  /// («التجويد: إخفاء · مدّ متصل»); falls back to the ṣarf line if the word
  /// carries no rule.
  Future<void> _loadTajweedCaption(MushafWord w) async {
    final spans = await _corpus.tajweedForWord(w.surah, w.ayah, w.wordIndex);
    if (!mounted || !identical(_selWord, w)) return;
    if (spans.isEmpty) {
      _loadWordCaption(w);
      return;
    }
    final names = <String>[];
    for (final s in spans) {
      if (!names.contains(s.ruleAr)) names.add(s.ruleAr);
    }
    final label = basicText(
        'ql_domain_tajweed', LanguagePreferenceService.currentLanguage);
    setState(() => _selWordCaption = '$label: ${names.join(' · ')}');
  }

  void _onWord(MushafWord w) {
    setState(() {
      _focusAyah = null;
      _selWord = w;
      _selMark = null;
      _selWordCaption = null;
    });
    if (_tajweedMode) {
      _loadTajweedCaption(w);
    } else {
      _loadWordCaption(w);
    }
    showWordKnowledgeSurface(
      context,
      selection: QuranSelection.word(w),
      lang: LanguagePreferenceService.currentLanguage,
    ).then((res) {
      // 'applied' → the student came back from a lesson via «طبّق»; keep the
      // word highlighted so they land back on the exact spot.
      if (res != 'applied') _clearSelection();
    });
  }

  void _onAyaMark(MushafAyaMark m) {
    setState(() {
      _selMark = m;
      _selWord = null;
    });
    showAyahKnowledgeSurface(
      context,
      selection: QuranSelection.ayah(m),
      lang: LanguagePreferenceService.currentLanguage,
    ).whenComplete(_clearSelection);
  }

  void _openAyahNotebook(int surah, int ayah, {bool openAdd = false}) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) =>
            AyahNotebookScreen(surah: surah, ayah: ayah, openAdd: openAdd),
      ),
    );
  }

  Future<void> _promptGoToPage(String lang) async {
    final target = await showMushafGoToSheet(
      context,
      current: _current,
      lang: lang,
      night: _night,
      bookmarks: {
        for (final e in _bookmarks.entries) e.key: _bookmarkColors[e.value.clamp(0, _bookmarkColors.length - 1)],
      },
    );
    if (target != null) _jumpToPage(target);
  }

  void _jumpToPage(int page) {
    if (page < 1 || page > _pageCount) return;
    if (_vertical) {
      final c = _vScroll;
      if (c != null && c.hasClients && _vExtent > 0) {
        c.jumpTo(
          ((page - 1) * _vExtent).clamp(0.0, c.position.maxScrollExtent),
        );
      }
      _setCurrent(page);
    } else if (_controller.hasClients) {
      _controller.jumpToPage(page - 1);
    }
  }

  void _setCurrent(int page) {
    if (page == _current) return;
    setState(() {
      _current = page;
      _selWord = null;
      _selMark = null;
    });
    MushafPageCache.instance.preloadAround(_current);
    _armDwell();
    mushafLastPage.value = page;
    SharedPreferences.getInstance().then((p) => p.setInt(_lastPagePrefKey, page));
  }

  // ── page colour · bookmarks ─────────────────────────────────────────

  Future<void> _setTone(int i) async {
    setState(() => _tone = i);
    (await SharedPreferences.getInstance()).setInt(_tonePrefKey, i);
  }

  Future<void> _saveBookmarks() async {
    (await SharedPreferences.getInstance()).setString(
        _bookmarksPrefKey, jsonEncode({for (final e in _bookmarks.entries) '${e.key}': e.value}));
  }

  /// The ribbon button (Ismail 2026-12-10: «المختصر فوق يفتح لي جميع
  /// العلامات المرجعية»): one sheet — this page's colour (or remove) on top,
  /// and every bookmark below, each opened by a tap or removed by ✕. No more
  /// hunting for the bookmarks list in the «⋮» menu.
  Future<void> _bookmarkSheet(String lang) async {
    final page = _current;
    final pages = _bookmarks.keys.toList()..sort();
    final names = <int, String>{};
    for (final pg in pages) {
      final b = await _repo.ayahBoundsForPage(pg);
      if (b != null) names[pg] = _surahName(b.firstSurah);
    }
    if (!mounted) return;
    // (kind, value): ('color', i) · ('remove', page) · ('jump', page)
    final result = await showModalBottomSheet<(String, int)>(
      context: context,
      backgroundColor: _night ? AppColors.surfaceNight : MushafChrome.paper,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (ctx) => SafeArea(
        child: StatefulBuilder(builder: (ctx, setSheet) {
          final had = _bookmarks[page];
          final all = _bookmarks.keys.toList()..sort();
          return ConstrainedBox(
            constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(ctx).height * 0.75),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 18),
              child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                Text('${basicText('mushaf_bookmark_page', lang)} (${mushafDigits(page, lang)})',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: MushafChrome.fg(_night))),
                const SizedBox(height: 14),
                Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
                  for (var i = 0; i < _bookmarkColors.length; i++)
                    GestureDetector(
                      key: ValueKey('bm_color_$i'),
                      onTap: () => Navigator.pop(ctx, ('color', i)),
                      child: Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: _bookmarkColors[i],
                          shape: BoxShape.circle,
                          border: Border.all(
                              color: had == i ? MushafChrome.fg(_night) : Colors.white, width: had == i ? 3 : 2),
                          boxShadow: DepthShadows.soft(_bookmarkColors[i]),
                        ),
                        child: had == i ? const Icon(Icons.check_rounded, color: Colors.white) : null,
                      ),
                    ),
                ]),
                if (had != null) ...[
                  const SizedBox(height: 8),
                  TextButton.icon(
                    key: const ValueKey('bm_remove_here'),
                    onPressed: () => Navigator.pop(ctx, ('remove', page)),
                    icon: const Icon(Icons.bookmark_remove_outlined),
                    label: Text(basicText('mushaf_bookmark_remove', lang)),
                  ),
                ],
                const Divider(height: 24),
                Text('${basicText('mushaf_bookmarks', lang)} (${mushafDigits(all.length, lang)})',
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: MushafChrome.fg(_night))),
                if (all.isEmpty)
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(basicText('mushaf_no_bookmarks', lang),
                        textAlign: TextAlign.center, style: const TextStyle(color: AppColors.textMuted)),
                  )
                else
                  Flexible(
                    child: ListView(shrinkWrap: true, children: [
                      for (final pg in all)
                        ListTile(
                          key: ValueKey('bm_row_$pg'),
                          contentPadding: EdgeInsets.zero,
                          leading: Icon(Icons.bookmark_rounded,
                              color: _bookmarkColors[_bookmarks[pg]!.clamp(0, _bookmarkColors.length - 1)]),
                          title: Text('${basicText('page_label', lang)} ${mushafDigits(pg, lang)}',
                              style: TextStyle(fontWeight: FontWeight.w700, color: MushafChrome.fg(_night))),
                          subtitle: names[pg] == null ? null : Text('${basicText('surah_word', lang)} ${names[pg]}'),
                          trailing: IconButton(
                            key: ValueKey('bm_delete_$pg'),
                            tooltip: basicText('mushaf_bookmark_remove', lang),
                            icon: const Icon(Icons.close_rounded),
                            onPressed: () {
                              setState(() => _bookmarks.remove(pg));
                              _saveBookmarks();
                              setSheet(() {});
                            },
                          ),
                          onTap: () => Navigator.pop(ctx, ('jump', pg)),
                        ),
                    ]),
                  ),
              ]),
            ),
          );
        }),
      ),
    );
    if (result == null || !mounted) return;
    switch (result) {
      case ('jump', final pg):
        _jumpToPage(pg);
      case ('remove', final pg):
        _removeBookmark(pg, lang);
      case ('color', final i):
        setState(() => _bookmarks[page] = i);
        _saveBookmarks();
      default:
        break;
    }
  }

  /// Removes a page's mark — from the sheet, or by tapping the ribbon on the
  /// page itself — with «تراجع» for a mistaken tap.
  void _removeBookmark(int page, String lang) {
    final was = _bookmarks[page];
    if (was == null) return;
    setState(() => _bookmarks.remove(page));
    _saveBookmarks();
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(
        duration: const Duration(seconds: 4),
        content: Text('${basicText('mushaf_bookmark_removed', lang)} · ${basicText('page_label', lang)} ${mushafDigits(page, lang)}'),
        action: SnackBarAction(
          label: basicText('undo_action', lang),
          onPressed: () {
            if (!mounted) return;
            setState(() => _bookmarks[page] = was);
            _saveBookmarks();
          },
        ),
      ));
  }

  Future<void> _openBookmarks(String lang) async {
    final pages = _bookmarks.keys.toList()..sort();
    final names = <int, String>{};
    for (final pg in pages) {
      final b = await _repo.ayahBoundsForPage(pg);
      if (b != null) names[pg] = _surahName(b.firstSurah);
    }
    if (!mounted) return;
    final page = await showModalBottomSheet<int>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      backgroundColor: _night ? AppColors.surfaceNight : MushafChrome.paper,
      builder: (ctx) => SafeArea(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(ctx).height * 0.6),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Text(basicText('mushaf_bookmarks', lang),
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: MushafChrome.fg(_night))),
            const SizedBox(height: 8),
            if (pages.isEmpty)
              Padding(
                padding: const EdgeInsets.all(24),
                child: Text(basicText('mushaf_no_bookmarks', lang),
                    textAlign: TextAlign.center, style: const TextStyle(color: AppColors.textMuted)),
              )
            else
              Flexible(
                child: ListView(shrinkWrap: true, children: [
                  for (final pg in pages)
                    ListTile(
                      leading: Icon(Icons.bookmark_rounded, color: _bookmarkColors[_bookmarks[pg]!.clamp(0, _bookmarkColors.length - 1)]),
                      title: Text('${basicText('page_label', lang)} ${mushafDigits(pg, lang)}',
                          style: TextStyle(fontWeight: FontWeight.w700, color: MushafChrome.fg(_night))),
                      subtitle: names[pg] == null ? null : Text('${basicText('surah_word', lang)} ${names[pg]}'),
                      trailing: const Icon(Icons.chevron_right_rounded),
                      onTap: () => Navigator.pop(ctx, pg),
                    ),
                ]),
              ),
          ]),
        ),
      ),
    );
    if (page != null) _jumpToPage(page);
  }

  // ── auto-scroll (vertical) ──────────────────────────────────────────

  Future<void> _startAutoScroll() async {
    if (!_vertical) await _setVertical(true);
    _autoTicker ??= createTicker(_autoTick);
    _autoLast = null;
    if (!mounted) return;
    setState(() {
      _autoScroll = true;
      _autoPaused = false;
      _chromeVisible = true;
    });
    if (!_autoTicker!.isActive) _autoTicker!.start();
  }

  void _stopAutoScroll() {
    _autoTicker?.stop();
    setState(() {
      _autoScroll = false;
      _autoPaused = false;
    });
  }

  void _autoTick(Duration elapsed) {
    final last = _autoLast;
    _autoLast = elapsed;
    final c = _vScroll;
    if (last == null || _autoPaused || _pinching || c == null || !c.hasClients) return;
    final dt = (elapsed - last).inMicroseconds / 1e6;
    final next = c.offset + _autoSpeeds[_autoSpeed] * _zoom * dt;
    if (next >= c.position.maxScrollExtent) {
      c.jumpTo(c.position.maxScrollExtent);
      _stopAutoScroll();
      return;
    }
    c.jumpTo(next);
  }

  void _setAutoSpeed(int i) {
    setState(() => _autoSpeed = i.clamp(0, _autoSpeeds.length - 1));
    SharedPreferences.getInstance().then((p) => p.setInt(_autoSpeedPrefKey, _autoSpeed));
  }

  Widget _autoScrollBar(String lang, Color bg, Color fg) => Material(
        color: bg.withValues(alpha: 0.95),
        elevation: 3,
        shape: StadiumBorder(side: BorderSide(color: MushafChrome.gold.withValues(alpha: 0.55))),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            IconButton(
              tooltip: basicText('mushaf_speed', lang),
              icon: Icon(Icons.remove_rounded, color: fg),
              onPressed: _autoSpeed > 0 ? () => _setAutoSpeed(_autoSpeed - 1) : null,
            ),
            Row(mainAxisSize: MainAxisSize.min, children: [
              for (var i = 0; i < _autoSpeeds.length; i++)
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 1.5),
                  width: 5,
                  height: 6.0 + i * 2.5,
                  decoration: BoxDecoration(
                    color: i <= _autoSpeed ? MushafChrome.gold : fg.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
            ]),
            IconButton(
              tooltip: basicText('mushaf_speed', lang),
              icon: Icon(Icons.add_rounded, color: fg),
              onPressed: _autoSpeed < _autoSpeeds.length - 1 ? () => _setAutoSpeed(_autoSpeed + 1) : null,
            ),
            IconButton.filled(
              style: IconButton.styleFrom(backgroundColor: MushafChrome.brown),
              icon: Icon(_autoPaused ? Icons.play_arrow_rounded : Icons.pause_rounded, color: Colors.white),
              onPressed: () => setState(() {
                _autoPaused = !_autoPaused;
                _autoLast = null;
              }),
            ),
            IconButton(icon: Icon(Icons.close_rounded, color: fg), onPressed: _stopAutoScroll),
          ]),
        ),
      );

  // ── view mode + pinch zoom ─────────────────────────────────────────

  Future<void> _setVertical(bool v) async {
    if (v == _vertical) return;
    final p = await SharedPreferences.getInstance();
    p.setBool(_verticalPrefKey, v);
    final remembered = (p.getDouble(_zoomPrefKey) ?? 1).clamp(1.0, _maxZoom);
    if (!mounted) return;
    final page = _current;
    setState(() {
      _vertical = v;
      _zoom = v ? remembered : 1;
      if (v) {
        _vScroll?.dispose();
        _vScroll = null; // rebuilt at the current page by _continuousView
      } else {
        _controller.dispose();
        _controller = PageController(initialPage: page - 1);
      }
    });
  }

  void _onPinchStart() => _pinchStartZoom = _zoom;

  void _onPinchActive(bool active) {
    if (active == _pinching) return;
    setState(() => _pinching = active);
    if (!active && _vertical) {
      SharedPreferences.getInstance().then(
        (p) => p.setDouble(_zoomPrefKey, _zoom),
      );
    }
  }

  /// Keep the point under the fingers still while the page grows/shrinks.
  /// Several pointer moves can land between two frames, so the target
  /// offsets accumulate in [_pendingX]/[_pendingY] and are applied once,
  /// after the frame that lays the new size out.
  double? _pendingX, _pendingY;
  bool _jumpScheduled = false;
  double _vViewportW = 0;
  double _vPageH = 0; // unzoomed page height

  double _extentFor(double zoom) => _vPageH * zoom + _pageGap;

  void _onPinchUpdate(double scale, Offset focal) {
    final z = (_pinchStartZoom * scale).clamp(1.0, _maxZoom);
    if ((z - _zoom).abs() < 0.004) return;
    final ratio = z / _zoom;
    final h = _vertical ? _hScroll : _zhScroll;
    final v = _vertical ? _vScroll : _zvScroll;
    double off(ScrollController? c) => (c != null && c.hasClients) ? c.offset : 0;
    final x = _pendingX ?? off(h);
    final y = _pendingY ?? off(v);
    _pendingX = (x + focal.dx) * ratio - focal.dx;
    if (_vertical && _vViewportW > 0) {
      // in page units, so the fixed band between pages doesn't drift
      final pages = (y + focal.dy - _vTopPad) / _extentFor(_zoom);
      _pendingY = pages * _extentFor(z) + _vTopPad - focal.dy;
    } else {
      _pendingY = (y + focal.dy) * ratio - focal.dy;
    }
    setState(() => _zoom = z);
    if (_jumpScheduled) return;
    _jumpScheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _jumpScheduled = false;
      void jump(ScrollController? c, double? to) {
        if (to == null || c == null || !c.hasClients) return;
        c.jumpTo(to.clamp(0.0, c.position.maxScrollExtent));
      }

      jump(_vertical ? _hScroll : _zhScroll, _pendingX);
      jump(_vertical ? _vScroll : _zvScroll, _pendingY);
      _pendingX = null;
      _pendingY = null;
    });
  }

  void _resetZoom() {
    setState(() => _zoom = 1);
    if (_vertical) {
      SharedPreferences.getInstance().then((p) => p.setDouble(_zoomPrefKey, 1));
      WidgetsBinding.instance.addPostFrameCallback(
        (_) => _jumpToPage(_current),
      );
    }
  }

  // ── the long-press ayah menu ────────────────────────────────────────

  Future<void> _onAyahLongPress(
    int page,
    int surah,
    int ayah,
    Rect rect,
  ) async {
    HapticFeedback.selectionClick();
    final lang = LanguagePreferenceService.currentLanguage;
    final quran = QuranReadingRepository();
    final fav = await quran.isFavorite(surah, ayah);
    if (!mounted) return;
    setState(() => _menuAyah = (surah: surah, ayah: ayah));
    final action = await showMushafAyahMenu<String>(
      context: context,
      anchor: rect,
      night: _night,
      items: [
        MushafAyahMenuItem(
          'tafsir',
          Icons.menu_book_rounded,
          basicText('ql_domain_tafsir', lang),
        ),
        MushafAyahMenuItem(
          'translation',
          Icons.translate_rounded,
          basicText('ql_translation', lang),
        ),
        MushafAyahMenuItem(
          'listen',
          Icons.play_circle_fill_rounded,
          basicText('listen_ayah_action', lang),
        ),
        MushafAyahMenuItem(
          'reciter',
          Icons.record_voice_over_rounded,
          basicText('mushaf_listen_other_reciter', lang),
        ),
        MushafAyahMenuItem(
          'fav',
          fav ? Icons.bookmark_remove_rounded : Icons.bookmark_rounded,
          basicText(
            fav ? 'remove_from_favorites_action' : 'add_to_favorites_action',
            lang,
          ),
        ),
        MushafAyahMenuItem(
          'notebook',
          Icons.edit_note_rounded,
          basicText('ql_add_to_notebook', lang),
        ),
        MushafAyahMenuItem(
          'share',
          Icons.ios_share_rounded,
          basicText('share_action', lang),
        ),
      ],
    );
    if (!mounted) return;
    final sel = QuranSelection(
      page: page,
      surah: surah,
      ayah: ayah,
      type: QuranSelectionType.ayah,
    );
    switch (action) {
      case 'tafsir':
      case 'translation':
        await showAyahKnowledgeSurface(
          context,
          selection: sel,
          lang: lang,
          openTranslation: action == 'translation',
        );
      case 'listen':
        _listenFrom(page, surah, ayah);
      case 'reciter':
        // Open the bar first: it loads the saved reciter, which would
        // otherwise overwrite this pick.
        if (!_audioBar) await _toggleAudioBar();
        if (!mounted) return;
        if (await _pickReciter(lang) && mounted) _listenFrom(page, surah, ayah);
      case 'fav':
        if (fav) {
          await quran.removeFavorite(surah, ayah);
        } else {
          await quran.addFavorite(surah, ayah);
        }
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                basicText(
                  fav ? 'ayah_removed_favorite' : 'ayah_added_favorite',
                  lang,
                ),
              ),
            ),
          );
        }
      case 'notebook':
        _openAyahNotebook(surah, ayah, openAdd: true);
      case 'share':
        final a = await quran.ayahAt(surah, ayah);
        if (a != null) {
          await Share.share('﴿${a.text}﴾\n[${_surahName(surah)}: $ayah]');
        }
    }
    if (mounted) setState(() => _menuAyah = null);
  }

  /// «الاستماع» from the menu: open the listen bar and recite this page from
  /// the pressed ayah onward.
  Future<void> _listenFrom(int page, int surah, int ayah) async {
    if (page != _current) _setCurrent(page);
    if (!_audioBar) await _toggleAudioBar();
    final layout = await _layout(page);
    if (!mounted || layout == null) return;
    final i = layout.ayat.indexWhere((a) => a.surah == surah && a.ayah == ayah);
    _audio.stop();
    _playFrom(i < 0 ? 0 : i);
  }

  /// «القائمة» — a floating card in the reader's own palette (Ismail's
  /// reference, 2026-10-10): the view-mode toggle on top, then grouped
  /// sections. Switches update in place; navigation rows close it first.
  Future<void> _openMenu(String lang) async {
    void go(Widget screen) {
      Navigator.pop(context);
      Navigator.push(context, MaterialPageRoute(builder: (_) => screen));
    }

    void then(VoidCallback f) {
      Navigator.pop(context);
      f();
    }

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black.withValues(alpha: 0.28),
      builder: (sheetCtx) => StatefulBuilder(
        builder: (ctx, setSheet) {
          final night = _night;
          final fg = MushafChrome.fg(night);
          final card = night ? AppColors.surfaceNight : MushafChrome.paper;
          final iconC = night ? MushafChrome.gold : MushafChrome.brown;

          Widget header(String key) => Container(
            width: double.infinity,
            color: (night ? Colors.white : MushafChrome.tan).withValues(
              alpha: night ? 0.05 : 0.55,
            ),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
            child: Text(
              basicText(key, lang),
              style: TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w700,
                color: fg.withValues(alpha: 0.65),
              ),
            ),
          );
          Widget tile(IconData icon, String label, VoidCallback onTap) =>
              InkWell(
                onTap: onTap,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 13,
                  ),
                  child: Row(
                    children: [
                      Icon(icon, size: 22, color: iconC),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Text(
                          label,
                          style: TextStyle(
                            fontSize: 15.5,
                            fontWeight: FontWeight.w600,
                            color: fg,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
          Widget toggle(
            IconData icon,
            String label,
            bool value,
            ValueChanged<bool> onChanged,
          ) => Padding(
            padding: const EdgeInsets.fromLTRB(20, 4, 12, 4),
            child: Row(
              children: [
                Icon(icon, size: 22, color: iconC),
                const SizedBox(width: 16),
                Expanded(
                  child: Text(
                    label,
                    style: TextStyle(
                      fontSize: 15.5,
                      fontWeight: FontWeight.w600,
                      color: fg,
                    ),
                  ),
                ),
                Switch(
                  value: value,
                  activeThumbColor: MushafChrome.brown,
                  onChanged: onChanged,
                ),
              ],
            ),
          );
          final div = Divider(
            height: 1,
            indent: 20,
            endIndent: 20,
            color: MushafChrome.line(night),
          );

          return DraggableScrollableSheet(
            expand: false,
            initialChildSize: 0.82,
            minChildSize: 0.4,
            maxChildSize: 0.94,
            builder: (_, sc) => Container(
              margin: const EdgeInsets.fromLTRB(10, 0, 10, 10),
              decoration: BoxDecoration(
                color: card,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(
                  color: MushafChrome.gold.withValues(alpha: 0.35),
                ),
              ),
              clipBehavior: Clip.antiAlias,
              child: ListView(
                controller: sc,
                padding: EdgeInsets.zero,
                children: [
                  Center(
                    child: Container(
                      margin: const EdgeInsets.only(top: 10),
                      width: 38,
                      height: 4,
                      decoration: BoxDecoration(
                        color: fg.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 14),
                    child: Column(
                      children: [
                        Text(
                          basicText('mushaf_view_mode', lang),
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w800,
                            color: fg,
                          ),
                        ),
                        const SizedBox(height: 10),
                        MushafSegmented(
                          night: night,
                          selected: _vertical ? 0 : 1,
                          onChanged: (i) async {
                            await _setVertical(i == 0);
                            setSheet(() {});
                          },
                          options: [
                            (
                              label: basicText('mushaf_view_vertical', lang),
                              icon: Icons.view_day_outlined,
                            ),
                            (
                              label: basicText('mushaf_view_horizontal', lang),
                              icon: Icons.auto_stories_outlined,
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          basicText('mushaf_zoom_hint', lang),
                          style: TextStyle(
                            fontSize: 11.5,
                            color: fg.withValues(alpha: 0.55),
                          ),
                        ),
                      ],
                    ),
                  ),
                  header('mushaf_section_mushaf'),
                  tile(
                    Icons.format_list_bulleted_rounded,
                    basicText('mushaf_index_surahs', lang),
                    () => then(() => _openIndex(lang)),
                  ),
                  div,
                  tile(
                    Icons.search_rounded,
                    basicText('search_action', lang),
                    () => then(() => _openSearch(lang)),
                  ),
                  div,
                  tile(
                    Icons.tag_rounded,
                    basicText('mushaf_go_to_page', lang),
                    () => then(() => _promptGoToPage(lang)),
                  ),
                  div,
                  tile(
                    Icons.keyboard_double_arrow_down_rounded,
                    basicText('mushaf_auto_scroll', lang),
                    () => then(_startAutoScroll),
                  ),
                  if (_zoomed) ...[
                    div,
                    tile(
                      Icons.zoom_out_map_rounded,
                      basicText('mushaf_zoom_reset', lang),
                      () => then(_resetZoom),
                    ),
                  ],
                  header('mushaf_section_khatma'),
                  tile(
                    Icons.flag_circle_outlined,
                    basicText('khatm_reading_plans_short', lang),
                    () => then(() => _openKhatmSheet(lang)),
                  ),
                  div,
                  tile(
                    Icons.route_outlined,
                    basicText('my_journey', lang),
                    () => go(const JourneyScreen()),
                  ),
                  div,
                  tile(
                    Icons.calendar_month_outlined,
                    basicText('rd_title', lang),
                    () => go(const ReadingDaysScreen()),
                  ),
                  div,
                  tile(
                    Icons.timer_outlined,
                    basicText('mushaf_timed_session', lang),
                    () => then(() => _openSessionSheet(lang)),
                  ),
                  header('mushaf_section_tahfeez'),
                  tile(
                    Icons.record_voice_over_outlined,
                    basicText('tahfeez_audio_action', lang),
                    () => go(const TahfeezSessionSetupScreen()),
                  ),
                  div,
                  tile(
                    Icons.mic_none_rounded,
                    basicText('recite_menu', lang),
                    () => then(() => _openReciteSheet(lang)),
                  ),
                  div,
                  tile(
                    Icons.checklist_rounded,
                    basicText('hz3_menu', lang),
                    () => go(PageHifzSessionScreen(page: _current)),
                  ),
                  div,
                  tile(
                    Icons.calendar_month_outlined,
                    basicText('hs_title', lang),
                    () => go(const HifzScheduleScreen()),
                  ),
                  header('mushaf_section_features'),
                  tile(
                    Icons.headphones_outlined,
                    basicText('listen_ayah_action', lang),
                    () => then(_toggleAudioBar),
                  ),
                  div,
                  tile(
                    Icons.cloud_download_outlined,
                    basicText('rdl_title', lang),
                    () => go(const RecitationDownloadsScreen()),
                  ),
                  div,
                  toggle(
                    Icons.nightlight_outlined,
                    basicText('night_mode', lang),
                    _night,
                    (v) async {
                      await _setNight(v);
                      setSheet(() {});
                    },
                  ),
                  div,
                  toggle(
                    Icons.light_mode_outlined,
                    basicText('keep_screen_on', lang),
                    _keepAwake,
                    (v) async {
                      await ScreenAwake.setEnabled(v);
                      if (!mounted) return;
                      setState(() => _keepAwake = v);
                      setSheet(() {});
                    },
                  ),
                  div,
                  toggle(
                    Icons.brush_outlined,
                    basicText('mushaf_tajweed_mode', lang),
                    _tajweedMode,
                    (v) async {
                      await _setTajweed(v);
                      setSheet(() {});
                    },
                  ),
                  div,
                  // «لون المصحف» — a row of paper swatches
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
                    child: Row(children: [
                      Icon(Icons.palette_outlined, size: 22, color: iconC),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Text(basicText('mushaf_paper_color', lang),
                            style: TextStyle(fontSize: 15.5, fontWeight: FontWeight.w600, color: fg)),
                      ),
                    ]),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 0, 20, 14),
                    child: Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
                      for (var i = 0; i < _tones.length; i++)
                        GestureDetector(
                          onTap: () async {
                            await _setTone(i);
                            setSheet(() {});
                          },
                          child: Container(
                            width: 38,
                            height: 38,
                            decoration: BoxDecoration(
                              color: _tones[i].$1,
                              shape: BoxShape.circle,
                              border: Border.all(
                                  color: i == _tone ? MushafChrome.brown : MushafChrome.line(false),
                                  width: i == _tone ? 3 : 1.5),
                            ),
                            child: i == _tone
                                ? const Icon(Icons.check_rounded, size: 18, color: MushafChrome.brown)
                                : null,
                          ),
                        ),
                    ]),
                  ),
                  div,
                  // «حجم الخط» — the app-wide text size (tafsir, translations,
                  // the word panel); the page itself is pinch-zoomed.
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 12, 20, 4),
                    child: Row(
                      children: [
                        Icon(Icons.format_size_rounded, size: 22, color: iconC),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Text(
                            basicText('font_size_label', lang),
                            style: TextStyle(fontSize: 15.5, fontWeight: FontWeight.w600, color: fg),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 6, 20, 4),
                    child: Row(
                      key: const ValueKey('mushaf_font_size'),
                      children: [
                        for (final sc in TextScalePreferenceService.presets)
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 3),
                              child: _sizePill(
                                TextScalePreferenceService.label(sc, lang),
                                sc,
                                TextScalePreferenceService.scaleNotifier.value == sc,
                                fg,
                                () async {
                                  await TextScalePreferenceService.setScale(sc);
                                  setSheet(() {});
                                },
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 4, 20, 12),
                    child: Text(
                      basicText('mushaf_font_size_hint', lang),
                      style: TextStyle(fontSize: 12, height: 1.5, color: fg.withValues(alpha: 0.6)),
                    ),
                  ),
                  div,
                  tile(
                    Icons.travel_explore_rounded,
                    basicText('ql_topic_index_title', lang),
                    () => go(const TopicIndexScreen()),
                  ),
                  div,
                  tile(
                    Icons.account_tree_outlined,
                    basicText('feat_surah_tree', lang),
                    () => then(() async {
                      final b = await _repo.ayahBoundsForPage(_current);
                      if (!mounted) return;
                      Navigator.of(context).push(MaterialPageRoute(
                          builder: (_) => SurahTreeScreen(surah: b?.firstSurah ?? 1)));
                    }),
                  ),
                  div,
                  tile(
                    Icons.info_outline_rounded,
                    basicText('ql_sources_screen_title', lang),
                    () => go(const SourcesScreen()),
                  ),
                  header('favorites_title'),
                  tile(
                    Icons.bookmarks_outlined,
                    basicText('mushaf_bookmarks', lang),
                    () => then(() => _openBookmarks(lang)),
                  ),
                  div,
                  tile(
                    Icons.bookmark_outline_rounded,
                    basicText('favorites_title', lang),
                    () => then(() => _openFavorites(lang)),
                  ),
                  div,
                  tile(
                    Icons.auto_stories_outlined,
                    basicText('quran_notebook_title', lang),
                    () => go(const QuranNotebookHomeScreen()),
                  ),
                  const SizedBox(height: 12),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Future<void> _openSearch(String lang) async {
    final page = await Navigator.push<int>(
      context,
      MaterialPageRoute(
        builder: (_) => MushafSearchScreen(lang: lang, night: _night),
      ),
    );
    if (page != null) _jumpToPage(page);
  }

  /// Persistent "الختمات" entry point (KHATM_SYSTEM_AND_STYLE_REFERENCE.md
  /// §2.2) — a bottom sheet, filtered to `quran_reading` goals only, that
  /// opens *over* this reader screen (the mushaf page stays visible behind
  /// it). Reuses `CompletionGoalListView` — the same list/card widget the
  /// full "خطط ختمي" screen uses — with its opt-in colour-stripe +
  /// percentage decoration turned on. The header's "+" reuses the exact
  /// same creation wizard as the full screen's FAB (Ismail 2026-09-16: the
  /// reader user shouldn't have to leave and come back just to start a
  /// plan) — still no *new* wizard built here, per §2.3 being a later grain.
  Future<void> _openKhatmSheet(String lang) async {
    final listKey = GlobalKey<CompletionGoalListViewState>();
    await showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (sheetContext) => SizedBox(
        height: MediaQuery.of(context).size.height * 0.6,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 8, 8),
              child: Row(
                children: [
                  Expanded(
                    child: Text(basicText('khatm_reading_plans_short', lang), style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
                  ),
                  IconButton(
                    tooltip: basicText('create_plan_action', lang),
                    icon: const Icon(Icons.add),
                    onPressed: () => openNewCompletionGoalSheet(sheetContext, onCreated: () => listKey.currentState?.reload(), lockedContentType: 'quran_reading'),
                  ),
                ],
              ),
            ),
            Expanded(
              child: CompletionGoalListView(
                key: listKey,
                contentTypeFilter: 'quran_reading',
                showStripeAndPercent: true,
                currentPageHint: _current,
                onOpenPage: (page) {
                  Navigator.pop(sheetContext);
                  _jumpToPage(page);
                },
              ),
            ),
          ],
        ),
      ),
    );
    _loadKhatm();
  }

  // ── khatma strip (R7) ─────────────────────────────────────────────

  final _goalRepo = CompletionGoalRepository();

  /// The reading khatma shown under the page: the oldest unfinished one
  /// (else the oldest), with its stripe colour as the khatma list shows it.
  CompletionGoalStatus? _khatm;
  int _khatmColor = 0;

  Future<void> _loadKhatm() async {
    final goals = (await _goalRepo.activeGoals())
        .where((g) => g.contentType == 'quran_reading')
        .toList()
      ..sort((a, b) => a.id.compareTo(b.id));
    if (goals.isEmpty) {
      if (mounted && _khatm != null) setState(() => _khatm = null);
      return;
    }
    final statuses = await Future.wait(goals.map(_goalRepo.statusFor));
    var i = statuses.indexWhere((s) => s.remaining > 0);
    if (i < 0) i = 0;
    if (!mounted) return;
    setState(() {
      _khatm = statuses[i];
      _khatmColor = (goals[i].colorIndex ?? i) % kKhatmTabColors.length;
    });
  }

  /// The last mushaf page this khatma has recorded (absolute page).
  int _khatmRecordedPage(CompletionGoalStatus s) =>
      (s.goal.startUnit ?? 1) - 1 + s.currentPosition;

  /// Reading never moves a khatma by itself (see `recordProgress`): the
  /// strip offers it, one tap, when the reader is past the recorded page.
  bool _khatmCanRecord(CompletionGoalStatus s) {
    final start = s.goal.startUnit ?? 1;
    final end = s.goal.endUnit ?? (start - 1 + s.goal.totalUnits);
    return _current >= start && _current <= end && _current > _khatmRecordedPage(s);
  }

  Future<void> _recordKhatm(String lang) async {
    final s = _khatm;
    if (s == null) return;
    final page = _current;
    await _goalRepo.recordProgress(s.goal.id, page);
    await _loadKhatm();
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(basicText('mkh_recorded', lang)
          .replaceAll('{n}', mushafDigits(page, lang))),
      duration: const Duration(seconds: 2),
    ));
  }

  Widget _khatmStrip(String lang, Color bg, Color onBg) {
    final s = _khatm!;
    final pct = s.goal.totalUnits == 0 ? 0.0 : (s.currentPosition / s.goal.totalUnits).clamp(0.0, 1.0);
    final color = kKhatmTabColors[_khatmColor];
    final canRecord = _khatmCanRecord(s);
    final today = s.remaining == 0
        ? basicText('mkh_khatm_done', lang)
        : s.pagesRemainingToday > 0
            ? basicText('mkh_today_left', lang).replaceAll('{n}', mushafDigits(s.pagesRemainingToday, lang))
            : basicText('mkh_today_done', lang);
    return Material(
      color: bg.withValues(alpha: 0.94),
      shape: StadiumBorder(side: BorderSide(color: MushafChrome.gold.withValues(alpha: 0.45))),
      elevation: 2,
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        InkWell(
          customBorder: const StadiumBorder(),
          onTap: () => _openKhatmSheet(lang),
          child: Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(12, 6, 10, 6),
            child: Row(mainAxisSize: MainAxisSize.min, children: [
              SizedBox(
                width: 22,
                height: 22,
                child: CircularProgressIndicator(
                  value: pct,
                  strokeWidth: 3,
                  color: color,
                  backgroundColor: color.withValues(alpha: 0.18),
                ),
              ),
              const SizedBox(width: 8),
              Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
                // No «·» separator: in Amiri it reads like the digit «٠».
                Row(mainAxisSize: MainAxisSize.min, children: [
                  Text(s.goal.displayLabelFor(lang),
                      style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700, color: onBg)),
                  const SizedBox(width: 6),
                  Text('${mushafDigits((pct * 100).round(), lang)}${lang == 'ar' ? '٪' : '%'}',
                      style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w800, color: color)),
                ]),
                Text(today, style: const TextStyle(fontSize: 10.5, color: AppColors.textMuted)),
              ]),
            ]),
          ),
        ),
        if (canRecord)
          Padding(
            padding: const EdgeInsetsDirectional.only(end: 4),
            child: TextButton.icon(
              style: TextButton.styleFrom(
                foregroundColor: color,
                visualDensity: VisualDensity.compact,
                padding: const EdgeInsets.symmetric(horizontal: 10),
              ),
              onPressed: () => _recordKhatm(lang),
              icon: const Icon(Icons.check_circle_outline_rounded, size: 16),
              label: Text(
                basicText('mkh_record_to', lang).replaceAll('{n}', mushafDigits(_current, lang)),
                style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w800),
              ),
            ),
          ),
      ]),
    );
  }

  /// A single small pill under the page while «وضع التجويد» is on — `تجويد ▾`
  /// — opens the collapsible legend sheet. Zero permanent screen cost.
  Widget _tajweedLegendPill(String lang) {
    final fg = _night ? AppColors.textDarkNight : AppColors.textDark;
    return Material(
      color: _night ? AppColors.backgroundNight : const Color(0xFFFBF6EE),
      child: SafeArea(
        top: false,
        bottom: !_audioBar,
        minimum: const EdgeInsets.only(bottom: 6),
        child: Center(
          child: InkWell(
            borderRadius: BorderRadius.circular(999),
            onTap: () => _openTajweedLegend(lang),
            child: Container(
              margin: const EdgeInsets.symmetric(vertical: 4),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(999),
                border: Border.all(
                    color: fg.withValues(alpha: 0.25), width: 0.8),
              ),
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                for (final c in kTajweedCategories) ...[
                  Container(
                    width: 7,
                    height: 7,
                    decoration: BoxDecoration(
                        color: c.color(night: _night),
                        shape: BoxShape.circle),
                  ),
                  const SizedBox(width: 3),
                ],
                const SizedBox(width: 3),
                Text(basicText('mushaf_tajweed_legend', lang),
                    style: TextStyle(fontSize: 12, color: fg)),
                Icon(Icons.expand_less_rounded, size: 16, color: fg),
              ]),
            ),
          ),
        ),
      ),
    );
  }

  /// The collapsible legend — one row per colour category: swatch · name ·
  /// one-line definition · an example ayah with the rule glyph in its hue ·
  /// «افتح الدرس» where a lesson exists.
  Future<void> _openTajweedLegend(String lang) async {
    await showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      backgroundColor:
          _night ? AppColors.surfaceNight : AppColors.surface,
      builder: (_) {
        final fg = _night ? AppColors.textDarkNight : AppColors.textDark;
        return SafeArea(
          child: ListView(
            shrinkWrap: true,
            padding: const EdgeInsets.fromLTRB(18, 4, 18, 20),
            children: [
              Text(basicText('mushaf_tajweed_legend_title', lang),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      fontSize: 15, fontWeight: FontWeight.w800, color: fg)),
              const SizedBox(height: 4),
              Text(basicText('mushaf_tajweed_mode_hint', lang),
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                      fontSize: 11, color: AppColors.textMuted)),
              const SizedBox(height: 14),
              for (final c in kTajweedCategories)
                _tajweedLegendRow(c, lang, fg),
            ],
          ),
        );
      },
    );
  }

  Widget _tajweedLegendRow(TajweedCategory c, String lang, Color fg) {
    // the first rule in this category that has a curriculum lesson
    final ruleWithLesson = kTajweedRules.values.firstWhere(
      (r) => r.categoryKey == c.key && r.tier != null,
      orElse: () => kTajweedRules.values.firstWhere((r) => r.categoryKey == c.key),
    );
    final tier = ruleWithLesson.tier;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                  color: c.color(night: _night), shape: BoxShape.circle),
            ),
            const SizedBox(width: 8),
            Text(c.labelAr,
                textDirection: TextDirection.rtl,
                style: TextStyle(
                    fontSize: 13.5, fontWeight: FontWeight.w700, color: fg)),
            const Spacer(),
            if (tier != null)
              TextButton(
                style: TextButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 6),
                    minimumSize: const Size(0, 0),
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap),
                onPressed: () {
                  Navigator.pop(context);
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => TajweedTierScreen(tier: tier)));
                },
                child: Text(basicText('ql_open_lesson', lang),
                    style: const TextStyle(fontSize: 11)),
              ),
          ]),
          const SizedBox(height: 3),
          Text(c.defAr,
              textDirection: TextDirection.rtl,
              style: const TextStyle(
                  fontSize: 11.5, height: 1.6, color: AppColors.textMuted)),
        ],
      ),
    );
  }

  Future<void> _openIndex(String lang) async {
    final page = await Navigator.push<int>(
      context,
      MaterialPageRoute(
        builder: (_) => MushafIndexScreen(lang: lang, night: _night, currentPage: _current),
      ),
    );
    if (page != null) _jumpToPage(page);
  }

  Future<void> _openFavorites(String lang) async {
    final favs = await QuranReadingRepository().favoriteAyahs();
    if (!mounted) return;
    final surahName = {for (final s in quranSurahs) s.number: s.name};
    final page = await showModalBottomSheet<int>(
      context: context,
      isScrollControlled: true,
      builder: (_) => DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.7,
        builder: (context, sc) => Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(14),
              child: Text(basicText('favorites_title', lang),
                  style: const TextStyle(
                      fontSize: 15, fontWeight: FontWeight.w800)),
            ),
            if (favs.isEmpty)
              Expanded(
                child: Center(
                  child: Text(basicText('favorites_empty', lang),
                      style: const TextStyle(color: AppColors.textMuted)),
                ),
              )
            else
              Expanded(
                child: ListView.builder(
                  controller: sc,
                  itemCount: favs.length,
                  itemBuilder: (context, i) {
                    final f = favs[i];
                    return ListTile(
                      title: Text(f.text,
                          textDirection: TextDirection.rtl,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                              fontFamily: 'AmiriQuran', fontSize: 15)),
                      subtitle: Text(
                          '${surahName[f.surah] ?? f.surah} · ${f.ayah}',
                          textDirection: TextDirection.rtl),
                      onTap: () async {
                        // MushafDatabase page — NOT f.pageNumber (Tanzil).
                        final p = await _repo.pageForReference(f.surah,
                            ayah: f.ayah);
                        if (context.mounted) Navigator.pop(context, p);
                      },
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
    if (page != null) _jumpToPage(page);
  }

  Widget _buildAudioBar(String lang) {
    final ayat = _pageAyat;
    final at = (_playingAyah != null)
        ? _playingAyah!
        : (ayat.isEmpty ? null : ayat[_audioIdx.clamp(0, ayat.length - 1)]);
    final reciterName = QuranAudioProviderRegistry.reciters()
        .firstWhere((r) => r.id == _reciterId,
            orElse: () => QuranAudioProviderRegistry.reciters().first)
        .nameAr;
    return SafeArea(
      top: false,
      child: Container(
        decoration: BoxDecoration(
          color: _night ? AppColors.surfaceNight : AppColors.surface,
          border: Border(
              top: BorderSide(
                  color: _night
                      ? AppColors.dividerNight
                      : AppColors.divider)),
        ),
        padding: const EdgeInsets.fromLTRB(6, 4, 6, 4),
        child: Row(
          children: [
            IconButton(
              icon: const Icon(Icons.skip_previous_rounded),
              onPressed: _audioIdx > 0 ? () => _stepAudio(-1) : null,
            ),
            // While the ayah's audio is fetched the button turns into a
            // spinner — the wait is visible, never a silent dead button.
            ValueListenableBuilder<bool>(
              valueListenable: _audio.loading,
              builder: (context, loading, _) => loading
                  ? const SizedBox(
                      width: 48,
                      height: 48,
                      child: Padding(
                        padding: EdgeInsets.all(12),
                        child: CircularProgressIndicator(strokeWidth: 2.6, color: AppColors.primary),
                      ),
                    )
                  : IconButton.filled(
                      style: IconButton.styleFrom(backgroundColor: AppColors.primary),
                      icon: Icon((_playing && !_paused) ? Icons.pause_rounded : Icons.play_arrow_rounded),
                      onPressed: ayat.isEmpty ? null : _playPause,
                    ),
            ),
            IconButton(
              icon: const Icon(Icons.skip_next_rounded),
              onPressed:
                  _audioIdx < ayat.length - 1 ? () => _stepAudio(1) : null,
            ),
            const SizedBox(width: 4),
            Expanded(
              child: GestureDetector(
                onTap: () => _pickReciter(lang),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(reciterName,
                        textDirection: TextDirection.rtl,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w700,
                            color: _night
                                ? AppColors.textDarkNight
                                : AppColors.textDark)),
                    ValueListenableBuilder<bool>(
                      valueListenable: _audio.loading,
                      builder: (context, loading, _) => loading
                          ? Text(basicText('mushaf_audio_loading', lang),
                              textDirection: TextDirection.rtl,
                              style: const TextStyle(fontSize: 10.5, color: AppColors.primary, fontWeight: FontWeight.w700))
                          : at != null
                              ? Text(
                                  '${_surahName(at.surah)} · ${at.ayah}',
                                  textDirection: TextDirection.rtl,
                                  style: const TextStyle(fontSize: 10.5, color: AppColors.textMuted),
                                )
                              : const SizedBox.shrink(),
                    ),
                  ],
                ),
              ),
            ),
            Tooltip(
              message: basicText('mushaf_repeat_ayah', lang),
              child: InkWell(
                borderRadius: BorderRadius.circular(999),
                onTap: _cycleRepeat,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(999),
                    color: _repeat == 1 ? Colors.transparent : MushafChrome.gold.withValues(alpha: 0.18),
                    border: Border.all(color: MushafChrome.gold.withValues(alpha: 0.6)),
                  ),
                  child: Row(mainAxisSize: MainAxisSize.min, children: [
                    Icon(Icons.repeat_one_rounded, size: 16,
                        color: _night ? AppColors.textDarkNight : AppColors.textDark),
                    const SizedBox(width: 3),
                    Text(_repeat == 0 ? '∞' : '×$_repeat',
                        textDirection: TextDirection.ltr,
                        style: TextStyle(fontSize: 12, fontWeight: FontWeight.w800,
                            color: _night ? AppColors.textDarkNight : AppColors.textDark)),
                  ]),
                ),
              ),
            ),
            IconButton(
              icon: const Icon(Icons.close_rounded),
              onPressed: _toggleAudioBar,
            ),
          ],
        ),
      ),
    );
  }

  /// One «حجم الخط» choice: the label drawn at its own size, so the
  /// difference shows before it is chosen.
  Widget _sizePill(String label, double scale, bool selected, Color fg, VoidCallback onTap) => InkWell(
    borderRadius: BorderRadius.circular(12),
    onTap: onTap,
    child: DecoratedBox(
      decoration: BoxDecoration(
        color: selected ? MushafChrome.brown.withValues(alpha: 0.12) : null,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: selected ? MushafChrome.brown : MushafChrome.line(false), width: selected ? 2 : 1),
      ),
      child: SizedBox(
        height: 44,
        child: Center(
          child: MediaQuery.withNoTextScaling(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6),
                child: Text(
                  label,
                  maxLines: 1,
                  style: TextStyle(
                    fontSize: 13 * scale,
                    fontWeight: selected ? FontWeight.w800 : FontWeight.w600,
                    color: fg,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    ),
  );

  /// The slim player shown while the chrome is hidden (R5b): play/pause,
  /// the ayah being recited, how far into this page, ✕.
  Widget _miniPlayer(String lang, Color bg, Color onBg) {
    final ayat = _pageAyat;
    final idx = ayat.isEmpty ? 0 : _audioIdx.clamp(0, ayat.length - 1);
    final at = _playingAyah ?? (ayat.isEmpty ? null : ayat[idx]);
    final progress = ayat.isEmpty ? 0.0 : (idx + 1) / ayat.length;
    return Material(
      key: const ValueKey('mushaf_mini_player'),
      color: bg.withValues(alpha: 0.95),
      shape: StadiumBorder(side: BorderSide(color: MushafChrome.gold.withValues(alpha: 0.55))),
      elevation: 3,
      clipBehavior: Clip.antiAlias,
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(4, 2, 4, 0),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            ValueListenableBuilder<bool>(
              valueListenable: _audio.loading,
              builder: (context, loading, _) => loading
                  ? const SizedBox(
                      width: 40,
                      height: 40,
                      child: Padding(
                        padding: EdgeInsets.all(11),
                        child: CircularProgressIndicator(strokeWidth: 2.4, color: AppColors.primary),
                      ),
                    )
                  : IconButton(
                      visualDensity: VisualDensity.compact,
                      icon: Icon((_playing && !_paused) ? Icons.pause_rounded : Icons.play_arrow_rounded,
                          color: AppColors.primary),
                      tooltip: basicText('mushaf_audio_play_pause', lang),
                      onPressed: ayat.isEmpty ? null : _playPause,
                    ),
            ),
            if (at != null)
              Flexible(
                child: Text(
                  '${_surahName(at.surah)} — ${mushafDigits(at.ayah, lang)}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700, color: onBg),
                ),
              ),
            if (_repeat != 1)
              Padding(
                padding: const EdgeInsetsDirectional.only(start: 6),
                child: Text(_repeat == 0 ? '∞' : '×$_repeat',
                    textDirection: TextDirection.ltr,
                    style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w800, color: onBg)),
              ),
            IconButton(
              visualDensity: VisualDensity.compact,
              icon: Icon(Icons.close_rounded, size: 20, color: onBg),
              tooltip: basicText('mushaf_audio_stop', lang),
              onPressed: _toggleAudioBar,
            ),
          ]),
        ),
        SizedBox(
          width: 150,
          child: LinearProgressIndicator(
            value: progress,
            minHeight: 2.5,
            backgroundColor: MushafChrome.gold.withValues(alpha: 0.18),
            color: MushafChrome.gold,
          ),
        ),
        const SizedBox(height: 5),
      ]),
    );
  }

  String _surahName(int n) {
    for (final s in quranSurahs) {
      if (s.number == n) return s.name;
    }
    return '$n';
  }

  /// The current page's juzʼ + first surah — replaces the old static
  /// "المصحف الدلالي / ص X من 604" title (Ismail 2026-09-18: remove that
  /// label and its details, show the juzʼ/surah where the icons are).
  Future<({int? juz, int surah})?> _headerInfo(int page) async {
    final juz = await _repo.juzForPage(page);
    final bounds = await _repo.ayahBoundsForPage(page);
    if (bounds == null) return null;
    return (juz: juz, surah: bounds.firstSurah);
  }

  @override
  Widget build(BuildContext context) {
    final bg = _night ? AppColors.backgroundNight : _tones[_tone].$2;
    final onBg = _night ? AppColors.textDarkNight : AppColors.textDark;
    return ValueListenableBuilder<String>(
      valueListenable: LanguagePreferenceService.languageNotifier,
      builder: (context, lang, _) => Scaffold(
        backgroundColor: bg,
        extendBodyBehindAppBar: true,
        // The keyboard (the go-to field, search) must never shrink the
        // muṣḥaf: in the vertical view a page's height IS the screen height,
        // so a shrink re-scales every offset and a typed «٣٢٣» landed on an
        // earlier page once the keyboard closed (Ismail 2026-11-13). Sheets
        // pad themselves by viewInsets.
        resizeToAvoidBottomInset: false,
        body: Stack(
          children: [
            // The muṣḥaf always renders at full screen size — the toolbar
            // below floats OVER it as an overlay and never resizes/reflows
            // the page (Ismail 2026-09-18: "القرآن كبير بما فيه أن يصل حتى
            // خلف الـheader" — the page reaches even behind the header).
            Positioned.fill(
              child: _ready == false
                  ? Center(
                      child: Padding(
                        padding: const EdgeInsets.all(32),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(basicText('mushaf_not_ready', lang),
                                textAlign: TextAlign.center,
                                style: const TextStyle(color: AppColors.textMuted)),
                            const SizedBox(height: 12),
                            OutlinedButton.icon(
                              onPressed: () => _checkReady(forceSync: true),
                              icon: const Icon(Icons.refresh_rounded),
                              label: Text(basicText('mushaf_retry', lang)),
                            ),
                          ],
                        ),
                      ),
                    )
                  // D1: ←/→ and PgDn/PgUp turn pages, Ctrl+G opens «اذهب إلى
                  // صفحة»; the wheel turns pages in the horizontal view only
                  // (the vertical view already scrolls with it). Inert on a phone.
                  : ReadingKeys(
                      onNextPage: () => _jumpToPage(_current + 1),
                      onPreviousPage: () => _jumpToPage(_current - 1),
                      onGoToPage: () => _promptGoToPage(lang),
                      textSizeKeys: false,
                      wheelTurnsPages: !_vertical,
                      child: _desktopPageWidth(
                        PinchZoomListener(
                          onStart: _onPinchStart,
                          onUpdate: _onPinchUpdate,
                          onPinchActive: _onPinchActive,
                          child: _vertical
                              ? _continuousView(lang)
                              : _readerPageView(lang),
                        ),
                      ),
                    ),
            ),
            if (_chromeVisible)
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: SafeArea(
                  bottom: false,
                  child: Container(
                    color: bg,
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: Row(
                      children: [
                        if (widget.asHome)
                          IconButton(
                            tooltip: basicText('drawer_title', lang),
                            icon: Icon(Icons.apps_rounded, color: onBg),
                            onPressed: widget.onOpenSections,
                          )
                        else
                          IconButton(
                            icon: Icon(Icons.arrow_forward_ios_rounded, size: 18, color: onBg),
                            onPressed: () => Navigator.of(context).maybePop(),
                          ),
                        // The juzʼ / surah title opens «انتقل إلى».
                        Expanded(
                          child: InkWell(
                          borderRadius: BorderRadius.circular(10),
                          onTap: () => _promptGoToPage(lang),
                          child: FutureBuilder<({int? juz, int surah})?>(
                            key: ValueKey(_current),
                            future: _headerInfo(_current),
                            builder: (context, snap) {
                              final info = snap.data;
                              if (info == null) return const SizedBox.shrink();
                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  if (info.juz != null)
                                    Text('${basicText('juz_label', lang)} ${info.juz}',
                                        style: TextStyle(
                                            fontSize: 13,
                                            fontWeight: FontWeight.w700,
                                            color: onBg)),
                                  Text(quranSurahs[info.surah - 1].name,
                                      style: const TextStyle(
                                          fontSize: 11, color: AppColors.textMuted)),
                                ],
                              );
                            },
                          ),
                          ),
                        ),
                        // A running reading session shows its countdown;
                        // tapping it ends the session (started from the menu).
                        if (_sessionTimer != null)
                          TextButton.icon(
                            onPressed: () => _openSessionSheet(lang),
                            icon: const Icon(Icons.timer_rounded, size: 16, color: AppColors.primary),
                            label: Text(
                              '${_sessionRemaining ~/ 60}:${(_sessionRemaining % 60).toString().padLeft(2, '0')}',
                              style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.primary),
                            ),
                          ),
                        IconButton(
                          tooltip: basicText('listen_ayah_action', lang),
                          icon: Icon(_audioBar ? Icons.headphones_rounded : Icons.headphones_outlined, color: onBg),
                          onPressed: _toggleAudioBar,
                        ),
                        IconButton(
                          tooltip: basicText('mushaf_bookmark_page', lang),
                          icon: Icon(
                            _bookmarks.containsKey(_current) ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
                            color: _bookmarks.containsKey(_current)
                                ? _bookmarkColors[_bookmarks[_current]!.clamp(0, _bookmarkColors.length - 1)]
                                : onBg,
                          ),
                          onPressed: () => _bookmarkSheet(lang),
                        ),
                        IconButton(
                          tooltip: basicText('khatm_reading_plans_short', lang),
                          icon: Icon(Icons.flag_circle_outlined, color: onBg),
                          onPressed: () => _openKhatmSheet(lang),
                        ),
                        IconButton(
                          // Opens the whole reader menu, not only the index
                          // (FIX_PLAN RDR-P8).
                          tooltip: basicText('mushaf_menu_tooltip', lang),
                          icon: Icon(Icons.menu_rounded, color: onBg),
                          onPressed: () => _openMenu(lang),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            // No side tab over the page (Ismail 2026-11-13 crossed it out:
            // it covered the words) — the ☰ «كل الأقسام» button in the top
            // bar is the way into every section.
            if (_chromeVisible && (_tajweedMode || _audioBar))
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: SafeArea(
                  top: false,
                  child: Column(mainAxisSize: MainAxisSize.min, children: [
                    if (_tajweedMode) _tajweedLegendPill(lang),
                    if (_audioBar) _buildAudioBar(lang),
                  ]),
                ),
              ),
            // R5b: the chrome is hidden but the recitation goes on — a slim
            // player stays so it can be paused or closed without the bars.
            if (!_chromeVisible && _audioBar)
              Positioned(
                bottom: 14,
                left: 64,
                right: 64,
                child: SafeArea(top: false, child: Center(child: _miniPlayer(lang, bg, onBg))),
              ),
            // The active reading khatma, with a one-tap «record up to here».
            if (_chromeVisible &&
                _khatm != null &&
                !_zoomed &&
                !_autoScroll &&
                !_audioBar &&
                !_tajweedMode)
              Positioned(
                bottom: 14,
                left: 64,
                right: 64,
                child: SafeArea(
                  top: false,
                  child: Center(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: _khatmStrip(lang, bg, onBg),
                    ),
                  ),
                ),
              ),
            // Zoomed: the size and a one-tap way back to the fitted page.
            if (_autoScroll)
              Positioned(
                bottom: (_chromeVisible && (_audioBar || _tajweedMode)) ? 150 : 72,
                left: 0,
                right: 0,
                child: SafeArea(child: Center(child: _autoScrollBar(lang, bg, onBg))),
              ),
            if (_zoomed)
              Positioned(
                bottom: (_chromeVisible && (_audioBar || _tajweedMode))
                    ? 96
                    : 18,
                left: 0,
                right: 0,
                child: SafeArea(
                  child: Center(
                    child: Material(
                      color: bg.withValues(alpha: 0.92),
                      shape: StadiumBorder(
                        side: BorderSide(
                          color: MushafChrome.gold.withValues(alpha: 0.5),
                        ),
                      ),
                      elevation: 2,
                      child: InkWell(
                        customBorder: const StadiumBorder(),
                        onTap: _resetZoom,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 7,
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.zoom_out_map_rounded,
                                size: 16,
                                color: onBg,
                              ),
                              const SizedBox(width: 6),
                              Text(
                                '${(_zoom * 100).round()}%',
                                textDirection: TextDirection.ltr,
                                style: TextStyle(
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w700,
                                  color: onBg,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            // A second, always-available way to toggle the chrome — tapping
            // the empty page background does it too, but a tap can land on
            // a word and open its iʿrāb caption instead (Ismail 2026-09-19:
            // "قد يضغط على حرف... نحتاج إلى أيقونة تظهر وتخفي"). Fixed in a
            // corner so it's never lost regardless of chrome state.
            // Lifted above the listen bar / tajwīd pill when they're open —
            // it used to sit right on the bar's close button.
            AnimatedPositioned(
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeOutCubic,
              bottom: (_chromeVisible && (_audioBar || _tajweedMode)) ? (_audioBar ? 96 : 64) : 16,
              left: 16,
              child: SafeArea(
                child: Material(
                  color: bg.withValues(alpha: 0.85),
                  shape: const CircleBorder(),
                  elevation: 2,
                  child: InkWell(
                    customBorder: const CircleBorder(),
                    onTap: _toggleChrome,
                    child: Padding(
                      padding: const EdgeInsets.all(10),
                      child: Icon(
                        _chromeVisible ? Icons.unfold_less_rounded : Icons.unfold_more_rounded,
                        size: 20,
                        color: onBg,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// One mushaf page (layout loaded on demand) — shared by both view modes.
  /// The selection paints only on the page it belongs to; an ayah highlight
  /// (playing / medallion / long-press menu) is matched by `(surah, ayah)`,
  /// so it shows on every page the ayah spans.
  Widget _page(String lang, int page) {
    // Already loaded → build synchronously: a rebuild (every page change in
    // the continuous view) must never flash a spinner over a visible page.
    if (_cache.containsKey(page)) return _pageBody(lang, page, _cache[page]);
    return FutureBuilder<MushafPageLayout?>(
      future: _layout(page),
      builder: (context, snap) => snap.connectionState != ConnectionState.done
          ? const Center(child: CircularProgressIndicator())
          : _pageBody(lang, page, snap.data),
    );
  }

  Widget _pageBody(String lang, int page, MushafPageLayout? layout) {
    if (layout == null) {
      return Center(
        child: Text(
          basicText('mushaf_not_ready', lang),
          style: const TextStyle(color: AppColors.textMuted),
        ),
      );
    }
    final word = _selWord?.page == page ? _selWord : null;
    final mark = _bookmarks[page];
    final view = Container(
      color: _night ? AppColors.surfaceNight : _tones[_tone].$1,
      child: MushafPageView(
        spreadLines: true,
        layout: layout,
        selectedWord: word,
        wordCaption: word != null ? _selWordCaption : null,
        tajweed: _tajweedMode,
        selectedAyah:
            _playingAyah ??
            _menuAyah ??
            _focusAyah ??
            (_selMark == null || _selMark!.page != page
                ? null
                : (surah: _selMark!.surah, ayah: _selMark!.ayah)),
        artInk: _night ? AppColors.textDarkNight : null,
        onWordTap: _onWord,
        onAyaMarkTap: _onAyaMark,
        onAyahLongPress: (s, a, rect) => _onAyahLongPress(page, s, a, rect),
        onBackgroundTap: _toggleChrome,
      ),
    );
    if (mark == null) return view;
    // a coloured ribbon hanging from the page's top edge
    return Stack(children: [
      Positioned.fill(child: view),
      // top centre — the art's juzʼ/surah headers sit in the two corners
      Positioned(
        top: 0,
        left: 0,
        right: 0,
        // tap the ribbon itself to take the mark off this page
        child: Center(
          child: GestureDetector(
            key: ValueKey('bm_ribbon_$page'),
            behavior: HitTestBehavior.opaque,
            onTap: () => _removeBookmark(page, lang),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Icon(Icons.bookmark_rounded,
                  size: 30, color: _bookmarkColors[mark.clamp(0, _bookmarkColors.length - 1)]),
            ),
          ),
        ),
      ),
    ]);
  }

  /// «المصحف الأفقي» — one page at a time, swipe to turn. Pinched in, the
  /// page grows inside a two-axis scroll and the swipe pauses until it is
  /// back to size (a turn would otherwise fight the pan).
  Widget _readerPageView(String lang) {
    const freeze = NeverScrollableScrollPhysics();
    return PageView.builder(
      controller: _controller,
      // Page-turn direction (Ismail 2026-09-03): swipe left→right
      // advances to the next page, like turning the leaf of a
      // physical muṣḥaf held spine-right.
      reverse: false,
      physics: (_pinching || _zoomed) ? freeze : null,
      itemCount: _pageCount,
      onPageChanged: (i) {
        if (_zoomed) setState(() => _zoom = 1);
        _setCurrent(i + 1);
      },
      itemBuilder: (context, i) {
        final page = i + 1;
        final child = _page(lang, page);
        if (!_zoomed || page != _current) return child;
        return LayoutBuilder(
          builder: (context, c) => Directionality(
            // left-based offsets, so the pinch anchor math is direction-free
            textDirection: TextDirection.ltr,
            child: SingleChildScrollView(
              controller: _zvScroll,
              physics: _pinching ? freeze : null,
              child: SingleChildScrollView(
                controller: _zhScroll,
                scrollDirection: Axis.horizontal,
                physics: _pinching ? freeze : null,
                child: SizedBox(
                  width: c.maxWidth * _zoom,
                  height: c.maxHeight * _zoom,
                  child: child,
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  /// «المصحف الرأسي» — every page in one vertical scroll (Ismail's reference
  /// screenshots): scroll down and the next page follows. Each page is a
  /// fixed-height box, so page ↔ offset is exact (jumps, the current page,
  /// the pinch anchor). Pinched in, pages widen and the list also scrolls
  /// sideways — reading carries on down the pages at that size.
  /// A desktop window is wider than it is tall; stretched to its width the
  /// page grows a giant surah banner and long, thin lines (D0 finding). On
  /// desktop the page keeps a printed mushaf's proportions, centred. A phone
  /// is unchanged.
  static const _desktopPageAspect = 0.72; // width / height

  Widget _desktopPageWidth(Widget child) {
    if (!PlatformCapabilities.current.isDesktop) return child;
    return LayoutBuilder(builder: (context, c) {
      final maxW = c.maxHeight * _desktopPageAspect;
      if (!c.maxHeight.isFinite || c.maxWidth <= maxW) return child;
      return Center(child: SizedBox(width: maxW, child: child));
    });
  }

  Widget _continuousView(String lang) {
    const freeze = NeverScrollableScrollPhysics();
    return LayoutBuilder(
      builder: (context, c) {
        final safeTop = MediaQuery.paddingOf(context).top;
        final newPageH = c.maxHeight - safeTop;
        if (_vPageH > 0 && newPageH != _vPageH && !_pinching) {
          // the screen itself changed height (rotation, split screen, a
          // system bar) — keep the reader on the same page, not the same pixel
          final keep = _current;
          WidgetsBinding.instance.addPostFrameCallback((_) {
            final vc = _vScroll;
            if (!mounted || vc == null || !vc.hasClients || _vExtent <= 0) return;
            vc.jumpTo(((keep - 1) * _vExtent).clamp(0.0, vc.position.maxScrollExtent));
          });
        }
        _vPageH = newPageH;
        final pageW = c.maxWidth * _zoom;
        final pageH = _vPageH * _zoom;
        _vExtent = pageH + _pageGap;
        _vViewportW = c.maxWidth;
        _vTopPad = safeTop;
        final controller = _vScroll ??= ScrollController(
          initialScrollOffset: (_current - 1) * _vExtent,
        );
        final gapColor = _night
            ? AppColors.backgroundNight
            : Color.lerp(_tones[_tone].$2, MushafChrome.brown, 0.08)!;

        final Widget list0 = Listener(
          onPointerDown: (_) {
            if (_autoScroll && !_autoPaused) setState(() => _autoPaused = true);
          },
          child: ListView.builder(
          controller: controller,
          physics: _pinching ? freeze : null,
          itemExtent: _vExtent,
          itemCount: _pageCount,
          padding: EdgeInsets.only(
            top: _vTopPad,
            bottom: MediaQuery.paddingOf(context).bottom + 80,
          ),
          itemBuilder: (context, i) => Column(
            children: [
              SizedBox(
                width: pageW,
                height: pageH,
                child: CustomPaint(
                  foregroundPainter: _PageFramePainter(night: _night, scale: _zoom),
                  child: _page(lang, i + 1),
                ),
              ),
              Container(height: _pageGap, color: gapColor),
            ],
          ),
          ),
        );
        // Always in the tree (locked while unzoomed): wrapping the list only
        // once zoomed would re-create its scroll position mid-pinch and jump
        // to a far page.
        final list = Directionality(
          textDirection: TextDirection.ltr,
          child: SingleChildScrollView(
            controller: _hScroll,
            scrollDirection: Axis.horizontal,
            physics: (_pinching || !_zoomed) ? freeze : null,
            child: SizedBox(width: pageW, height: c.maxHeight, child: list0),
          ),
        );
        return NotificationListener<ScrollUpdateNotification>(
          onNotification: (n) {
            if (n.metrics.axis == Axis.vertical && _vExtent > 0) {
              // the page filling the upper-middle of the screen is "current"
              final y = n.metrics.pixels + c.maxHeight * 0.35 - _vTopPad;
              _setCurrent((y / _vExtent).floor().clamp(0, _pageCount - 1) + 1);
            }
            return false;
          },
          child: list,
        );
      },
    );
  }
}

/// Each page of the continuous view as a sheet of paper: a hairline gold
/// edge at the box border (the art's headers sit close to the sides, so
/// nothing is drawn inside the page). Decoration only.
class _PageFramePainter extends CustomPainter {
  final bool night;
  final double scale;
  _PageFramePainter({required this.night, required this.scale});

  @override
  void paint(Canvas canvas, Size size) {
    final c = night ? MushafChrome.gold.withValues(alpha: 0.45) : MushafChrome.brown.withValues(alpha: 0.55);
    canvas.drawRect(
        (Offset.zero & size).deflate(0.6),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.2
          ..color = c);
  }

  @override
  bool shouldRepaint(_PageFramePainter o) => o.night != night || o.scale != scale;
}
