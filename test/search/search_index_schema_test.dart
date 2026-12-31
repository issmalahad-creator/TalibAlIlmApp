import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:talib_alilm_app/db/database_helper.dart';

/// S1-a — the v76 migration creates the four Intelligent Search index tables
/// and they behave. Schema equivalence (fresh == upgraded) is already covered
/// by `db_migration_test.dart`; this exercises the tables themselves.
void main() {
  sqfliteFfiInit();
  databaseFactory = databaseFactoryFfi;
  final helper = DatabaseHelper.instance;
  var seq = 0;

  Future<Database> freshDb() async {
    final dir = Directory(
        p.join('.dart_tool', 'sqflite_common_ffi', 'databases'))
      ..createSync(recursive: true);
    final path = p.join(dir.path,
        'v76_${DateTime.now().microsecondsSinceEpoch}_${seq++}.db');
    final db = await databaseFactory.openDatabase(path,
        options: OpenDatabaseOptions(singleInstance: false));
    await helper.onCreateForTest(db);
    return db;
  }

  test('v76 is the current schema version', () {
    expect(DatabaseHelper.schemaVersion, 76);
  });

  test('the four search tables exist after onCreate', () async {
    final db = await freshDb();
    final names = (await db.rawQuery(
      "SELECT name FROM sqlite_master WHERE type IN ('table','view') "
      "AND name LIKE 'search_%' ORDER BY name",
    ))
        .map((r) => r['name'])
        .toList();
    expect(names, containsAll(<String>[
      'search_documents',
      'search_fts',
      'search_history',
      'search_index_meta',
    ]));
    await db.close();
  });

  test('search_documents <-> search_fts external-content round-trip', () async {
    final db = await freshDb();
    await db.insert('search_documents', {
      'rowid': 1,
      'doc_key': 'ayah:2:153',
      'kind': 'ayah',
      'ref_json': '{"s":2,"a":153}',
      'title': 'البقرة ١٥٣',
      'body': 'وَٱسْتَعِينُوا۟ بِٱلصَّبْرِ وَٱلصَّلَوٰةِ',
      'body_norm': 'واستعينوا بالصبر والصلاه',
      'updated_ms': 1,
    });
    await db.insert('search_fts', {
      'rowid': 1,
      'title': 'البقرة ١٥٣',
      'body_norm': 'واستعينوا بالصبر والصلاه',
    });

    final hit = await db.rawQuery(
      'SELECT d.doc_key, d.body FROM search_fts f '
      'JOIN search_documents d ON d.rowid = f.rowid '
      'WHERE search_fts MATCH ?',
      ['body_norm : بالصبر'],
    );
    expect(hit, hasLength(1));
    expect(hit.first['doc_key'], 'ayah:2:153');
    expect(hit.first['body'] as String, contains('بِٱلصَّبْرِ')); // display kept

    // bm25 + snippet available
    final ranked = await db.rawQuery(
      "SELECT bm25(search_fts, 8.0, 4.0) s, "
      "snippet(search_fts, 1, '[', ']', '…', 6) sn "
      'FROM search_fts WHERE search_fts MATCH ?',
      ['والصلاه'],
    );
    expect(ranked.first['s'], isA<double>());
    expect(ranked.first['sn'] as String, contains('['));
    await db.close();
  });

  test('doc_key is unique', () async {
    final db = await freshDb();
    Future<void> ins() => db.insert('search_documents', {
          'doc_key': 'x:1',
          'kind': 'ayah',
          'ref_json': '{}',
          'body': 'a',
          'body_norm': 'a',
          'updated_ms': 0,
        });
    await ins();
    expect(ins, throwsA(isA<DatabaseException>()));
    await db.close();
  });

  test('search_index_meta + search_history upsert shape', () async {
    final db = await freshDb();
    await db.insert('search_index_meta',
        {'source': 'quran_ayat', 'last_rev': 'sha1', 'doc_count': 6236, 'built_ms': 1});
    await db.insert('search_index_meta', {'source': 'quran_ayat', 'last_rev': 'sha2', 'doc_count': 6236},
        conflictAlgorithm: ConflictAlgorithm.replace);
    expect(
      (await db.query('search_index_meta', where: 'source = ?', whereArgs: ['quran_ayat']))
          .single['last_rev'],
      'sha2',
    );

    await db.insert('search_history', {'query': 'الصبر', 'last_ms': 10, 'hits': 12});
    final recent = await db.query('search_history', orderBy: 'last_ms DESC');
    expect(recent.single['query'], 'الصبر');
    await db.close();
  });
}
