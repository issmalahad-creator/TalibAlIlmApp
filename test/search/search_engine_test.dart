import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:talib_alilm_app/db/database_helper.dart';
import 'package:talib_alilm_app/search/search_doc.dart';
import 'package:talib_alilm_app/search/search_engine.dart';
import 'package:talib_alilm_app/search/search_index_sync.dart';
import 'package:talib_alilm_app/search/search_kind.dart';
import 'package:talib_alilm_app/search/search_repository.dart';
import 'package:talib_alilm_app/search/search_types.dart';

/// S1-f — `SearchEngine` end to end against a real FFI index.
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
        p.join(dir.path, 'se_${DateTime.now().microsecondsSinceEpoch}_${seq++}.db'),
        options: OpenDatabaseOptions(singleInstance: false));
    await helper.onCreateForTest(db);
    addTearDown(() => db.close());

    await db.insert('quran_ayat', {
      'surah': 2, 'ayah': 153,
      'text_uthmani': 'يَٰٓأَيُّهَا ٱلَّذِينَ ءَامَنُوا۟ ٱسْتَعِينُوا۟ '
          'بِٱلصَّبْرِ وَٱلصَّلَوٰةِ إِنَّ ٱللَّهَ مَعَ ٱلصَّٰبِرِينَ',
      'text_normalized': 'x',
    });
    await db.insert('quran_ayat', {
      'surah': 2, 'ayah': 45,
      'text_uthmani': 'وَٱسْتَعِينُوا۟ بِٱلصَّبْرِ وَٱلصَّلَوٰةِ ۚ '
          'وَإِنَّهَا لَكَبِيرَةٌ',
      'text_normalized': 'x',
    });
    await db.insert('tafsir_entries', {
      'id': 1, 'surah': 2, 'ayah_from': 153, 'ayah_to': 153,
      'source': 'ابن كثير',
      'text': 'يأمر تعالى عباده المؤمنين بالاستعانة على أمورهم بالصبر '
          'والصلاة . الصبر خلق فاضل يعين العبد على طاعة ربه',
    });
    await db.insert('nawawi_hadiths', {
      'id': 1,
      'hadith_text': 'إنما الأعمال بالنيات وإنما لكل امرئ ما نوى',
      'commentary_text': 'قاعدة عظيمة في الإخلاص . ومن ذلك الصبر على الطاعة '
          'وترك المعصية',
    });
    await db.insert('quran_topic', {'id': 3, 'name': 'الصبر'});

    await SearchIndexSync.withDb(db).run();
    engine = SearchEngine(repo: SearchRepository.withDb(db));
  });

  Future<SearchResults> run(String q, {Set<SearchKind>? kinds}) =>
      engine.search(SearchQuery(q, kinds: kinds));

  test('free text "بالصبر" → grouped hits across kinds, diacritic-insensitive',
      () async {
    final r = await run('بالصبر');
    expect(r.plan.intent, QueryIntent.freeText);
    expect(r.isEmpty, isFalse);
    final kinds = r.groups.map((g) => g.kind).toSet();
    expect(kinds, containsAll(<SearchKind>[SearchKind.ayah, SearchKind.tafsir]));
    // groups come in SearchKind declaration order → ayah before tafsir
    expect(r.groups.first.kind, SearchKind.ayah);
    // every ayah hit actually mentions the term
    final ayahGroup = r.groups.firstWhere((g) => g.kind == SearchKind.ayah);
    expect(ayahGroup.hits, isNotEmpty);
    expect(ayahGroup.hits.first.docKey, anyOf('ayah:2:153', 'ayah:2:45'));
  });

  test('standalone "الصبر" hits tafsir + hadith + topic (not the ayat)',
      () async {
    final r = await run('الصبر');
    final byKind = {for (final g in r.groups) g.kind: g};
    expect(byKind.keys, containsAll(<SearchKind>[
      SearchKind.tafsir, SearchKind.hadith, SearchKind.topic,
    ]));
  });

  test('kinds filter is honoured', () async {
    final r = await run('الصبر', kinds: {SearchKind.hadith});
    expect(r.groups.map((g) => g.kind).toSet(), {SearchKind.hadith});
  });

  test('reference intent → one direct hit, no ranking', () async {
    final r = await run('2:153');
    expect(r.plan.intent, QueryIntent.reference);
    expect(r.groups, hasLength(1));
    expect(r.groups.single.hits.single.docKey, 'ayah:2:153');
    expect(r.groups.single.hits.single.reason, MatchReason.direct);
  });

  test('a missing reference yields nothing (not a crash)', () async {
    expect((await run('9:9')).isEmpty, isTrue);
  });

  test('fuzzy: a misspelling still finds the doc', () async {
    // "الصبr" typo → "الصابر" (extra alef) should still reach the الصبر docs
    final r = await run('الصابر');
    expect(r.isEmpty, isFalse,
        reason: 'fuzzy candidate expansion should recover the typo');
  });

  test('hits carry a windowed snippet with spans on the term', () async {
    final r = await run('الصبر');
    final hit = r.groups
        .firstWhere((g) => g.kind == SearchKind.tafsir)
        .hits
        .first;
    expect(hit.snippet, contains('الصبر'));
    expect(hit.spans, isNotEmpty);
    for (final s in hit.spans) {
      expect(hit.snippet.substring(s.start, s.end), 'الصبر');
    }
  });

  test('ASCII punctuation in a query is harmless', () async {
    Future<List<String>> keys(String q) async => [
          for (final g in (await run(q)).groups)
            for (final h in g.hits) h.docKey,
        ];
    final plain = await keys('الصبر');
    expect(plain, isNotEmpty);
    expect(await keys('الصبر?'), plain);
    expect(await keys('الصبر؟'), plain);
    for (final q in ['الصبر.والصلاة', 'a-b', 'OR', 'NOT الصبر', '^', '?', '"a"b"', '{x} +']) {
      await run(q); // must not throw an FTS5 syntax error
    }
  });

  test('Arabic and ASCII digits find each other', () async {
    await SearchIndexSync.withDb(db).upsertDoc(const SearchDoc(
      docKey: 'fatwa:77', kind: SearchKind.fatwa, ref: {'id': 77},
      title: 'فتوى', body: 'توفي سنة ٧٥١ هجرية',
    ));
    for (final q in ['٧٥١', '751']) {
      final hit = (await run(q)).groups.single.hits.single;
      expect(hit.docKey, 'fatwa:77');
      final s = hit.spans.single;
      expect(hit.snippet.substring(s.start, s.end), '٧٥١');
    }
  });

  test('empty query → empty results', () async {
    expect((await run('   ')).isEmpty, isTrue);
  });

  test('recent queries are recorded', () async {
    await run('الصبر');
    await run('النية');
    final recent = await engine.recentQueries();
    expect(recent.take(2), ['النية', 'الصبر']);
    await engine.clearHistory();
    expect(await engine.recentQueries(), isEmpty);
  });

  test('LIKE fallback: search still works when fts5 is unavailable', () async {
    // Simulate an Android SQLite with no fts5 module.
    await db.execute('DROP TABLE IF EXISTS search_vocab');
    await db.execute('DROP TABLE IF EXISTS search_fts');
    final fb = SearchEngine(repo: SearchRepository.withDb(db));

    final r = await fb.search(const SearchQuery('بالصبر'));
    expect(r.isEmpty, isFalse);
    final keys = {
      for (final g in r.groups) for (final h in g.hits) h.docKey,
    };
    expect(keys, containsAll(<String>['ayah:2:153', 'ayah:2:45']));

    // kind filter + reference lookup still work in the fallback
    expect(
      (await fb.search(
              const SearchQuery('الصبر', kinds: {SearchKind.topic})))
          .groups
          .map((g) => g.kind)
          .toSet(),
      {SearchKind.topic},
    );
    expect(
      (await fb.search(const SearchQuery('2:153')))
          .groups
          .single
          .hits
          .single
          .docKey,
      'ayah:2:153',
    );
  });
}
