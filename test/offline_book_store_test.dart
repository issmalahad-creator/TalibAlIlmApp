import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:talib_alilm_app/services/books/arabic_search_normalizer.dart';
import 'package:talib_alilm_app/services/books/offline_book_store.dart';

/// D2: the real book packs (assets/books/packs) open, read, page and search
/// with FTS5 through sqflite_common_ffi, the same path the app uses.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final store = OfflineBookStore.instance;
  late Directory tmp;

  setUpAll(() async {
    tmp = await Directory.systemTemp.createTemp('books_test');
    OfflineBookStore.rootDir = () async => tmp;
    OfflineBookStore.bundleOverride = rootBundle;
  });

  tearDownAll(() async {
    for (final b in await store.catalog()) {
      await store.reset(b.bookId);
    }
    await tmp.delete(recursive: true);
  });

  test('catalog lists the three books with provenance and anchors', () async {
    final books = await store.catalog();
    expect(books.map((b) => b.bookId), containsAll([8370, 21713, 4445]));
    final zad = (await store.byKey('zad'))!;
    expect(zad.provenance, contains('المكتبة الشاملة'));
    expect(zad.excerptAnchors.whereType<int>().length, greaterThan(50));
  });

  test('Madarij: first page is ج1 ص27 and the TOC opens with هداية القرآن', () async {
    expect(await store.isAvailable(8370), isTrue);
    final page = (await store.page(8370, 1))!;
    expect(page.volume, '1');
    expect(page.pageNumber, 27);
    expect(arabicSearchNormalize(page.text), contains('بسم الله الرحمن الرحيم'));
    final info = (await store.bookInfo(8370))!;
    expect(info.indexes.first.title, 'هداية القرآن');
    expect(info.volumes, ['1', '2', '3']);
  });

  test('al-Bidaya: page id 12004 is ج18 ص523 (Shamela link), and ids skip gaps', () async {
    expect(await store.printedRef(4445, 12004), (18, 523));
    expect(store.page(4445, 12004), completion(isNotNull));
    // The first ids of vol. 2 are offset: stepping must land on real pages.
    final next = await store.adjacent(4445, 3549, 1);
    expect(next, 3550);
    expect(await store.printedRef(4445, 3550), (7, 51));
    final b = (await store.byId(4445))!;
    expect(b.shamelaUrl(12004), 'https://shamela.ws/book/4445/12004');
  });

  test('a downloaded book installs on a new device, where the books folder does not exist yet', () async {
    final target = File('${tmp.path}/new/books/madarij.sqlite');
    await OfflineBookStore.installFromGzip(File('assets/books/packs/madarij.sqlite.gz'), target);
    expect(String.fromCharCodes((await target.readAsBytes()).take(15)), 'SQLite format 3');
  });

  test('FTS5 search finds a phrase across books with a highlighted snippet', () async {
    final hits = await store.search('«التوبة النصوح»');
    expect(hits, isNotEmpty);
    expect(hits.map((h) => h.book.key).toSet(), contains('madarij'));
    final h = hits.first;
    expect(h.match, isNotNull);
    expect(arabicSearchNormalize(h.snippet.substring(h.match!.$1, h.match!.$2)), 'التوبه النصوح');
    expect(h.volume, isNotNull);
    expect(h.printedPage, isNotNull);
  });

  test('search in one book only, and empty queries', () async {
    final hits = await store.search('الهجرة', bookIds: [21713]);
    expect(hits, isNotEmpty);
    expect(hits.every((h) => h.book.bookId == 21713), isTrue);
    expect(await store.search('  ،،  '), isEmpty);
  });

  test('match expression quotes words and supports phrase and prefix', () {
    expect(OfflineBookStore.matchExpression('التوبة النصوح'), '"التوبه" "النصوح"');
    expect(OfflineBookStore.matchExpression('"التوبة النصوح"'), '"التوبه النصوح"');
    expect(OfflineBookStore.matchExpression('توب', prefix: true), '"توب"*');
    expect(OfflineBookStore.matchExpression('AND OR'), isNull);
  });
}
