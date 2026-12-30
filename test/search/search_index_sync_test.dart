import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:talib_alilm_app/db/database_helper.dart';
import 'package:talib_alilm_app/search/search_doc.dart';
import 'package:talib_alilm_app/search/search_index_sync.dart';
import 'package:talib_alilm_app/search/search_kind.dart';

/// S1-d — `SearchIndexSync` against a real FFI database: it populates
/// `search_documents` + `search_fts` from the source tables, re-running is a
/// no-op, and a live upsert/remove reflects immediately.
void main() {
  sqfliteFfiInit();
  final helper = DatabaseHelper.instance;
  var seq = 0;
  late Database db;

  setUp(() async {
    final dir = Directory(
        p.join('.dart_tool', 'sqflite_common_ffi', 'databases'))
      ..createSync(recursive: true);
    final path = p.join(dir.path,
        'sis_${DateTime.now().microsecondsSinceEpoch}_${seq++}.db');
    db = await databaseFactoryFfi.openDatabase(path,
        options: OpenDatabaseOptions(singleInstance: false));
    await helper.onCreateForTest(db);
    addTearDown(() => db.close());

    await db.insert('quran_ayat', {
      'surah': 2,
      'ayah': 153,
      'text_uthmani': 'وَٱسْتَعِينُوا۟ بِٱلصَّبْرِ وَٱلصَّلَوٰةِ',
      'text_normalized': 'x',
    });
    await db.insert('quran_ayat', {
      'surah': 103,
      'ayah': 3,
      'text_uthmani': 'وَتَوَاصَوْا۟ بِٱلْحَقِّ وَتَوَاصَوْا۟ بِٱلصَّبْرِ',
      'text_normalized': 'x',
    });
    await db.insert('nawawi_hadiths', {
      'id': 1,
      'hadith_text': 'إنما الأعمال بالنيات',
      'commentary_text': 'أصل عظيم في الصبر',
    });
    await db.insert('quran_topic', {'id': 7, 'name': 'الصبر'});
    await db.insert('turath_annotations', {
      'id': 1,
      'book_id': 3,
      'book_name': 'مدارج السالكين',
      'page_number': 40,
      'note_body': 'الصبر ثلاثة أنواع',
      'color_key': 'benefit',
      'anchor_status': 'exact',
      'source_kind': 'annotation',
      'created_at': '2026-01-01',
      'updated_at': '2026-01-01',
    });
  });

  SearchIndexSync sync() => SearchIndexSync.withDb(db);

  Future<int> count([String? where, List<Object?>? args]) async => (await db
      .rawQuery(
          'SELECT COUNT(*) c FROM search_documents'
          '${where == null ? '' : ' WHERE $where'}',
          args))
      .first['c'] as int;

  Future<Set<Object?>> matchKeys(String q) async => (await db.rawQuery(
        'SELECT d.doc_key FROM search_fts f '
        'JOIN search_documents d ON d.rowid = f.rowid WHERE search_fts MATCH ?',
        [q],
      ))
          .map((r) => r['doc_key'])
          .toSet();

  test('run() indexes every seeded source; the FTS finds them', () async {
    await sync().run();

    expect(await count(), 5); // 2 ayat + 1 hadith + 1 topic + 1 annotation
    expect(await count('kind = ?', ['ayah']), 2);
    expect(await count('kind = ?', ['userNote']), 1);

    // both ayat carry the token `بالصبر` (bi-al-sabr — one token; bare-token
    // lexical search does not cross the بـ / الـ prefix, that is S-2).
    expect(await matchKeys('body_norm : بالصبر'),
        {'ayah:2:153', 'ayah:103:3'});
    // standalone `الصبر` lives in the hadith commentary, the topic, the note.
    expect(await matchKeys('body_norm : الصبر'),
        {'hadith:1', 'topic:7', 'userNote:1'});

    expect(
      (await db.query('search_documents',
              columns: ['user_id'],
              where: 'doc_key = ?',
              whereArgs: ['userNote:1']))
          .single['user_id'],
      kLocalUser,
    );
    expect(
      (await db.query('search_documents',
              columns: ['user_id'],
              where: 'doc_key = ?',
              whereArgs: ['ayah:2:153']))
          .single['user_id'],
      isNull,
    );
  });

  test('re-run with no source change is a no-op', () async {
    await sync().run();
    final before = await count();
    final metaBefore = await db.query('search_index_meta', orderBy: 'source');

    await sync().run();

    expect(await count(), before);
    expect(await db.query('search_index_meta', orderBy: 'source'), metaBefore);
  });

  test('a kill before the FTS rebuild is repaired on the next run', () async {
    await SearchIndexSync.withDb(db).run();
    // The state such a kill leaves: sources recorded, FTS empty and owed.
    await db.execute("INSERT INTO search_fts(search_fts) VALUES('delete-all')");
    await db.update('search_index_meta', {'last_rev': 'stale'},
        where: "source = 'search_fts'");
    Future<int> hits() async => (await db.rawQuery(
            "SELECT rowid FROM search_fts WHERE search_fts MATCH 'body_norm : الصبر OR بالصبر'"))
        .length;
    expect(await hits(), 0);
    await SearchIndexSync.withDb(db).run();
    expect(await hits(), greaterThan(0));
  });

  test('an index built by an older normaliser is rebuilt', () async {
    await SearchIndexSync.withDb(db).run();
    await db.rawUpdate("UPDATE search_documents SET body_norm = 'stale'");
    await db.rawUpdate( // revs from before the normaliser version was added
        "UPDATE search_index_meta SET last_rev = substr(last_rev, 4)");
    await SearchIndexSync.withDb(db).run();
    expect(
        await db.query('search_documents', where: "body_norm = 'stale'"), isEmpty);
  });

  test('a new source row is picked up on the next run', () async {
    await sync().run();
    expect(await count('kind = ?', ['hadith']), 1);

    await db.insert('nawawi_hadiths',
        {'id': 2, 'hadith_text': 'من حسن إسلام المرء', 'commentary_text': null});
    await sync().run();

    expect(await count('kind = ?', ['hadith']), 2);
    expect(await matchKeys('body_norm : اسلام'), contains('hadith:2'));
  });

  test('upsertDoc / removeDoc reflect immediately', () async {
    await sync().run();
    final s = sync();

    await s.upsertDoc(SearchDoc(
      docKey: 'ayahStudy:99',
      kind: SearchKind.ayahStudy,
      ref: const {'id': 99, 's': 2, 'a': 153},
      title: 'البقرة ١٥٣',
      body: 'ملاحظة شخصية عن الصبر الجميل',
      userId: kLocalUser,
    ));
    expect(await matchKeys('body_norm : الجميل'), {'ayahStudy:99'});

    await s.upsertDoc(SearchDoc(
      docKey: 'ayahStudy:99',
      kind: SearchKind.ayahStudy,
      ref: const {'id': 99},
      title: 'البقرة ١٥٣',
      body: 'نص محدث بلا الكلمة القديمة',
      userId: kLocalUser,
    ));
    expect(await matchKeys('body_norm : الجميل'), isEmpty,
        reason: 'stale body must leave the FTS index');
    expect(await count('doc_key = ?', ['ayahStudy:99']), 1);

    await s.removeDoc('ayahStudy:99');
    expect(await count('doc_key = ?', ['ayahStudy:99']), 0);
    expect(await matchKeys('body_norm : محدث'), isEmpty);
  });

  test('status stream: building → ready', () async {
    final s = sync();
    final seen = <IndexPhase>[];
    final sub = s.status.listen((x) => seen.add(x.phase));
    await s.run();
    await Future<void>.delayed(Duration.zero);
    await sub.cancel();
    expect(seen.first, IndexPhase.building);
    expect(seen.last, IndexPhase.ready);
  });
}
