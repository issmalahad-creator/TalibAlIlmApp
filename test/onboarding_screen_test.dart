import 'dart:io';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:talib_alilm_app/l10n/basic_translations.dart';
import 'package:talib_alilm_app/screens/onboarding_screen.dart';
import 'package:talib_alilm_app/services/language_preference_service.dart';
import 'package:talib_alilm_app/theme/app_theme.dart';

/// The welcome slides: a way back, and real flags on every platform.
void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
    LanguagePreferenceService.languageNotifier.value = 'ar';
  });

  final title = basicText('onboarding_language_title', 'ar');
  final back = basicText('qz_back', 'ar');
  final next = basicText('onboarding_next', 'ar');

  Future<void> open(WidgetTester tester) async {
    tester.view.physicalSize = const Size(360, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    // The real theme: its full-width buttons break a Row if left as they are.
    await tester.pumpWidget(
      MaterialApp(
        theme: buildAppTheme(),
        home: const Directionality(textDirection: TextDirection.rtl, child: OnboardingScreen()),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('Back returns from the slides to the language page', (tester) async {
    await open(tester);
    expect(find.text(back), findsNothing);
    await tester.tap(find.text(next));
    await tester.pumpAndSettle();
    expect(find.textContaining(title), findsNothing);
    await tester.tap(find.text(back));
    await tester.pumpAndSettle();
    expect(find.textContaining(title), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets("the phone's back button goes one slide back", (tester) async {
    await open(tester);
    await tester.tap(find.text(next));
    await tester.pumpAndSettle();
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.textContaining(title), findsOneWidget);
  });

  testWidgets('a mouse can drag back to the language page', (tester) async {
    await open(tester);
    await tester.tap(find.text(next));
    await tester.pumpAndSettle();
    // Right to left: dragging left goes back.
    await tester.drag(find.byType(PageView), const Offset(-300, 0), kind: PointerDeviceKind.mouse);
    await tester.pumpAndSettle();
    expect(find.textContaining(title), findsOneWidget);
  });

  testWidgets('every language has a bundled flag picture', (tester) async {
    await open(tester);
    final shown = <String>{};
    void collect() {
      for (final image in tester.widgetList<Image>(find.byType(Image))) {
        shown.add((image.image as AssetImage).assetName);
      }
    }

    collect();
    for (var i = 0; i < 6; i++) {
      await tester.drag(find.byType(GridView), const Offset(0, -120));
      await tester.pumpAndSettle();
      collect();
    }
    expect(shown.length, supportedLanguages.length);
    expect(shown.where((f) => !File(f).existsSync()), isEmpty);
  });
}
