import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:talib_alilm_app/services/battery_optimization_service.dart';
import 'package:talib_alilm_app/services/platform/platform_capabilities.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const channel = MethodChannel('talib_alilm/power');
  final messenger = TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;

  tearDown(() => messenger.setMockMethodCallHandler(channel, null));

  test('desktop: nothing to fix, no platform call', () async {
    var called = false;
    messenger.setMockMethodCallHandler(channel, (_) async {
      called = true;
      return false;
    });
    final s = BatteryOptimizationService(capabilities: const PlatformCapabilities.desktop());
    expect(s.applies, isFalse);
    expect(await s.isExempt(), isTrue);
    expect(await s.openSettings(), isFalse);
    expect(called, isFalse);
  });

  test('phone: reads the real state and the maker', () async {
    messenger.setMockMethodCallHandler(channel, (call) async => switch (call.method) {
          'isIgnoringBatteryOptimizations' => false,
          'manufacturer' => 'TECNO',
          'openBatteryOptimizationSettings' => true,
          _ => null,
        });
    final s = BatteryOptimizationService(capabilities: const PlatformCapabilities.mobile());
    expect(s.applies, isTrue);
    expect(await s.isExempt(), isFalse);
    final maker = await s.manufacturer();
    expect(maker, 'tecno');
    expect(s.needsMakerTip(maker), isTrue);
    expect(await s.openSettings(), isTrue);
  });

  test('phone with an older build (no channel): treated as fine, no false alarm', () async {
    final s = BatteryOptimizationService(capabilities: const PlatformCapabilities.mobile());
    expect(await s.isExempt(), isTrue);
    expect(await s.manufacturer(), '');
  });
}
