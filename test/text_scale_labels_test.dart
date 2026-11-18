import 'package:flutter_test/flutter_test.dart';
import 'package:talib_alilm_app/services/text_scale_preference_service.dart';

/// «حجم الخط» (KHATM grain 7): the size names follow the UI language —
/// they were fixed Arabic strings in every language before.
void main() {
  test('every preset has a name in Arabic and English', () {
    const ar = ['صغير', 'عادي', 'كبير', 'أكبر'];
    const en = ['Small', 'Normal', 'Large', 'Larger'];
    for (var i = 0; i < TextScalePreferenceService.presets.length; i++) {
      final s = TextScalePreferenceService.presets[i];
      expect(TextScalePreferenceService.label(s, 'ar'), ar[i]);
      expect(TextScalePreferenceService.label(s, 'en'), en[i]);
    }
  });

  test('every preset is named in all 13 languages (no key leaks through)', () {
    const langs = ['ar', 'en', 'am', 'fr', 'sw', 'ur', 'tr', 'id', 'bn', 'ha', 'so', 'fa', 'ms'];
    for (final l in langs) {
      for (final s in TextScalePreferenceService.presets) {
        final name = TextScalePreferenceService.label(s, l);
        expect(name, isNot(startsWith('ts_')), reason: '$l $s');
        expect(name.trim(), isNotEmpty);
      }
    }
  });

  test('a scale that is not a preset shows as a percentage', () {
    expect(TextScalePreferenceService.label(1.5, 'en'), '150%');
  });
}
