import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:talib_alilm_app/screens/asma_husna_screen.dart';
import 'package:talib_alilm_app/screens/ruqya_screen.dart';
import 'package:talib_alilm_app/theme/app_theme.dart';

// The click-checker smoke test (PR #21) found that Ruqya and the Names of
// Allah raised "ListTile background color or ink splashes may be invisible":
// their cards were coloured Containers holding ExpansionTiles. The cards are
// now Materials, so both screens open and expand with no Flutter error.
Future<void> _openAndExpand(WidgetTester tester, Widget screen) async {
  tester.view.physicalSize = const Size(540, 960);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(MaterialApp(
    theme: buildAppTheme(),
    home: Directionality(textDirection: TextDirection.rtl, child: screen),
  ));
  for (var i = 0; i < 10 && find.byType(ExpansionTile).evaluate().isEmpty; i++) {
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 150)));
    await tester.pump(const Duration(milliseconds: 200));
  }
  expect(find.byType(ExpansionTile), findsWidgets);
  expect(tester.takeException(), isNull);

  // Open the first inner tile (a name, or a fold inside a ruqya card).
  final tiles = find.byType(ExpansionTile);
  final inner = tiles.evaluate().length > 1 ? tiles.at(1) : tiles.first;
  await tester.ensureVisible(inner);
  await tester.pumpAndSettle();
  await tester.tap(find.descendant(of: inner, matching: find.byType(ListTile)).first);
  await tester.pumpAndSettle();
  expect(tester.takeException(), isNull);
}

void main() {
  testWidgets('Ruqya cards hold their folds without a ListTile Material error', (tester) async {
    await _openAndExpand(tester, const RuqyaScreen());
  });

  testWidgets('Names of Allah cards expand without a ListTile Material error', (tester) async {
    await _openAndExpand(tester, const AsmaHusnaScreen());
  });
}
