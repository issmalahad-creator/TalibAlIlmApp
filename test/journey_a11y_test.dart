import 'dart:io';
import 'dart:ui' show Tristate;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:talib_alilm_app/db/database_helper.dart';
import 'package:talib_alilm_app/screens/onboarding_screen.dart';
import 'package:talib_alilm_app/screens/tasbih_screen.dart';

/// Names the Windows one-person run (2026-12-19) could not read through
/// UI Automation. Screen readers on Android hear the same names.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  sqfliteFfiInit();
  databaseFactory = databaseFactoryFfi;

  setUpAll(() {
    DatabaseHelper.databaseName = 'talib_journey_a11y_test.db';
    final f = File(join('.dart_tool', 'sqflite_common_ffi', 'databases', DatabaseHelper.databaseName));
    if (f.existsSync()) f.deleteSync();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMethodCallHandler(
        const MethodChannel('plugins.flutter.io/shared_preferences'), (call) async => <String, Object>{});
  });

  testWidgets('a language card is named by its language alone, and marked selected', (tester) async {
    final handle = tester.ensureSemantics();
    await tester.pumpWidget(const MaterialApp(home: OnboardingScreen(reviewMode: true)));
    await tester.pump(const Duration(milliseconds: 300));
    final arabic = find.bySemanticsLabel('العربية');
    expect(arabic, findsOneWidget);
    expect(tester.getSemantics(arabic).flagsCollection.isSelected, Tristate.isTrue);
    handle.dispose();
  });

  testWidgets('the tasbih count reads as one live name, like "0 من 33"', (tester) async {
    final handle = tester.ensureSemantics();
    await tester.runAsync(() async {
      await tester.pumpWidget(const MaterialApp(home: TasbihScreen()));
      await Future<void>.delayed(const Duration(seconds: 2));
    });
    await tester.pump(const Duration(milliseconds: 500));
    // The tap-anywhere area merges its texts into one node; the count is
    // now one line in it ("0 من 33") instead of "0" and "من 33" apart.
    final count = find.bySemanticsLabel(RegExp(r'(^|\n)0 من 33(\n|$)'));
    expect(count, findsOneWidget);
    expect(tester.getSemantics(count).flagsCollection.isLiveRegion, isTrue);
    handle.dispose();
    await tester.pumpWidget(const SizedBox());
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 300)));
  });
}
