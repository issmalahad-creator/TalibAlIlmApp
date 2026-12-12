import 'dart:async';
import 'dart:ui';

import 'package:screen_retriever/screen_retriever.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:window_manager/window_manager.dart';

import '../../l10n/basic_translations.dart';
import '../language_preference_service.dart';
import 'platform_capabilities.dart';

/// The desktop window (docs/WINDOWS_DESKTOP_PLAN.md, D1): a translated
/// title, a minimum size, and the size and position remembered between
/// runs. Does nothing on a phone.
class DesktopWindow with WindowListener {
  DesktopWindow._();
  static final DesktopWindow _instance = DesktopWindow._();

  static const _boundsKey = 'desktop_window_bounds'; // [left, top, width, height]
  static const _maximizedKey = 'desktop_window_maximized';
  static const minimumSize = Size(820, 560);

  Timer? _saveTimer;

  /// Call once from `main()` before `runApp`. A few platform-channel calls,
  /// no file or network work.
  static Future<void> init() async {
    if (!PlatformCapabilities.current.isDesktop) return;
    try {
      await windowManager.ensureInitialized();
      await windowManager.setMinimumSize(minimumSize);
      await _instance._restore();
      await _applyTitle();
      LanguagePreferenceService.languageNotifier.addListener(_applyTitle);
      windowManager.addListener(_instance);
    } catch (_) {
      // A window-manager failure must never stop the app from opening.
    }
  }

  static Future<void> _applyTitle() async {
    try {
      await windowManager.setTitle(basicText('desktop_window_title', LanguagePreferenceService.currentLanguage));
    } catch (_) {}
  }

  Future<void> _restore() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getStringList(_boundsKey);
    if (saved != null && saved.length == 4) {
      final v = saved.map(double.tryParse).toList();
      if (!v.contains(null)) {
        final rect = Rect.fromLTWH(v[0]!, v[1]!, v[2]!, v[3]!);
        if (await isRestorable(rect)) await windowManager.setBounds(rect);
      }
    }
    if (prefs.getBool(_maximizedKey) ?? false) await windowManager.maximize();
  }

  /// A saved rectangle is used only if it is at least the minimum size and
  /// still overlaps a connected screen (a removed monitor must not leave the
  /// window off-screen).
  static Future<bool> isRestorable(Rect rect) async {
    if (rect.width < minimumSize.width || rect.height < minimumSize.height) return false;
    final displays = await screenRetriever.getAllDisplays();
    return displays.any((d) {
      final origin = d.visiblePosition ?? Offset.zero;
      final size = d.visibleSize ?? d.size;
      final screen = origin & size;
      final overlap = screen.intersect(rect);
      return overlap.width >= 120 && overlap.height >= 80;
    });
  }

  void _scheduleSave() {
    _saveTimer?.cancel();
    _saveTimer = Timer(const Duration(milliseconds: 600), _save);
  }

  Future<void> _save() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final maximized = await windowManager.isMaximized();
      await prefs.setBool(_maximizedKey, maximized);
      if (maximized) return; // keep the last normal size for un-maximizing
      final b = await windowManager.getBounds();
      await prefs.setStringList(_boundsKey, [b.left, b.top, b.width, b.height].map((x) => x.toStringAsFixed(0)).toList());
    } catch (_) {}
  }

  @override
  void onWindowResized() => _scheduleSave();
  @override
  void onWindowMoved() => _scheduleSave();
  @override
  void onWindowMaximize() => _scheduleSave();
  @override
  void onWindowUnmaximize() => _scheduleSave();
}
