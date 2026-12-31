import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart' show debugPrint, visibleForTesting;
import 'package:sqflite/sqflite.dart';

import '../db/database_helper.dart';
import '../repositories/quran_corpus_repository.dart';
import 'ingest/ingest.dart';
import 'normalize_offsets.dart';
import 'search_doc.dart';
import 'search_kind.dart';

/// Where the index build is right now — the `SearchScreen` shows a slim
/// "جارٍ تجهيز فهرس البحث…" banner while [IndexPhase.building].
enum IndexPhase { idle, building, ready, failed }

class IndexStatus {
  const IndexStatus(this.phase, {this.source, this.done = 0, this.total = 0});
  final IndexPhase phase;
  final String? source;
  final int done;
  final int total;
}

/// Builds and maintains `search_documents` / `search_fts` from the app's own
/// tables (`docs/search/S1_BUILD_PLAN.md` §3). Incremental: each source
/// re-indexes only when its cheap `rev` signal changes. Bulk build skips the
/// FTS index during the row writes and issues one `'rebuild'` at the end;
/// live single-doc edits ([upsertDoc] / [removeDoc]) maintain the external-
/// content FTS row explicitly.
class SearchIndexSync {
  SearchIndexSync({DatabaseHelper? db, QuranCorpusRepository? corpus})
      : _dbh = db ?? DatabaseHelper.instance,
        _dbOverride = null,
        _corpus = corpus ?? QuranCorpusRepository();

  /// Bind directly to an open database (FFI tests).
  @visibleForTesting
  SearchIndexSync.withDb(Database db, {QuranCorpusRepository? corpus})
      : _dbh = DatabaseHelper.instance,
        _dbOverride = db,
        _corpus = corpus ?? QuranCorpusRepository();

  final DatabaseHelper _dbh;
  final Database? _dbOverride;
  final QuranCorpusRepository _corpus;

  static final SearchIndexSync instance = SearchIndexSync();

  final _statusCtl = StreamController<IndexStatus>.broadcast();
  Stream<IndexStatus> get status => _statusCtl.stream;
  IndexStatus _status = const IndexStatus(IndexPhase.idle);
  IndexStatus get current => _status;
  void _emit(IndexStatus s) {
    _status = s;
    if (!_statusCtl.isClosed) _statusCtl.add(s);
  }

  Future<Database> get _db async => _dbOverride ?? await _dbh.database;

  static const int _batch = 400;

  bool? _hasFts;

  /// Whether the `search_fts` virtual table exists (absent when this SQLite
  /// build has no `fts5` — some Android builds; see v58 migration).
  Future<bool> _fts(DatabaseExecutor db) async {
    return _hasFts ??= (await db.rawQuery(
      "SELECT 1 FROM sqlite_master WHERE type='table' AND name='search_fts'",
    ))
        .isNotEmpty;
  }

  /// `doc_key` prefixes a source owns — used to wipe its slice before a
  /// re-index. (`_` avoids `topic:` also matching `topicX:` — all real keys
  /// are `<prefix>:<id…>` so an exact-prefix GLOB is safe.)
  static const Map<String, List<String>> _sourcePrefixes = {
    'quran_ayat': ['ayah'],
    'tafsir_entries': ['tafsir'],
    'nawawi_hadiths': ['hadith'],
    'quran_fatwa': ['fatwa'],
    'quran_topic': ['topic'],
    'corpus_per_ayah': [
      'asbab', 'irab', 'nasekh', 'wordMeaning', 'benefit', 'similar', 'saying',
    ],
    'turath_annotations': ['userNote'],
    'ayah_study_entries': ['ayahStudy'],
    'turath_notes': ['turathNote'],
    'turath_quotes': ['turathQuote'],
    'turath_benefits': ['turathBenefit'],
    'knowledge_concepts': ['concept'],
  };

  // ---- public API -------------------------------------------------------

  /// Full/incremental build. Fault-isolated — a bad source is logged and
  /// skipped, never thrown. Safe to call every launch.
  Future<void> run({bool force = false}) async {
    final db = await _db;
    _emit(const IndexStatus(IndexPhase.building));
    var changed = false;
    try {
      changed |= await _table(db, 'quran_ayat', ayahDoc, force);
      changed |= await _table(db, 'tafsir_entries', tafsirDoc, force);
      changed |= await _table(db, 'nawawi_hadiths', hadithDoc, force);
      changed |= await _corpusPerAyah(db, force);
      changed |= await _table(db, 'quran_fatwa', fatwaDoc, force);
      changed |= await _table(db, 'quran_topic', topicDoc, force);
      changed |= await _table(db, 'turath_annotations', turathAnnotationDoc, force);
      changed |= await _table(db, 'ayah_study_entries', ayahStudyDoc, force);
      changed |= await _table(db, 'turath_notes', turathNoteDoc, force);
      changed |= await _table(db, 'turath_quotes', turathQuoteDoc, force);
      changed |= await _table(db, 'turath_benefits', turathBenefitDoc, force);
      changed |= await _table(db, 'knowledge_concepts', conceptDoc, force);
      // The rebuild is owed until it has run: if the app is killed after a
      // source is recorded but before this, the next launch still does it.
      if (changed || await _storedRev(db, _ftsState) == _stale) {
        if (await _fts(db)) {
          await db.execute(
              "INSERT INTO search_fts(search_fts) VALUES('rebuild')");
        }
        await _recordRev(db, _ftsState, 'built', 0);
      }
      _emit(const IndexStatus(IndexPhase.ready));
    } catch (e, st) {
      debugPrint('SearchIndexSync.run: $e\n$st');
      _emit(const IndexStatus(IndexPhase.failed));
    }
  }

  /// Re-index one document now (a user just saved a note). Cheap; keeps the
  /// FTS row in sync explicitly.
  Future<void> upsertDoc(SearchDoc doc) async {
    if (doc.isBlank) return removeDoc(doc.docKey);
    final db = await _db;
    await _writeDoc(db, doc);
  }

  /// Drop one document now (a user deleted a note).
  Future<void> removeDoc(String docKey) async {
    final db = await _db;
    await _deleteDoc(db, docKey);
  }

  void dispose() => _statusCtl.close();

  // ---- internals ------------------------------------------------------

  /// Bump when `normalizeForSearch` changes: it is part of every source's
  /// `rev`, so existing indexes rebuild their `body_norm`.
  static const int _normVersion = 2;

  Future<String> _revOf(Database db, String source) async =>
      'n$_normVersion:${await _sourceRev(db, source)}';

  Future<String> _sourceRev(Database db, String source) async {
    // corpus datasets carry a real sha; everything else: count + newest stamp.
    if (source == 'corpus_per_ayah') {
      final rows = await db.query('quran_corpus_meta',
          columns: ['sha256'],
          // `tafsir:<key>` rows are tafsir-import markers, not corpus datasets.
          where: "dataset NOT LIKE 'tafsir:%'",
          orderBy: 'dataset');
      return rows.map((r) => r['sha256']).join(',');
    }
    final stampCol = const {
      'turath_annotations': 'updated_at',
      'ayah_study_entries': 'updated_at',
      'turath_notes': 'created_at',
      'turath_quotes': 'created_at',
      'turath_benefits': 'created_at',
    }[source];
    final cnt = Sqflite.firstIntValue(
            await db.rawQuery('SELECT COUNT(*) FROM $source')) ??
        0;
    if (stampCol == null) return '$cnt';
    final maxStamp = (await db.rawQuery(
            'SELECT MAX($stampCol) m FROM $source'))
        .first['m'];
    return '$cnt:$maxStamp';
  }

  Future<String?> _storedRev(Database db, String source) async {
    final rows = await db.query('search_index_meta',
        columns: ['last_rev'], where: 'source = ?', whereArgs: [source], limit: 1);
    return rows.isEmpty ? null : rows.first['last_rev'] as String?;
  }

  Future<void> _recordRev(Database db, String source, String rev, int n) =>
      db.insert(
        'search_index_meta',
        {
          'source': source,
          'last_rev': rev,
          'doc_count': n,
          'built_ms': DateTime.now().millisecondsSinceEpoch,
        },
        conflictAlgorithm: ConflictAlgorithm.replace,
      );

  /// `search_index_meta` row that says whether `search_fts` still has to be
  /// rebuilt from `search_documents`.
  static const _ftsState = 'search_fts';
  static const _stale = 'stale';

  Future<void> _wipeSource(DatabaseExecutor db, String source) async {
    for (final p in _sourcePrefixes[source]!) {
      await db.delete('search_documents',
          where: "doc_key GLOB ?", whereArgs: ['$p:*']);
    }
  }

  /// A plain table source: read all rows, map, replace this source's slice.
  /// Returns true if it re-indexed.
  Future<bool> _table(
    Database db,
    String source,
    SearchDoc? Function(Map<String, Object?>) map,
    bool force,
  ) async {
    final rev = await _revOf(db, source);
    if (!force && await _storedRev(db, source) == rev) return false;
    _emit(IndexStatus(IndexPhase.building, source: source));
    await _recordRev(db, _ftsState, _stale, 0);

    // Read + write in pages so a large text table (e.g. tafsir_entries) never
    // materialises whole in memory — a full `SELECT *` there OOM'd a device.
    await db.delete('search_documents',
        where: _sourcePrefixes[source]!
            .map((_) => 'doc_key GLOB ?')
            .join(' OR '),
        whereArgs: [for (final p in _sourcePrefixes[source]!) '$p:*']);

    var n = 0;
    var lastRow = -1; // keyset paging: OFFSET rescans everything before it
    while (true) {
      final page = await db.query(source,
          columns: ['rowid AS _row', '*'],
          where: 'rowid > ?',
          whereArgs: [lastRow],
          orderBy: 'rowid',
          limit: _batch);
      if (page.isEmpty) break;
      final batch = db.batch();
      for (final row in page) {
        final doc = map(row);
        if (doc == null || doc.isBlank) continue;
        batch.insert('search_documents', _rowFor(doc),
            conflictAlgorithm: ConflictAlgorithm.replace);
        n++;
      }
      await batch.commit(noResult: true);
      lastRow = page.last['_row'] as int;
      if (page.length < _batch) break;
      await Future<void>.delayed(Duration.zero); // yield a frame
    }
    await _recordRev(db, source, rev, n);
    return true;
  }

  /// The seven per-ayah corpus domains — decoded once by
  /// `QuranCorpusRepository.corpusEntriesForAyah`, mapped by `corpusDoc`.
  Future<bool> _corpusPerAyah(Database db, bool force) async {
    const source = 'corpus_per_ayah';
    final rev = await _revOf(db, source);
    if (!force && await _storedRev(db, source) == rev) return false;
    _emit(const IndexStatus(IndexPhase.building, source: source));
    await _recordRev(db, _ftsState, _stale, 0);

    // Only ayat that actually have at least one corpus row anywhere.
    final ayat = await db.rawQuery('''
      SELECT DISTINCT surah, ayah FROM (
        SELECT surah, ayah FROM quran_asbab
        UNION SELECT surah, ayah FROM quran_irab_prose
        UNION SELECT surah, ayah FROM quran_nasekh
        UNION SELECT surah, ayah FROM quran_word_meaning
        UNION SELECT surah, ayah FROM quran_note
        UNION SELECT surah, ayah FROM quran_similar
        UNION SELECT surah, ayah FROM quran_saying
      ) ORDER BY surah, ayah
    ''');

    var n = 0;
    await db.transaction((txn) async {
      await _wipeSource(txn, source);
    });
    var batch = db.batch();
    var pending = 0;
    for (final r in ayat) {
      final s = r['surah'] as int;
      final a = r['ayah'] as int;
      final entries = await _corpus.corpusEntriesForAyah(s, a);
      for (var i = 0; i < entries.length; i++) {
        final doc = corpusDoc(s, a, i, entries[i]);
        if (doc == null || doc.isBlank) continue;
        batch.insert('search_documents', _rowFor(doc),
            conflictAlgorithm: ConflictAlgorithm.replace);
        n++;
        if (++pending >= _batch) {
          await batch.commit(noResult: true);
          batch = db.batch();
          pending = 0;
          await Future<void>.delayed(Duration.zero); // yield a frame
        }
      }
    }
    if (pending > 0) await batch.commit(noResult: true);
    await _recordRev(db, source, rev, n);
    return true;
  }

  Map<String, Object?> _rowFor(SearchDoc d) => {
        'doc_key': d.docKey,
        'kind': d.kind.key,
        'ref_json': jsonEncode({
          for (final e in d.ref.entries)
            if (e.value != null) e.key: e.value,
        }),
        'lang': d.lang,
        'user_id': d.userId,
        'title': d.title,
        'body': d.body,
        'body_norm': normalizeForSearch(d.body),
        'weight': d.weight,
        'updated_ms': DateTime.now().millisecondsSinceEpoch,
      };

  Future<void> _writeDoc(DatabaseExecutor db, SearchDoc d) async {
    final row = _rowFor(d);
    final fts = await _fts(db);
    final existing = await db.query('search_documents',
        columns: ['rowid', 'title', 'body_norm'],
        where: 'doc_key = ?',
        whereArgs: [d.docKey],
        limit: 1);
    if (existing.isEmpty) {
      final rid = await db.insert('search_documents', row);
      if (fts) {
        await db.insert('search_fts', {
          'rowid': rid,
          'title': row['title'],
          'body_norm': row['body_norm'],
        });
      }
      return;
    }
    final rid = existing.first['rowid'] as int;
    if (fts) {
      await db.rawInsert(
        "INSERT INTO search_fts(search_fts, rowid, title, body_norm) "
        "VALUES('delete', ?, ?, ?)",
        [rid, existing.first['title'], existing.first['body_norm']],
      );
    }
    await db.update('search_documents', row,
        where: 'rowid = ?', whereArgs: [rid]);
    if (fts) {
      await db.insert('search_fts', {
        'rowid': rid,
        'title': row['title'],
        'body_norm': row['body_norm'],
      });
    }
  }

  Future<void> _deleteDoc(DatabaseExecutor db, String docKey) async {
    final existing = await db.query('search_documents',
        columns: ['rowid', 'title', 'body_norm'],
        where: 'doc_key = ?',
        whereArgs: [docKey],
        limit: 1);
    if (existing.isEmpty) return;
    final rid = existing.first['rowid'] as int;
    if (await _fts(db)) {
      await db.rawInsert(
        "INSERT INTO search_fts(search_fts, rowid, title, body_norm) "
        "VALUES('delete', ?, ?, ?)",
        [rid, existing.first['title'], existing.first['body_norm']],
      );
    }
    await db.delete('search_documents', where: 'rowid = ?', whereArgs: [rid]);
  }
}
