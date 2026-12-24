import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:talib_alilm_app/db/database_helper.dart';
import 'package:talib_alilm_app/screens/desktop/desktop_library_screen.dart';
import 'package:talib_alilm_app/screens/turath_library_screen.dart';
import 'package:talib_alilm_app/screens/turath_study_notebook_screen.dart';

/// Split view in the desktop library: a reader never gets less than its
/// minimum width, also in the smallest window with the notebook open.
void main() {
  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
    DatabaseHelper.databaseName = 'talib_desktop_split_test.db';
    SharedPreferences.setMockInitialValues({});
  });

  Future<void> open(WidgetTester tester, double width) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = Size(width, 700);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const MaterialApp(home: DesktopLibraryScreen()));
    await tester.pump();
  }

  Future<void> tap(WidgetTester tester, IconData icon) async {
    await tester.tap(find.byIcon(icon).first);
    await tester.pump();
    await tester.pump();
  }

  List<double> readerWidths(WidgetTester tester) =>
      [for (final e in find.byType(TurathLibraryScreen).evaluate()) e.size!.width];

  const split = Icons.vertical_split_outlined;
  const notebook = Icons.auto_stories_outlined;

  testWidgets('smallest window: the notebook hides one reader, closing it brings it back', (tester) async {
    await open(tester, 820);
    await tap(tester, split);
    expect(readerWidths(tester), hasLength(2));
    expect(readerWidths(tester).every((w) => w >= 320), isTrue);

    await tap(tester, notebook);
    expect(find.byType(TurathStudyNotebookScreen), findsOneWidget);
    expect(readerWidths(tester), hasLength(1));
    expect(readerWidths(tester).single, greaterThanOrEqualTo(320));

    await tap(tester, notebook);
    expect(readerWidths(tester), hasLength(2));
  });

  testWidgets('smallest window: asking for split closes the notebook', (tester) async {
    await open(tester, 820);
    await tap(tester, notebook);
    await tap(tester, split);
    expect(find.byType(TurathStudyNotebookScreen), findsNothing);
    expect(readerWidths(tester), hasLength(2));
  });

  testWidgets('wide window: two readers and the notebook together', (tester) async {
    await open(tester, 1500);
    await tap(tester, notebook);
    await tap(tester, split);
    expect(find.byType(TurathStudyNotebookScreen), findsOneWidget);
    expect(readerWidths(tester), hasLength(2));
    expect(readerWidths(tester).every((w) => w >= 320), isTrue);
  });
}
