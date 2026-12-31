import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

/// S-1 / task S1-a — prove the SQLite build that ships with this app supports
/// what the Intelligent Search plan (`docs/search/S1_BUILD_PLAN.md` §1) needs,
/// BEFORE any engine code is written, and pin down the two behaviours the
/// first probe run got wrong:
///
///  1. An FTS5 table's `rowid` is NOT a column you can `JOIN ... USING(rowid)`
///     — you must join `ON f.rowid = d.rowid` (or select `f.rowid`).
///  2. `unicode61 remove_diacritics 2` does **not** fold Arabic ḥarakāt in
///     this SQLite build. So Arabic diacritic-insensitivity comes from our
///     own `body_norm = normalizeArabicForSearch(body)` column + a normalised
///     query — NOT from the tokenizer. `body` (marks kept) is only useful for
///     a rare exact-with-diacritics match and does not belong in the index;
///     the index is `title` + `body_norm` only, `body` lives in the row table.
///
/// Confirmed available: `CREATE VIRTUAL TABLE USING fts5`, external-content
/// mode, `MATCH`, `bm25()`, `snippet()`, `fts5vocab`, `'rebuild'`.
///
/// Runs on `sqflite_common_ffi` (the SQLite the suite + CI use). A matching
/// on-device run is in the S1-a checklist; a red result on a real Android OEM
/// SQLite means the engine keeps the existing `LIKE`+`closestMatch` fallback
/// (plan §8).
void main() {
  sqfliteFfiInit();
  final factory = databaseFactoryFfi;

  late Database db;
  var seq = 0;

  Future<Database> open(String tag) async {
    final dir = Directory(p.join('.dart_tool', 'sqflite_common_ffi', 'databases'))
      ..createSync(recursive: true);
    final path = p.join(dir.path,
        'fts5probe_${DateTime.now().microsecondsSinceEpoch}_${seq++}_$tag.db');
    return factory.openDatabase(path,
        options: OpenDatabaseOptions(singleInstance: false));
  }

  setUp(() async {
    db = await open('main');
    // v58 shape from S1_BUILD_PLAN §1.1, corrected: the FTS index carries
    // `title` + `body_norm` only. `body` (display, diacritics kept) stays in
    // the row table and is fetched by rowid at result-render time.
    await db.execute('''
      CREATE TABLE search_documents (
        rowid       INTEGER PRIMARY KEY,
        doc_key     TEXT NOT NULL UNIQUE,
        kind        TEXT NOT NULL,
        ref_json    TEXT NOT NULL,
        lang        TEXT NOT NULL DEFAULT 'ar',
        user_id     TEXT,
        title       TEXT NOT NULL DEFAULT '',
        body        TEXT NOT NULL,
        body_norm   TEXT NOT NULL,
        weight      REAL NOT NULL DEFAULT 1.0,
        source_rev  TEXT,
        updated_ms  INTEGER NOT NULL
      )
    ''');
    await db.execute('''
      CREATE VIRTUAL TABLE search_fts USING fts5(
        title, body_norm,
        content='search_documents',
        content_rowid='rowid',
        tokenize = "unicode61 remove_diacritics 2"
      )
    ''');
  });

  tearDown(() async => db.close());

  /// Mirrors the ingest: write the row, then the index row at the same rowid.
  Future<void> insertDoc({
    required int rowid,
    required String docKey,
    required String kind,
    required String title,
    required String body,
    required String bodyNorm,
    String? userId,
  }) async {
    await db.insert('search_documents', {
      'rowid': rowid,
      'doc_key': docKey,
      'kind': kind,
      'ref_json': '{}',
      'user_id': userId,
      'title': title,
      'body': body,
      'body_norm': bodyNorm,
      'updated_ms': 0,
    });
    await db.insert('search_fts', {
      'rowid': rowid,
      'title': title,
      'body_norm': bodyNorm,
    });
  }

  test('fts5 create + external content + MATCH round-trips (join ON rowid)', () async {
    await insertDoc(
      rowid: 1,
      docKey: 'ayah:2:153',
      kind: 'ayah',
      body: 'يَا أَيُّهَا الَّذِينَ آمَنُوا اسْتَعِينُوا بِالصَّبْرِ وَالصَّلَاةِ',
      bodyNorm: 'يا ايها الذين امنوا استعينوا بالصبر والصلاة',
      title: 'البقرة ١٥٣',
    );

    final hits = await db.rawQuery(
      'SELECT d.doc_key, d.body FROM search_fts f '
      'JOIN search_documents d ON d.rowid = f.rowid '
      'WHERE search_fts MATCH ?',
      ['body_norm : بالصبر'],
    );
    expect(hits, hasLength(1));
    expect(hits.first['doc_key'], 'ayah:2:153');
    // the display text with full tashkīl is still available from the row table
    expect(hits.first['body'] as String, contains('بِالصَّبْرِ'));
  });

  test('Arabic diacritic-insensitivity comes from body_norm, not the tokenizer',
      () async {
    await insertDoc(
      rowid: 1,
      docKey: 'ayah:12:18',
      kind: 'ayah',
      body: 'فَصَبْرٌ جَمِيلٌ ۖ وَاللَّهُ الْمُسْتَعَانُ',
      bodyNorm: 'فصبر جميل والله المستعان',
      title: 'يوسف ١٨',
    );

    // The real query path: normalised query vs body_norm -> matches.
    final good = await db.rawQuery(
      'SELECT 1 FROM search_fts WHERE search_fts MATCH ?',
      ['body_norm : جميل'],
    );
    expect(good, isNotEmpty, reason: 'normalised query vs body_norm must match');

    // Demonstrate WHY body is not indexed: a tashkīl-free query would NOT
    // find the tashkīl-bearing form if we had indexed `body`. We keep this as
    // an executable note of the limitation.
    await db.execute('''
      CREATE VIRTUAL TABLE probe_body_fts USING fts5(
        body, tokenize = "unicode61 remove_diacritics 2"
      )
    ''');
    await db.insert('probe_body_fts', {'body': 'فَصَبْرٌ جَمِيلٌ'});
    final viaBody = await db.rawQuery(
      'SELECT 1 FROM probe_body_fts WHERE probe_body_fts MATCH ?',
      ['جميل'],
    );
    expect(viaBody, isEmpty,
        reason: 'remove_diacritics 2 does NOT fold Arabic ḥarakāt in this build '
            '- confirmed, so the engine must not depend on it');
  });

  test('bm25() ranks and orders (more hits -> better score)', () async {
    await insertDoc(
      rowid: 1, docKey: 'a', kind: 'ayah', title: 'الصبر الصبر',
      body: 'x', bodyNorm: 'الصبر الصبر الصبر',
    );
    await insertDoc(
      rowid: 2, docKey: 'b', kind: 'ayah', title: 'x',
      body: 'x', bodyNorm: 'ذكر الصبر مرة واحدة هنا',
    );
    final ranked = await db.rawQuery(
      'SELECT d.doc_key, bm25(search_fts, 8.0, 4.0) AS score '
      'FROM search_fts f JOIN search_documents d ON d.rowid = f.rowid '
      'WHERE search_fts MATCH ? ORDER BY score',
      ['الصبر'],
    );
    expect(ranked.map((r) => r['doc_key']), ['a', 'b']);
    expect(ranked.first['score'], isA<double>());
  });

  test('snippet() returns a windowed highlight over body_norm', () async {
    await insertDoc(
      rowid: 1, docKey: 'a', kind: 'tafsir', title: 't',
      body: 'display', bodyNorm:
          'مقدمة طويلة جدا ثم الكلام عن الصبر الجميل ثم خاتمة طويلة جدا ايضا',
    );
    final snip = await db.rawQuery(
      "SELECT snippet(search_fts, 1, '[', ']', '…', 8) AS s "
      'FROM search_fts WHERE search_fts MATCH ?',
      ['body_norm : الصبر'],
    );
    expect(snip.first['s'] as String, contains('['));
    expect(snip.first['s'] as String, contains(']'));
  });

  test('fts5vocab exposes the term vocabulary (S-1 fuzzy candidates)', () async {
    await insertDoc(
      rowid: 1, docKey: 'a', kind: 'ayah', title: 't',
      body: 'x', bodyNorm: 'الصبر والصلاة والصيام',
    );
    await db.execute(
        "CREATE VIRTUAL TABLE search_vocab USING fts5vocab('search_fts', 'row')");
    final terms = await db.rawQuery(
      "SELECT term, doc, cnt FROM search_vocab WHERE term LIKE 'وال%' ORDER BY term",
    );
    expect(terms, isNotEmpty);
    expect(terms.first['doc'], isA<int>());
  });

  test('phrase query works against body_norm (adjacent tokens only)', () async {
    await insertDoc(
      rowid: 1, docKey: 'a', kind: 'ayah', title: 't',
      body: 'صَبْرٌ جَمِيلٌ وَاللَّهُ الْمُسْتَعَانُ', bodyNorm: 'صبر جميل والله المستعان',
    );
    final adjacent = await db.rawQuery(
      'SELECT 1 FROM search_fts WHERE search_fts MATCH ?',
      ['body_norm : "صبر جميل"'],
    );
    expect(adjacent, isNotEmpty, reason: 'a phrase of adjacent index tokens matches');

    // A phrase whose words are NOT adjacent as tokens does not match — this is
    // why morphological/prefix splitting (ف+صبر) is an S-2 concern, not S-1.
    await insertDoc(
      rowid: 2, docKey: 'b', kind: 'ayah', title: 't',
      body: 'x', bodyNorm: 'فصبر جميل',
    );
    final withPrefix = await db.rawQuery(
      "SELECT d.doc_key FROM search_fts f "
      "JOIN search_documents d ON d.rowid = f.rowid "
      'WHERE search_fts MATCH ?',
      ['body_norm : "صبر جميل"'],
    );
    expect(withPrefix.map((r) => r['doc_key']), ['a']);
  });

  test("external-content 'rebuild' + integrity-check succeed", () async {
    await insertDoc(
      rowid: 1, docKey: 'a', kind: 'ayah', title: 't', body: 'x', bodyNorm: 'نص',
    );
    await db.execute("INSERT INTO search_fts(search_fts) VALUES('integrity-check')");
    await db.execute("INSERT INTO search_fts(search_fts) VALUES('rebuild')");
    final n = await db.rawQuery('SELECT count(*) c FROM search_fts');
    expect(n.first['c'], 1);
  });

  test('kind filter + MATCH (the strategy-runner shape)', () async {
    await insertDoc(rowid: 1, docKey: 'ayah:1', kind: 'ayah', title: 't',
        body: 'x', bodyNorm: 'الصبر مفتاح الفرج');
    await insertDoc(rowid: 2, docKey: 'note:1', kind: 'userNote', title: 't',
        body: 'x', bodyNorm: 'ملاحظتي عن الصبر', userId: 'u1');
    final onlyAyah = await db.rawQuery(
      'SELECT d.doc_key FROM search_fts f '
      'JOIN search_documents d ON d.rowid = f.rowid '
      'WHERE search_fts MATCH ? AND d.kind IN (?)',
      ['الصبر', 'ayah'],
    );
    expect(onlyAyah.map((r) => r['doc_key']), ['ayah:1']);
  });
}
