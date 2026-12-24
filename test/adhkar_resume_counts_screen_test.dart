import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:talib_alilm_app/db/database_helper.dart';
import 'package:talib_alilm_app/repositories/adhkar_repository.dart';
import 'package:talib_alilm_app/screens/adhkar_category_screen.dart';

/// Leaving a chapter half-way and coming back, on the real screen: what was
/// counted stays, what was swiped past still has to be said.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  sqfliteFfiInit();
  databaseFactory = databaseFactoryFfi;

  testWidgets('a dhikr that was only swiped past does not count as done', (tester) async {
    DatabaseHelper.databaseName = 'talib_adhkar_resume_counts_test.db';
    final f = File(p.join('.dart_tool', 'sqflite_common_ffi', 'databases', DatabaseHelper.databaseName));
    if (f.existsSync()) f.deleteSync();
    SharedPreferences.setMockInitialValues({});
    final repo = AdhkarRepository();

    Future<void> settle() async {
      for (var i = 0; i < 12; i++) {
        await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 20)));
        await tester.pump(const Duration(milliseconds: 100));
      }
    }

    late AdhkarCategory category;
    late List<AdhkarItem> items;
    await tester.runAsync(() async {
      final db = await DatabaseHelper.instance.database;
      final id = await db.insert('adhkar_categories', {'category_order': 1, 'title': 'باب الفحص'});
      for (var i = 1; i <= 3; i++) {
        await db.insert('adhkar_items', {'category_id': id, 'item_order': i, 'text': 'ذكر رقم $i', 'repeat_count': 1});
      }
      category = (await repo.allCategories()).singleWhere((c) => c.id == id);
      items = await repo.itemsFor(id);
    });

    Future<void> open() async {
      await tester.pumpWidget(MaterialApp(
        home: Directionality(
          textDirection: TextDirection.rtl,
          child: AdhkarCategoryScreen(key: UniqueKey(), category: category),
        ),
      ));
      await settle();
    }

    Future<void> goTo(int page) async {
      tester.widget<PageView>(find.byType(PageView)).controller!.jumpToPage(page);
      await settle();
    }

    Future<void> count(int item) async {
      await tester.tap(find.text(items[item].text).first);
      await settle();
    }

    Future<bool> done() async => (await tester.runAsync(() => repo.isCompletedToday(category.id)))!;

    await open();
    await count(0);
    await goTo(2); // the second one is swiped past
    await tester.pumpWidget(const SizedBox());

    await open();
    await goTo(2);
    await count(2);
    expect(await done(), isFalse, reason: 'the second was never said');
    await goTo(1);
    await count(1);
    expect(await done(), isTrue, reason: 'the first was counted before the break');
    await tester.pumpWidget(const SizedBox());
  });
}
