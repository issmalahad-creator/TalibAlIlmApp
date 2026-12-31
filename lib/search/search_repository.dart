import 'dart:convert';

import 'package:flutter/foundation.dart' show visibleForTesting;
import 'package:sqflite/sqflite.dart';

import '../db/database_helper.dart';
import 'search_kind.dart';

/// One row of the unified index, joined `search_fts` ↔ `search_documents`.
class SearchRow {
  const SearchRow({
    required this.rowid,
    required this.docKey,
    required this.kind,
    required this.ref,
    required this.title,
    required this.body,
    required this.bodyNorm,
    required this.weight,
    this.userId,
    this.bm25 = 0,
  });

  final int rowid;
  final String docKey;
  final SearchKind kind;
  final Map<String, Object?> ref;
  final String title;
  final String body;
  final String bodyNorm;
  final double weight;
  final String? userId;

  /// SQLite `bm25()` — **lower is better**; 0 when not from a ranked query.
  final double bm25;

  SearchRow withBm25(double v) => SearchRow(
        rowid: rowid,
        docKey: docKey,
        kind: kind,
        ref: ref,
        title: title,
        body: body,
        bodyNorm: bodyNorm,
        weight: weight,
        userId: userId,
        bm25: v,
      );
}

/// Thin DB access for the search engine — every FTS query lives here.
class SearchRepository {
  SearchRepository({DatabaseHelper? db})
      : _dbh = db ?? DatabaseHelper.instance,
        _dbOverride = null;

  @visibleForTesting
  SearchRepository.withDb(Database db)
      : _dbh = DatabaseHelper.instance,
        _dbOverride = db;

  final DatabaseHelper _dbh;
  final Database? _dbOverride;

  Future<Database> get _db async => _dbOverride ?? await _dbh.database;

  static const _cols =
      'd.rowid, d.doc_key, d.kind, d.ref_json, d.title, d.body, d.body_norm, '
      'd.weight, d.user_id';

  SearchRow _row(Map<String, Object?> r, {double bm25 = 0}) => SearchRow(
        rowid: r['rowid'] as int,
        docKey: r['doc_key'] as String,
        kind: searchKindFromKey(r['kind'] as String? ?? '') ?? SearchKind.ayah,
        ref: _decodeRef(r['ref_json']),
        title: r['title'] as String? ?? '',
        body: r['body'] as String? ?? '',
        bodyNorm: r['body_norm'] as String? ?? '',
        weight: (r['weight'] as num?)?.toDouble() ?? 1.0,
        userId: r['user_id'] as String?,
        bm25: bm25,
      );

  static Map<String, Object?> _decodeRef(Object? json) {
    if (json is! String || json.isEmpty) return const {};
    try {
      final v = jsonDecode(json);
      return v is Map ? v.cast<String, Object?>() : const {};
    } catch (_) {
      return const {};
    }
  }

  // ---- direct lookups (reference intent) ------------------------------

  Future<SearchRow?> docByKey(String docKey) async {
    final db = await _db;
    final rows = await db.rawQuery(
      'SELECT $_cols FROM search_documents d WHERE d.doc_key = ? LIMIT 1',
      [docKey],
    );
    return rows.isEmpty ? null : _row(rows.first);
  }

  Future<SearchRow?> ayahRow(int surah, int ayah) =>
      docByKey('ayah:$surah:$ayah');

  Future<SearchRow?> hadithRow(int number) => docByKey('hadith:$number');

  // ---- FTS availability -------------------------------------------------

  bool? _hasFts;

  /// Whether `search_fts` exists — false when this SQLite build lacks the
  /// `fts5` module (some Android builds). Cached after the first check.
  Future<bool> get ftsAvailable async {
    if (_hasFts != null) return _hasFts!;
    final db = await _db;
    final r = await db.rawQuery(
        "SELECT 1 FROM sqlite_master WHERE type='table' AND name='search_fts'");
    return _hasFts = r.isNotEmpty;
  }

  // ---- lexical match --------------------------------------------------

  static String _clause(Set<SearchKind>? kinds, List<Object?> args) {
    if (kinds == null || kinds.isEmpty) return '';
    args.addAll(kinds.map((k) => k.key));
    return ' AND d.kind IN (${List.filled(kinds.length, '?').join(',')})';
  }

  /// FTS path — one `search_fts MATCH`, rows ordered by `bm25()` (best first).
  Future<List<SearchRow>> matchFts(
    String matchExpr, {
    Set<SearchKind>? kinds,
    int limit = 200,
  }) async {
    if (matchExpr.trim().isEmpty) return const [];
    final db = await _db;
    final args = <Object?>[matchExpr];
    final kindClause = _clause(kinds, args);
    args.add(limit);
    final rows = await db.rawQuery(
      'SELECT $_cols, bm25(search_fts, 8.0, 4.0) AS _bm25 '
      'FROM search_fts f JOIN search_documents d ON d.rowid = f.rowid '
      'WHERE search_fts MATCH ?$kindClause ORDER BY _bm25 LIMIT ?',
      args,
    );
    return [
      for (final r in rows) _row(r, bm25: (r['_bm25'] as num).toDouble()),
    ];
  }

  /// LIKE fallback — `body_norm`/`title` substring match, ranked by how many
  /// of [terms] a doc contains (then `weight`). No bm25, no phrase adjacency.
  Future<List<SearchRow>> matchLike(
    List<String> terms, {
    Set<SearchKind>? kinds,
    int limit = 200,
  }) async {
    final ts = terms.where((t) => t.trim().isNotEmpty).toList();
    if (ts.isEmpty) return const [];
    final db = await _db;
    final hitExpr = [
      for (final _ in ts)
        "(CASE WHEN d.body_norm LIKE ? OR d.title LIKE ? THEN 1 ELSE 0 END)",
    ].join(' + ');
    final orExpr =
        ts.map((_) => '(d.body_norm LIKE ? OR d.title LIKE ?)').join(' OR ');
    final args = <Object?>[];
    for (final t in ts) {
      args..add('%$t%')..add('%$t%'); // hitExpr
    }
    for (final t in ts) {
      args..add('%$t%')..add('%$t%'); // orExpr
    }
    final kindClause = _clause(kinds, args);
    args.add(limit);
    final rows = await db.rawQuery(
      'SELECT $_cols, ($hitExpr) AS _hits FROM search_documents d '
      'WHERE ($orExpr)$kindClause '
      'ORDER BY _hits DESC, d.weight DESC, d.updated_ms DESC LIMIT ?',
      args,
    );
    // fake a bm25 so the ranker's tie-break stays monotonic (lower = better)
    return [
      for (final r in rows)
        _row(r, bm25: -((r['_hits'] as num?)?.toDouble() ?? 0)),
    ];
  }

  // ---- fuzzy candidate vocabulary ---------------------------------------

  /// Index terms that could be a typo of [token] — same first 2 chars and a
  /// nearby length; the engine re-ranks these with Damerau-Levenshtein.
  /// Empty when FTS (hence `search_vocab`) is unavailable.
  Future<List<String>> vocabCandidates(String token, {int limit = 60}) async {
    if (token.length < 3 || !await ftsAvailable) return const [];
    final db = await _db;
    final head = token.substring(0, 2);
    final rows = await db.rawQuery(
      "SELECT term FROM search_vocab "
      "WHERE term >= ? AND term < ? "
      "AND length(term) BETWEEN ? AND ? "
      "AND term != ? LIMIT ?",
      [head, '$head￿', token.length - 2, token.length + 2, token, limit],
    );
    return [for (final r in rows) r['term'] as String];
  }

  // ---- history ------------------------------------------------------

  Future<void> recordQuery(String raw, int hits) async {
    final q = raw.trim();
    if (q.isEmpty) return;
    final db = await _db;
    await db.rawInsert(
      'INSERT INTO search_history(query, last_ms, hits, runs) VALUES(?,?,?,1) '
      'ON CONFLICT(query) DO UPDATE SET last_ms = excluded.last_ms, '
      'hits = excluded.hits, runs = runs + 1',
      [q, DateTime.now().millisecondsSinceEpoch, hits],
    );
  }

  Future<List<String>> recentQueries({int limit = 10}) async {
    final db = await _db;
    final rows = await db.query('search_history',
        columns: ['query'], orderBy: 'last_ms DESC', limit: limit);
    return [for (final r in rows) r['query'] as String];
  }

  Future<void> clearHistory() async => (await _db).delete('search_history');
}
