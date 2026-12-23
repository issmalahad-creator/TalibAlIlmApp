import 'package:flutter/services.dart';

import 'platform/platform_capabilities.dart';

/// Whether the phone's battery saver may silence the adhan, and a way to
/// open the system screen that exempts the app.
///
/// Prayer apps' most common complaint is an adhan that comes late or never
/// on Android: Doze and the phone makers' own app killers (Tecno, Infinix,
/// Xiaomi, Oppo, Samsung…) hold back alarms even when exact alarms are
/// allowed. The app can't change that itself, and it does not ask for the
/// `REQUEST_IGNORE_BATTERY_OPTIMIZATIONS` permission (a Play policy flag):
/// it only reads the state and opens the settings list for the student.
///
/// On desktop there is nothing to fix, so every call answers "fine".
class BatteryOptimizationService {
  BatteryOptimizationService({PlatformCapabilities? capabilities, MethodChannel? channel})
      : _capabilities = capabilities ?? PlatformCapabilities.current,
        _channel = channel ?? const MethodChannel('talib_alilm/power');

  final PlatformCapabilities _capabilities;
  final MethodChannel _channel;

  /// True when this device has a battery saver that can hold back alarms.
  bool get applies => _capabilities.hasBatteryOptimization;

  /// True when the app is exempt (or the question doesn't apply). A
  /// platform error counts as exempt: better no warning than a false one.
  Future<bool> isExempt() async {
    if (!applies) return true;
    try {
      return await _channel.invokeMethod<bool>('isIgnoringBatteryOptimizations') ?? true;
    } on PlatformException {
      return true;
    } on MissingPluginException {
      return true;
    }
  }

  /// The phone maker in lower case ("tecno", "xiaomi"…), or '' if unknown.
  /// Some makers add a second "auto-start" switch the student also needs.
  Future<String> manufacturer() async {
    if (!applies) return '';
    try {
      return (await _channel.invokeMethod<String>('manufacturer') ?? '').toLowerCase();
    } on PlatformException {
      return '';
    } on MissingPluginException {
      return '';
    }
  }

  /// Makers whose phones are known to kill background alarms beyond stock
  /// Android's Doze, and that add their own auto-start / background switch.
  static const aggressiveMakers = {
    'tecno', 'infinix', 'itel', 'xiaomi', 'redmi', 'poco', 'oppo', 'realme',
    'vivo', 'huawei', 'honor', 'oneplus', 'samsung', 'meizu', 'asus',
  };

  bool needsMakerTip(String maker) => aggressiveMakers.contains(maker);

  /// Opens the system "battery optimization" list (or, where a phone
  /// lacks it, the app's own settings page). Returns false if neither
  /// opened.
  Future<bool> openSettings() async {
    if (!applies) return false;
    try {
      return await _channel.invokeMethod<bool>('openBatteryOptimizationSettings') ?? false;
    } on PlatformException {
      return false;
    } on MissingPluginException {
      return false;
    }
  }
}
