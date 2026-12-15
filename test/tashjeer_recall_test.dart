import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:talib_alilm_app/db/database_helper.dart';
import 'package:talib_alilm_app/models/tashjeer.dart';
import 'package:talib_alilm_app/repositories/knowledge_review_repository.dart';
import 'package:talib_alilm_app/services/knowledge/tashjeer_recall.dart';
import 'package:talib_alilm_app/services/usul/usul_rebuild.dart';

/// «أعد بناء الشجرة» for the mushajjarat: the usul tree's recall cards,
/// generalised — one card per node with children, the matn's own edge word
/// in the prompt, ids stable and unique across every tree, filed in the
/// shared station engine.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  sqfliteFfiInit();
  databaseFactory = databaseFactoryFfi;

  TashjeerTree tree(String id) =>
      TashjeerTree.fromJson(jsonDecode(File('assets/knowledge_trees/tashjeer_$id.json').readAsStringSync()) as Map<String, dynamic>);

  setUpAll(() {
    DatabaseHelper.databaseName = 'talib_tashjeer_recall_test.db';
    final f = File(join('.dart_tool', 'sqflite_common_ffi', 'databases', DatabaseHelper.databaseName));
    if (f.existsSync()) {
      try {
        f.deleteSync();
      } catch (_) {}
    }
  });

  test('one card per parent, named in the matn’s own words', () {
    final n = tree('nukhba');
    final groups = tashjeerRecallGroups(n);
    expect(groups.length, n.byId.values.where((x) => x.children.isNotEmpty).length);
    expect(groups.first.prompt, 'أقسام نخبة الفكر');
    expect(groups.first.children.length, 6);
    final turuq = groups.firstWhere((g) => g.parent.id == 'turuq');
    expect(turuq.prompt, 'أقسام الخبر باعتبار عدد طرقه');
    expect(turuq.children.map((c) => c.title), ['المتواتر', 'المشهور', 'العزيز', 'الغريب']);
    // A branch alone: its own cards only.
    final tan = tashjeerRecallGroups(n, from: n.byId['tan']);
    expect(tan.first.parent.id, 'tan');
    expect(tan.map((g) => g.parent.id), containsAll(['tan', 'mukhalafa', 'jahala']));
  });

  test('ids are stable and never collide — across all four trees and the usul tree', () {
    final ids = <int>{};
    var count = 0;
    for (final id in ['nukhba', 'wasitiyya', 'waraqat', 'ajurrumiyya']) {
      for (final g in tashjeerRecallGroups(tree(id))) {
        ids.add(g.itemId);
        count++;
        expect(g.itemId, inInclusiveRange(0, 0x7FFFFFFF));
      }
    }
    expect(ids.length, count);
    expect(tashjeerItemId('nukhba', 'turuq'), tashjeerItemId('nukhba', 'turuq'));
    expect(tashjeerItemId('nukhba', 'turuq'), isNot(usulItemId('concept:usul:turuq')));
  });

  test('a rated card joins «مراجعتك اليوم» under its own type', () async {
    final g = tashjeerRecallGroups(tree('waraqat')).first;
    final review = KnowledgeReviewRepository();
    expect(await review.isUnderReview(tashjeerReviewType, g.itemId), isFalse);
    await review.startReviewing(tashjeerReviewType, g.itemId);
    expect(await review.isUnderReview(tashjeerReviewType, g.itemId), isTrue);
    final all = await review.dueTodayAll();
    expect(all.keys, contains(tashjeerReviewType));
    final db = await DatabaseHelper.instance.database;
    final rows = Sqflite.firstIntValue(
      await db.rawQuery('SELECT COUNT(*) FROM knowledge_review_progress WHERE item_type = ?', [tashjeerReviewType]),
    );
    expect(rows, 1);
  });
}
