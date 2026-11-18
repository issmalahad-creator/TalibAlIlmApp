import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../l10n/basic_translations.dart';
import 'language_preference_service.dart';

/// App-wide text-size preference — 100_IDEAS_FOR_IMPROVEMENT.md #6, useful
/// for older users. `ValueNotifier` (not the static-cache-only pattern
/// `LanguagePreferenceService`/`CalendarPreferenceService` use) since this
/// one needs to rebuild the whole `MaterialApp` live when changed, not just
/// be read once per screen build.
class TextScalePreferenceService {
  static const _prefsKey = 'app_text_scale';
  static const defaultScale = 1.0;

  /// Presets, not a free slider — a slider invites false precision for
  /// something that only needs "a bit bigger"/"a bit smaller".
  static const presets = [0.85, 1.0, 1.15, 1.3];
  static const _labelKeys = ['ts_small', 'ts_normal', 'ts_large', 'ts_larger'];

  /// The preset's name in the UI language («صغير / Small …»).
  static String label(double scale, [String? lang]) {
    final i = presets.indexOf(scale);
    if (i < 0) return '${(scale * 100).round()}%';
    return basicText(_labelKeys[i], lang ?? LanguagePreferenceService.currentLanguage);
  }

  static final ValueNotifier<double> scaleNotifier = ValueNotifier(defaultScale);

  static Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    scaleNotifier.value = prefs.getDouble(_prefsKey) ?? defaultScale;
  }

  static Future<void> setScale(double scale) async {
    scaleNotifier.value = scale;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble(_prefsKey, scale);
  }
}
