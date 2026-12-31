import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:isolate';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import '../../models/turath_models.dart';
import 'arabic_search_normalizer.dart';

/// One full book shipped as an offline pack (Phase D2,
/// docs/WINDOWS_DESKTOP_PLAN.md). [bookId] is the Shamela / turath.io id,
/// the same id the Turath reader, its annotations and the study notebook
/// use, so an offline book is simply a Turath book that needs no network.
@immutable
class OfflineBook {
  final String key;
  final int bookId;
  final String packId;
  final String asset;
  final String title;
  final String shortTitle;
  final String author;
  final int? deathHijri;
  final String edition;
  final int pages;
  final int volumes;
  final int firstPg;
  final int schema;
  final String provenance;

  /// For the excerpt the app already had of this book (Zad vol. 1,
  /// Madarij part 1): the page id where each section starts, in section
  /// order; null where no exact match was found (no guessed page).
  final List<int?> excerptAnchors;

  const OfflineBook({
    required this.key,
    required this.bookId,
    required this.packId,
    required this.asset,
    required this.title,
    required this.shortTitle,
    required this.author,
    required this.deathHijri,
    required this.edition,
    required this.pages,
    required this.volumes,
    required this.firstPg,
    required this.schema,
    required this.provenance,
    required this.excerptAnchors,
  });

  factory OfflineBook.fromJson(Map<String, dynamic> j) => OfflineBook(
        key: j['key'] as String,
        bookId: j['book_id'] as int,
        packId: j['pack'] as String,
        asset: j['asset'] as String,
        title: j['title'] as String,
        shortTitle: j['short_title'] as String? ?? j['title'] as String,
        author: j['author'] as String,
        deathHijri: j['death_hijri'] as int?,
        edition: j['edition'] as String? ?? '',
        pages: j['pages'] as int,
        volumes: j['volumes'] as int? ?? 1,
        firstPg: j['first_pg'] as int? ?? 1,
        schema: j['schema'] as int? ?? 1,
        provenance: j['provenance'] as String? ?? '',
        excerptAnchors: ((j['excerpt_anchors'] as List?) ?? const []).map((e) => e as int?).toList(),
      );

  /// The page on al-Maktaba al-Shamela (the pack's page ids are Shamela's).
  String shamelaUrl(int pg) => 'https://shamela.ws/book/$bookId/$pg';
}

/// One table-of-contents entry of an offline book, with where it is printed.
@immutable
class BookTocRow {
  final int pg;
  final int level;
  final String title;
  final int? volume;
  final int? page;

  const BookTocRow({required this.pg, required this.level, required this.title, this.volume, this.page});
}

/// A search hit inside an offline book.
@immutable
class OfflineSearchHit {
  final OfflineBook book;
  final int pg;
  final int? volume;
  final int? printedPage;
  final String heading;
  final String snippet;

  /// Character range of the match inside [snippet], for highlighting.
  final (int, int)? match;
  final double rank;

  const OfflineSearchHit({
    required this.book,
    required this.pg,
    required this.volume,
    required this.printedPage,
    required this.heading,
    required this.snippet,
    required this.match,
    required this.rank,
  });
}

/// Reads the offline book packs: lazy, read-only SQLite files with an FTS5
/// index (see `tool/build_book_packs.py` for the schema).
///
/// Where a book comes from (same code in both flavors):
/// - `full` bundles `assets/books/packs/<key>.sqlite.gz`; the first time the
///   book is opened it is unpacked once to app support (`books/`).
/// - `lite` gets the same file as the `book.<key>` content pack; its
///   installer ([installFromGzip]) unpacks it to the same path.
///
/// Nothing here runs at startup. SQLite is opened through
/// `sqflite_common_ffi` (the bundled sqlite3 with FTS5) on every platform,
/// including Android, whose system SQLite may lack FTS5.
class OfflineBookStore {
  OfflineBookStore._();
  static final OfflineBookStore instance = OfflineBookStore._();

  static const catalogAsset = 'assets/books/books_catalog.json';

  /// Tests point this at a temp folder and a fake asset loader.
  @visibleForTesting
  static Future<Directory> Function() rootDir = _defaultRoot;
  @visibleForTesting
  static AssetBundle? bundleOverride;
  @visibleForTesting
  static DatabaseFactory? factoryOverride;

  AssetBundle get _bundle => bundleOverride ?? rootBundle;
  DatabaseFactory get _factory => factoryOverride ?? databaseFactoryFfi;

  List<OfflineBook>? _catalog;
  final Map<int, Future<Database?>> _open = {};
  final Map<int, ValueNotifier<bool>> _preparing = {};

  static Future<Directory> _defaultRoot() async => Directory(p.join((await getApplicationSupportDirectory()).path, 'books'));

  /// Every book that has a pack, whether or not it is on this device. Small
  /// bundled JSON, read once.
  Future<List<OfflineBook>> catalog() async {
    final c = _catalog;
    if (c != null) return c;
    try {
      final raw = await _bundle.loadString(catalogAsset);
      final books = ((jsonDecode(raw) as Map<String, dynamic>)['books'] as List)
          .map((b) => OfflineBook.fromJson(b as Map<String, dynamic>))
          .toList();
      return _catalog = books;
    } catch (e) {
      debugPrint('OfflineBookStore: no catalog ($e)');
      return _catalog = const [];
    }
  }

  Future<OfflineBook?> byId(int bookId) async {
    for (final b in await catalog()) {
      if (b.bookId == bookId) return b;
    }
    return null;
  }

  Future<OfflineBook?> byKey(String key) async {
    for (final b in await catalog()) {
      if (b.key == key) return b;
    }
    return null;
  }

  /// True while a bundled book is being unpacked on first open (screens show
  /// «جاري تجهيز الكتاب…»).
  ValueListenable<bool> preparing(int bookId) => _preparing.putIfAbsent(bookId, () => ValueNotifier(false));

  static Future<File> fileFor(OfflineBook book) async => File(p.join((await rootDir()).path, '${book.key}.s${book.schema}.sqlite'));

  /// Whether the book can be read here with no network: unpacked already, or
  /// bundled in this build. Does not load the asset.
  Future<bool> isAvailable(int bookId) => _guard(false, () async {
        final book = await byId(bookId);
        if (book == null) return false;
        if (await (await fileFor(book)).exists()) return true;
        return isBundled(book);
      });

  /// The offline path must never break the online one: any failure here
  /// (no app-support dir, a damaged file) reads as «not offline».
  static Future<T> _guard<T>(T fallback, Future<T> Function() body) async {
    try {
      return await body();
    } catch (e) {
      debugPrint('OfflineBookStore: $e');
      return fallback;
    }
  }

  Future<bool> isBundled(OfflineBook book) async {
    try {
      final manifest = await AssetManifest.loadFromAssetBundle(_bundle);
      return manifest.listAssets().contains(book.asset);
    } catch (_) {
      return false;
    }
  }

  /// The book's database, opening (and in `full`, unpacking) it on first
  /// use; null when it is neither unpacked nor bundled (lite, not yet
  /// downloaded).
  Future<Database?> database(int bookId) => _guard<Database?>(null, () => _database(bookId));

  Future<Database?> _database(int bookId) {
    final pending = _open[bookId];
    if (pending != null) return pending;
    final f = _openBook(bookId);
    _open[bookId] = f;
    // A failed open is not cached: the next call tries again.
    f.then((db) {
      if (db == null) _open.remove(bookId);
    });
    return f;
  }

  Future<Database?> _openBook(int bookId) async {
    final book = await byId(bookId);
    if (book == null) return null;
    final file = await fileFor(book);
    if (!await file.exists()) {
      if (!await isBundled(book)) return null;
      final busy = _preparing.putIfAbsent(bookId, () => ValueNotifier(false));
      busy.value = true;
      try {
        await _unpackAsset(book, file);
      } catch (e) {
        debugPrint('OfflineBookStore: unpack ${book.key} failed ($e)');
        return null;
      } finally {
        busy.value = false;
      }
    }
    try {
      final db = await _factory.openDatabase(file.path, options: OpenDatabaseOptions(readOnly: true, singleInstance: false));
      final rows = await db.rawQuery("SELECT v FROM meta WHERE k = 'schema'");
      if (rows.isEmpty || int.tryParse('${rows.first['v']}') != book.schema) {
        await db.close();
        await file.delete();
        return null;
      }
      return db;
    } catch (e) {
      debugPrint('OfflineBookStore: open ${book.key} failed ($e)');
      return null;
    }
  }

  Future<void> _unpackAsset(OfflineBook book, File target) async {
    final data = await _bundle.load(book.asset);
    await target.parent.create(recursive: true);
    final gz = File('${target.path}.gz.part');
    await gz.writeAsBytes(data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes), flush: true);
    try {
      await installFromGzip(gz, target);
    } finally {
      if (await gz.exists()) await gz.delete();
    }
  }

  /// Unpacks a downloaded or bundled `.sqlite.gz` to [target], streaming in a
  /// background isolate, and swaps it in atomically.
  static Future<void> installFromGzip(File gz, File target) async {
    final src = gz.path, out = '${target.path}.part';
    await Isolate.run(() async {
      await File(src).openRead().transform(gzip.decoder).pipe(File(out).openWrite());
    });
    if (await target.exists()) await target.delete();
    await File(out).rename(target.path);
  }

  /// Closes and deletes an unpacked book (pack uninstall).
  Future<void> remove(OfflineBook book) async {
    final pending = _open.remove(book.bookId);
    final db = pending == null ? null : await pending;
    await db?.close();
    final file = await fileFor(book);
    if (await file.exists()) await file.delete();
  }

  /// Forgets open handles (after a pack install, so the new file is opened).
  Future<void> reset(int bookId) async {
    final pending = _open.remove(bookId);
    final db = pending == null ? null : await pending;
    await db?.close();
  }

  // ------------------------------------------------------------- reading

  /// The page as the Turath reader expects it; null if this book is not
  /// offline here or has no such page id.
  Future<TurathPage?> page(int bookId, int pg) async {
    final db = await database(bookId);
    if (db == null) return null;
    final rows = await db.rawQuery('SELECT vol, page, headings, text FROM pages WHERE pg = ?', [pg]);
    if (rows.isEmpty) return null;
    final r = rows.first;
    return TurathPage(
      bookId: bookId,
      pageNumber: (r['page'] as int?) ?? 0,
      volume: '${r['vol'] ?? ''}',
      text: r['text'] as String,
      headings: ((jsonDecode(r['headings'] as String? ?? '[]') as List).map((h) => '$h')).toList(),
    );
  }

  /// The printed volume and page of a page id, for citations.
  Future<(int?, int?)?> printedRef(int bookId, int pg) async {
    final db = await database(bookId);
    if (db == null) return null;
    final rows = await db.rawQuery('SELECT vol, page FROM pages WHERE pg = ?', [pg]);
    if (rows.isEmpty) return null;
    return (rows.first['vol'] as int?, rows.first['page'] as int?);
  }

  /// The next (step > 0) or previous page id that exists. Page ids have gaps
  /// (al-Bidaya: pages Shamela inserts that the edition lacks).
  Future<int?> adjacent(int bookId, int pg, int step) async {
    final db = await database(bookId);
    if (db == null) return null;
    final rows = step > 0
        ? await db.rawQuery('SELECT pg FROM pages WHERE pg > ? ORDER BY pg ASC LIMIT 1', [pg])
        : await db.rawQuery('SELECT pg FROM pages WHERE pg < ? ORDER BY pg DESC LIMIT 1', [pg]);
    return rows.isEmpty ? null : rows.first['pg'] as int;
  }

  /// Table of contents in the shape the Turath book screen already shows.
  Future<TurathBook?> bookInfo(int bookId) async {
    final book = await byId(bookId);
    final db = await database(bookId);
    if (book == null || db == null) return null;
    final rows = await db.rawQuery('SELECT pg, level, title FROM toc ORDER BY id');
    final vols = await db.rawQuery('SELECT DISTINCT vol FROM pages WHERE vol IS NOT NULL ORDER BY vol');
    return TurathBook(
      id: bookId,
      name: book.title,
      info: '${book.author}\n${book.edition}\n${book.provenance}',
      volumes: vols.map((v) => '${v['vol']}').toList(),
      indexes: rows
          .map((r) => TurathIndexEntry(title: r['title'] as String, page: r['pg'] as int, level: (r['level'] as int) + 1))
          .toList(),
    );
  }

  /// D3: the table of contents with each entry's printed volume and page
  /// (the toc's page id may be one the edition lacks: then the next page).
  Future<List<BookTocRow>> tocRows(int bookId) async {
    final db = await database(bookId);
    if (db == null) return const [];
    final rows = await db.rawQuery(
      'SELECT t.pg AS pg, t.level AS level, t.title AS title, '
      '(SELECT vol FROM pages WHERE pg >= t.pg ORDER BY pg LIMIT 1) AS vol, '
      '(SELECT page FROM pages WHERE pg >= t.pg ORDER BY pg LIMIT 1) AS page '
      'FROM toc t ORDER BY t.id',
    );
    return [
      for (final r in rows)
        BookTocRow(pg: r['pg'] as int, level: r['level'] as int, title: r['title'] as String, volume: r['vol'] as int?, page: r['page'] as int?),
    ];
  }

  // ------------------------------------------------------------- search

  /// Builds the FTS5 MATCH expression: every word must appear (AND), each
  /// quoted so no word is read as an operator. A query in «» or "" is a
  /// phrase. With [prefix], each word also matches longer words that start
  /// with it (FTS5 prefix query: «توب» finds «توبة», not «التوبة»).
  static String? matchExpression(String query, {bool prefix = false}) {
    final trimmed = query.trim();
    final phrase = trimmed.length > 2 &&
        ((trimmed.startsWith('"') && trimmed.endsWith('"')) || (trimmed.startsWith('«') && trimmed.endsWith('»')));
    final words = arabicSearchNormalize(trimmed).split(' ').where((w) => w.isNotEmpty).toList();
    if (words.isEmpty) return null;
    if (phrase) return '"${words.join(' ')}"';
    return words.map((w) => prefix ? '"$w"*' : '"$w"').join(' ');
  }

  /// Searches the given books (default: every offline book present here),
  /// best matches first. Returns [] when nothing is offline.
  Future<List<OfflineSearchHit>> search(String query, {Iterable<int>? bookIds, bool prefix = false, int limit = 60}) async {
    final expr = matchExpression(query, prefix: prefix);
    if (expr == null) return const [];
    final needles = arabicSearchNormalize(query).split(' ').where((w) => w.isNotEmpty).toList();
    final ids = bookIds?.toList() ?? [for (final b in await catalog()) b.bookId];
    final hits = <OfflineSearchHit>[];
    for (final id in ids) {
      final book = await byId(id);
      final db = await database(id);
      if (book == null || db == null) continue;
      final rows = await db.rawQuery(
        'SELECT p.pg, p.vol, p.page, p.headings, p.text, f.rank AS rank '
        'FROM pages_fts f JOIN pages p ON p.pg = f.rowid WHERE pages_fts MATCH ? ORDER BY f.rank LIMIT ?',
        [expr, limit],
      );
      for (final r in rows) {
        final heads = (jsonDecode(r['headings'] as String? ?? '[]') as List).map((h) => '$h').toList();
        final (snippet, match) = makeSnippet(r['text'] as String, needles, prefix: prefix);
        hits.add(OfflineSearchHit(
          book: book,
          pg: r['pg'] as int,
          volume: r['vol'] as int?,
          printedPage: r['page'] as int?,
          heading: heads.isEmpty ? '' : heads.last,
          snippet: snippet,
          match: match,
          rank: (r['rank'] as num?)?.toDouble() ?? 0,
        ));
      }
    }
    hits.sort((a, b) => a.rank.compareTo(b.rank)); // bm25: lower is better
    return hits.length > limit ? hits.sublist(0, limit) : hits;
  }

  /// About [radius] characters of raw text either side of the first
  /// matched word, cut at spaces, with the match's range inside it.
  static (String, (int, int)?) makeSnippet(String text, List<String> needles, {bool prefix = false, int radius = 90}) {
    // One normalizing pass over the page serves the phrase and every word.
    final norm = NormalizedText(text);
    (int, int)? at = needles.length > 1 ? norm.find(needles.join(' ')) : null;
    for (final w in at == null ? needles : const <String>[]) {
      at = norm.find(w);
      if (at != null) break;
    }
    final flat = text.replaceAll('\n', ' ');
    if (at == null) {
      final cut = flat.length > radius * 2 ? '${flat.substring(0, radius * 2)}…' : flat;
      return (cut, null);
    }
    var start = (at.$1 - radius).clamp(0, flat.length);
    var end = (at.$2 + radius).clamp(0, flat.length);
    if (start > 0) {
      final sp = flat.indexOf(' ', start);
      if (sp >= 0 && sp < at.$1) start = sp + 1;
    }
    if (end < flat.length) {
      final sp = flat.lastIndexOf(' ', end);
      if (sp > at.$2) end = sp;
    }
    final lead = start > 0 ? '…' : '';
    final tail = end < flat.length ? '…' : '';
    final snippet = '$lead${flat.substring(start, end)}$tail';
    final offset = lead.length - start;
    return (snippet, (at.$1 + offset, at.$2 + offset));
  }
}
