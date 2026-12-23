import 'dart:io' show Platform;

import 'package:flutter/foundation.dart';

/// What the device this app runs on can do — the one place that knows
/// about platforms (docs/WINDOWS_DESKTOP_PLAN.md, D0).
///
/// Screens ask "is a compass available?" (`PlatformCapabilities.current
/// .hasCompass`), never "is this Windows?". That keeps desktop-only choices
/// out of feature code and lets a test pretend to be a desktop.
///
/// This is about the *device*, not the build flavor: `full` and `lite` stay
/// one app with no flavor branches (docs/architecture/FLAVOR_PARITY.md).
@immutable
class PlatformCapabilities {
  /// Magnetometer heading (`flutter_compass`).
  final bool hasCompass;

  /// Gyroscope-fused orientation (`flutter_rotation_sensor`).
  final bool hasRotationSensor;

  /// A camera usable for the AR qibla view (`camera`).
  final bool hasCamera;

  /// An embedded YouTube player (`youtube_player_iframe` needs a mobile
  /// webview). Without it, videos open in the browser.
  final bool hasEmbeddedYoutube;

  /// The OS speech recogniser (`speech_to_text`). Desktop uses the local
  /// sherpa-onnx engine instead, when that lands.
  final bool hasPlatformSpeech;

  /// A desktop window (mouse, keyboard, resizable) rather than a phone.
  final bool isDesktop;

  /// The OS may hold back or silence scheduled alarms to save battery
  /// (Android Doze and the phone makers' own app killers), and the student
  /// can exempt the app in system settings. Desktop has no such switch.
  final bool hasBatteryOptimization;

  const PlatformCapabilities({
    required this.hasCompass,
    required this.hasRotationSensor,
    required this.hasCamera,
    required this.hasEmbeddedYoutube,
    required this.hasPlatformSpeech,
    required this.isDesktop,
    this.hasBatteryOptimization = false,
  });

  /// A phone or tablet (Android/iOS): every sensor plugin the app uses.
  const PlatformCapabilities.mobile()
    : hasCompass = true,
      hasRotationSensor = true,
      hasCamera = true,
      hasEmbeddedYoutube = true,
      hasPlatformSpeech = true,
      isDesktop = false,
      hasBatteryOptimization = true;

  /// Windows / Linux / macOS: none of the phone-only plugins.
  const PlatformCapabilities.desktop()
    : hasCompass = false,
      hasRotationSensor = false,
      hasCamera = false,
      hasEmbeddedYoutube = false,
      hasPlatformSpeech = false,
      isDesktop = true,
      hasBatteryOptimization = false;

  static PlatformCapabilities _detect() {
    if (kIsWeb) return const PlatformCapabilities.desktop();
    if (Platform.isWindows || Platform.isLinux || Platform.isMacOS) {
      return const PlatformCapabilities.desktop();
    }
    return const PlatformCapabilities.mobile();
  }

  static PlatformCapabilities? _override;

  /// The capabilities of the running device.
  static PlatformCapabilities get current => _override ?? _detect();

  /// Tests only: pretend to run on another device. Pass null to reset.
  @visibleForTesting
  static set debugOverride(PlatformCapabilities? value) => _override = value;
}
