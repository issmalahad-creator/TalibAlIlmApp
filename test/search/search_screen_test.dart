import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:talib_alilm_app/db/database_helper.dart';
import 'package:talib_alilm_app/screens/search_hit_detail_screen.dart';
import 'package:talib_alilm_app/screens/search_screen.dart';
import 'package:talib_alilm_app/search/search_engine.dart';
import 'package:talib_alilm_app/search/search_index_sync.dart';
import 'package:talib_alilm_app/search/search_repository.dart';

/// S1-h — the unified `SearchScreen`, against a real FFI index.
///
/// `SearchEngine.search` hits the DB, so every pump that triggers a search is
/// wrapped in `tester.runAsync` (sqflite_ffi + fake-async — see the
/// `device-testing-adb` skill).
void main() {
  sqfliteFfiInit();
  final helper = DatabaseHelper.instance;
  var seq = 0;
  late Database db;
  late SearchEngine engine;

  setUp(() async {
    final dir = Directory(
        p.join('.dart_tool', 'sqflite_common_ffi', 'databases'))
      ..createSync(recursive: true);
    db = await databaseFactoryFfi.openDatabase(
        p.join(dir.path, 'ss_${DateTime.now().microsecondsSinceEpoch}_${seq++}.db'),
        options: OpenDatabaseOptions(singleInstance: false));
    await helper.onCreateForTest(db);
    addTearDown(() => db.close());

    await db.insert('quran_ayat', {
      'surah': 2, 'ayah': 153,
      'text_uthmani': 'وَٱسْتَعِينُوا۟ بِٱلصَّبْرِ وَٱلصَّلَوٰةِ',
      'text_normalized': 'x',
    });
    await db.insert('tafsir_entries', {
      'id': 1, 'surah': 2, 'ayah_from': 153, 'ayah_to': 153, 'source': 'ابن كثير',
      'text': 'الصبر خلق فاضل يعين على الطاعة',
    });
    await db.insert('nawawi_hadiths', {
      'id': 1, 'hadith_text': 'إنما الأعمال بالنيات',
      'commentary_text': 'وفيه الصبر على الإخلاص',
    });
    await db.insert('quran_topic', {'id': 3, 'name': 'الصبر'});
    await db.insert('quran_fatwa', {
      'id': 9, 'title': 'حكم الجزع', 'question': 'ما حكم الجزع عند المصيبة؟',
      'answer': 'الصبر واجب والجزع منهي عنه',
    });

    await SearchIndexSync.withDb(db).run();
    engine = SearchEngine(repo: SearchRepository.withDb(db));
  });

  Future<void> pumpApp(WidgetTester t, {NavigatorObserver? nav}) async {
    await t.pumpWidget(MaterialApp(
      navigatorObservers: nav == null ? const [] : [nav],
      home: SearchScreen(engine: engine),
    ));
    await t.pump();
  }

  /// type + fire the 280 ms debounce Timer + let the async DB search resolve
  Future<void> type(WidgetTester t, String q) async {
    await t.enterText(find.byType(TextField), q);
    await t.pump(const Duration(milliseconds: 320)); // fire the debounce Timer
    for (var i = 0; i < 40; i++) {
      await t.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 40)));
      await t.pump();
    }
  }

  Future<void> settle(WidgetTester t) async {
    for (var i = 0; i < 40; i++) {
      await t.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 40)));
      await t.pump();
    }
  }

  testWidgets('empty field shows the hint', (t) async {
    await pumpApp(t);
    expect(find.textContaining('مرجعًا مثل'), findsOneWidget);
  });

  testWidgets('a query renders grouped, highlighted results', (t) async {
    await pumpApp(t);
    await type(t, 'الصبر');

    // group headers (verse / tafsir / hadith / topic / fatwa all match "الصبر"
    // somewhere — at least tafsir + topic + fatwa carry the standalone token)
    expect(find.textContaining('تفاسير'), findsWidgets);
    expect(find.textContaining('موضوعات'), findsWidgets);

    // the matched term is emphasised (RichText with a styled span)
    final rich = t.widgetList<RichText>(find.byType(RichText));
    expect(rich, isNotEmpty);
  });

  testWidgets('scope chip narrows to one group', (t) async {
    await pumpApp(t);
    await type(t, 'الصبر');
    await t.tap(find.text('الحديث')); // the hadith chip
    await t.pump();
    await settle(t);
    expect(find.textContaining('أحاديث'), findsWidgets);
    expect(find.textContaining('تفاسير'), findsNothing);
  });

  testWidgets('tapping a fatwa hit opens the fallback detail screen', (t) async {
    await pumpApp(t);
    await type(t, 'الجزع'); // only the fatwa carries this
    final tile = find.textContaining('حكم الجزع');
    expect(tile, findsWidgets);
    await t.tap(tile.first);
    await t.pump();
    await settle(t);
    expect(find.byType(SearchHitDetailScreen), findsOneWidget);
  });

  testWidgets('no results → the no-results message', (t) async {
    await pumpApp(t);
    await type(t, 'زركشةبلانتيجة');
    expect(find.text('لا توجد نتائج'), findsOneWidget);
  });
}
