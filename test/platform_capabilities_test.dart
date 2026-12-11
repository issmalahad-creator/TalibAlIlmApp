import 'package:flutter_test/flutter_test.dart';
import 'package:talib_alilm_app/services/platform/platform_capabilities.dart';

/// D0 (docs/WINDOWS_DESKTOP_PLAN.md): every phone-only plugin is behind one
/// capability flag, and desktop has none of them.
void main() {
  tearDown(() => PlatformCapabilities.debugOverride = null);

  test('desktop has none of the phone-only plugins', () {
    const d = PlatformCapabilities.desktop();
    expect(d.isDesktop, isTrue);
    expect(d.hasCompass, isFalse);
    expect(d.hasRotationSensor, isFalse);
    expect(d.hasCamera, isFalse);
    expect(d.hasEmbeddedYoutube, isFalse);
    expect(d.hasPlatformSpeech, isFalse);
  });

  test('mobile has all of them', () {
    const m = PlatformCapabilities.mobile();
    expect(m.isDesktop, isFalse);
    expect(m.hasCompass && m.hasRotationSensor && m.hasCamera && m.hasEmbeddedYoutube && m.hasPlatformSpeech, isTrue);
  });

  test('a test can pretend to be a desktop', () {
    PlatformCapabilities.debugOverride = const PlatformCapabilities.desktop();
    expect(PlatformCapabilities.current.isDesktop, isTrue);
    PlatformCapabilities.debugOverride = null;
    expect(PlatformCapabilities.current, isNotNull);
  });
}
