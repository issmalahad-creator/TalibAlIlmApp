import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:talib_alilm_app/db/database_helper.dart';
import 'package:talib_alilm_app/models/goal.dart';
import 'package:talib_alilm_app/repositories/goal_repository.dart';
import 'package:talib_alilm_app/screens/goals_screen.dart';
import 'package:talib_alilm_app/utils/month.dart';
import 'package:talib_alilm_app/models/ayah_study_entry.dart';
import 'package:talib_alilm_app/repositories/ayah_study_repository.dart';
import 'package:talib_alilm_app/screens/ayah_notebook_screen.dart';
import 'package:talib_alilm_app/widgets/delete_confirm.dart';

/// FIX_PLAN step 4 (LRN-P3, HFZ-P3): one confirm-and-undo pattern.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  Widget host(void Function(BuildContext) onPressed) => MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (context) => Center(
              child: TextButton(onPressed: () => onPressed(context), child: const Text('go')),
            ),
          ),
        ),
      );

  group('showUndoSnackBar', () {
    testWidgets('pressing «تراجع» keeps the item', (tester) async {
      bool? result;
      await tester.pumpWidget(host((c) async => result = await showUndoSnackBar(c, message: 'حُذف')));
      await tester.tap(find.text('go'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('تراجع'));
      await tester.pumpAndSettle();
      expect(result, isFalse);
    });

    testWidgets('closing on its own lets the delete go ahead', (tester) async {
      bool? result;
      await tester.pumpWidget(host((c) async => result = await showUndoSnackBar(c, message: 'حُذف')));
      await tester.tap(find.text('go'));
      await tester.pumpAndSettle();
      expect(find.text('حُذف'), findsOneWidget);
      await tester.pump(const Duration(seconds: 6));
      await tester.pumpAndSettle();
      expect(result, isTrue);
    });
  });

  group('confirmDeleteDialog', () {
    testWidgets('Cancel means no', (tester) async {
      bool? result;
      await tester.pumpWidget(host((c) async => result = await confirmDeleteDialog(c, title: 'T', body: 'B')));
      await tester.tap(find.text('go'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('إلغاء'));
      await tester.pumpAndSettle();
      expect(result, isFalse);
    });

    testWidgets('Delete means yes', (tester) async {
      bool? result;
      await tester.pumpWidget(host((c) async => result = await confirmDeleteDialog(c, title: 'T', body: 'B')));
      await tester.tap(find.text('go'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('حذف'));
      await tester.pumpAndSettle();
      expect(result, isTrue);
    });
  });

  group('notebook entry delete', () {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;

    setUpAll(() async {
      DatabaseHelper.databaseName = 'talib_delete_confirm_test.db';
      final f = File(join('.dart_tool', 'sqflite_common_ffi', 'databases', DatabaseHelper.databaseName));
      if (f.existsSync()) f.deleteSync();
      await AyahStudyRepository()
          .addEntry(1, 2, const AyahStudyEntryInput(body: 'مدخل أكتبه بنفسي', entryType: AyahEntryTypes.personal));
      await GoalRepository().add(Goal(title: 'هدف للتجربة', target: 10, month: currentMonth()));
    });

    testWidgets('«حذف» hides the entry, «تراجع» brings it back from the database', (tester) async {
      await tester.pumpWidget(const MaterialApp(home: AyahNotebookScreen(surah: 1, ayah: 2)));
      await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 400)));
      await tester.pump();
      expect(find.text('مدخل أكتبه بنفسي'), findsOneWidget);

      await tester.tap(find.byIcon(Icons.more_vert_rounded).first);
      await tester.pumpAndSettle();
      await tester.tap(find.text('حذف').last);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.text('مدخل أكتبه بنفسي'), findsNothing);
      expect(find.text('حُذف المدخل'), findsOneWidget);

      await tester.tap(find.text('تراجع'));
      // The SnackBar's exit animation starts on the next frame and only then
      // runs its 250 ms; the reload after it reads the real database.
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));
      for (var i = 0; i < 10 && find.text('مدخل أكتبه بنفسي').evaluate().isEmpty; i++) {
        await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 200)));
        await tester.pump(const Duration(milliseconds: 100));
      }
      expect(find.text('مدخل أكتبه بنفسي'), findsOneWidget);
      final still = await tester.runAsync(() => AyahStudyRepository().entriesForAyah(1, 2));
      expect(still, hasLength(1));
    
    testWidgets('a swiped goal comes back with «تراجع» (STR-P6)', (tester) async {
      await tester.pumpWidget(const MaterialApp(home: GoalsScreen()));
      for (var i = 0; i < 10 && find.text('هدف للتجربة').evaluate().isEmpty; i++) {
        await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 150)));
        await tester.pump(const Duration(milliseconds: 100));
      }
      expect(find.text('هدف للتجربة'), findsOneWidget);

      await tester.drag(find.text('هدف للتجربة'), const Offset(-600, 0));
      await tester.pumpAndSettle();
      expect(find.text('هدف للتجربة'), findsNothing);
      expect(find.text('حُذف الهدف'), findsOneWidget);

      await tester.tap(find.text('تراجع'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));
      for (var i = 0; i < 10 && find.text('هدف للتجربة').evaluate().isEmpty; i++) {
        await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 200)));
        await tester.pump(const Duration(milliseconds: 100));
      }
      expect(find.text('هدف للتجربة'), findsOneWidget);
      final goals = await tester.runAsync(() => GoalRepository().forMonth(currentMonth()));
      expect(goals!.where((g) => g.title == 'هدف للتجربة'), hasLength(1));
    });
});
  });
}
