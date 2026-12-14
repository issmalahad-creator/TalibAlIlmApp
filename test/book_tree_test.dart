import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:talib_alilm_app/models/fiqh_tree.dart';
import 'package:talib_alilm_app/models/tashjeer.dart';
import 'package:talib_alilm_app/repositories/page_links_repository.dart';
import 'package:talib_alilm_app/screens/knowledge/tashjeer_screen.dart';
import 'package:talib_alilm_app/services/books/book_tree.dart';
import 'package:talib_alilm_app/services/books/offline_book_store.dart';

/// D3 (docs/WINDOWS_DESKTOP_PLAN.md): the trees inside the library — each
/// offline book's own contents as a tree that opens its pages, every tree
/// node with a page opening it, and «في التشجيرات» under a cited page.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final store = OfflineBookStore.instance;
  late Directory tmp;

  setUpAll(() async {
    tmp = await Directory.systemTemp.createTemp('book_tree_test');
    OfflineBookStore.rootDir = () async => tmp;
    OfflineBookStore.bundleOverride = rootBundle;
  });

  tearDownAll(() async {
    for (final b in await store.catalog()) {
      await store.reset(b.bookId);
    }
    await tmp.delete(recursive: true);
  });

  OfflineBook book({int volumes = 3}) => OfflineBook(
        key: 'k',
        bookId: 1,
        packId: 'book.k',
        asset: '',
        title: 'كتاب',
        shortTitle: 'كتاب',
        author: 'مؤلف',
        deathHijri: null,
        edition: '',
        pages: 10,
        volumes: volumes,
        firstPg: 1,
        schema: 1,
        provenance: '',
        excerptAnchors: const [],
      );

  test('headings nest under the last higher heading; volumes restart the nesting', () {
    final t = BookTree.fromToc(book(volumes: 2), const [
      BookTocRow(pg: 1, level: 0, title: 'أ', volume: 1, page: 5),
      BookTocRow(pg: 2, level: 1, title: 'أ١', volume: 1, page: 6),
      BookTocRow(pg: 3, level: 2, title: 'أ١١', volume: 1, page: 7),
      BookTocRow(pg: 4, level: 1, title: 'أ٢', volume: 1, page: 8),
      BookTocRow(pg: 5, level: 0, title: 'ب', volume: 1, page: 9),
      BookTocRow(pg: 6, level: 0, title: 'ج', volume: 2, page: 1),
      BookTocRow(pg: 7, level: 2, title: 'ج١', volume: 2, page: 2),
    ]);
    expect(t.science, BookTree.science);
    expect(t.turathBookId, 1);
    expect(t.root.children.map((n) => n.title), ['الجزء 1', 'الجزء 2']);
    final v1 = t.root.children.first;
    expect(v1.children.map((n) => n.title), ['أ', 'ب']);
    expect(v1.children.first.children.map((n) => n.title), ['أ١', 'أ٢']);
    expect(v1.children.first.children.first.children.single.title, 'أ١١');
    // a level that skips one still hangs under the last higher heading
    expect(t.root.children.last.children.single.children.single.title, 'ج١');
    expect(t.byId.values.where((n) => n.title == 'أ١١').single.locator, 'ج 1 ص 7');
    expect(t.byId.values.every((n) => n.pg != null), isTrue);
  });

  test('a book whose top headings are its volumes gets no volume nodes', () {
    final t = BookTree.fromToc(book(volumes: 2), const [
      BookTocRow(pg: 1, level: 0, title: 'المجلد الأول', volume: 1, page: 1),
      BookTocRow(pg: 2, level: 1, title: 'فصل', volume: 1, page: 2),
      BookTocRow(pg: 9, level: 0, title: 'المجلد الثاني', volume: 2, page: 1),
    ]);
    expect(t.root.children.map((n) => n.title), ['المجلد الأول', 'المجلد الثاني']);
  });

  test('a crowded trunk draws one level at a time', () {
    final t = BookTree.fromToc(book(volumes: 1), [
      for (var i = 0; i < 200; i++) BookTocRow(pg: i + 1, level: 0, title: 'ب$i', volume: 1, page: i + 1),
    ]);
    expect(TashjeerView.levelsFor(t.root), 1);
    expect(TashjeerView.levelsFor(t.root.children.first), 2);
  });

  test('the three real books: every toc heading is a node with its page', () async {
    for (final b in await store.catalog()) {
      final rows = await store.tocRows(b.bookId);
      final t = (await BookTree.load(b, store: store))!;
      final headings = t.byId.values.where((n) => n.id.startsWith('t')).toList();
      expect(headings.length, rows.length, reason: b.key);
      expect(headings.every((n) => n.pg != null && n.locator.contains('ص')), isTrue, reason: b.key);
      final top = t.root.children.length;
      expect(top, b.key == 'zad' ? 5 : b.volumes, reason: '${b.key}: its volumes are the first branches');
    }
  });

  testWidgets('a book tree: a heading with nothing under it opens its page at once', (t) async {
    await t.binding.setSurfaceSize(const Size(420, 900));
    addTearDown(() => t.binding.setSurfaceSize(null));
    final tree = BookTree.fromToc(book(volumes: 1), const [
      BookTocRow(pg: 3, level: 0, title: 'فصل في الصبر', volume: 1, page: 12),
    ]);
    final pushed = <Route<dynamic>>[];
    await t.pumpWidget(MaterialApp(
      navigatorObservers: [_Observer(pushed)],
      home: TashjeerScreen(asset: tree.id, tree: tree),
    ));
    await t.pump(const Duration(seconds: 2));
    expect(find.byKey(const ValueKey('tsj_rebuild')), findsNothing);
    pushed.clear();
    await t.tap(find.text('فصل في الصبر'));
    await t.pump();
    expect(pushed, hasLength(1));
    expect(pushed.single, isA<MaterialPageRoute<dynamic>>());
    // The reader it opened has nothing to read here: close it and its timers.
    await t.pumpWidget(const SizedBox());
    await t.pump(const Duration(minutes: 1));
  });

  test('page_links.json: every link points at a node that is in its tree', () async {
    final j = jsonDecode(File(PageLinksRepository.asset).readAsStringSync()) as Map<String, dynamic>;
    final pages = PageLinksRepository.parse(j);
    expect(pages, isNotEmpty);
    final tashjeer = <String, TashjeerTree>{};
    final fiqh = <String, FiqhTree>{};
    for (final e in pages.entries) {
      for (final l in e.value) {
        switch (l.kind) {
          case PageLinkKind.tashjeer:
            final t = tashjeer[l.asset] ??= TashjeerTree.fromJson(jsonDecode(File(l.asset).readAsStringSync()) as Map<String, dynamic>);
            final n = t.byId[l.nodeId]!;
            expect('${t.turathBookId}:${n.pg}', e.key);
            if (l.open != null) expect(t.byId[l.open], isNotNull);
          case PageLinkKind.fiqhChapter:
          case PageLinkKind.fiqhMasala:
            final t = fiqh[l.asset] ??= FiqhTree.fromJson(jsonDecode(File(l.asset).readAsStringSync()) as Map<String, dynamic>);
            final chapterId = l.kind == PageLinkKind.fiqhChapter ? l.nodeId : l.open!;
            final c = t.chapters.firstWhere((c) => c.id == chapterId);
            if (l.kind == PageLinkKind.fiqhMasala) expect(c.masail.any((m) => m.id == l.nodeId), isTrue);
        }
      }
    }
  });

  test("D3's «done when»: every Zad ruling knows its page in Zad and in al-Rawd, in book order", () {
    final idx = jsonDecode(File('assets/knowledge_trees/index.json').readAsStringSync()) as Map<String, dynamic>;
    for (final e in (idx['trees'] as List).cast<Map<String, dynamic>>()) {
      final t = FiqhTree.fromJson(jsonDecode(File(e['asset'] as String).readAsStringSync()) as Map<String, dynamic>);
      var zad = 0;
      for (final c in t.chapters) {
        expect(c.zadPage, isNotNull, reason: c.id);
        expect(c.zadPage!, greaterThanOrEqualTo(zad), reason: c.id);
        zad = c.zadPage!;
        var rawd = c.sharhPage;
        for (final m in c.masail) {
          expect(m.page, isNotNull, reason: m.id);
          expect(m.page!, greaterThanOrEqualTo(zad), reason: m.id);
          zad = m.page!;
          if (m.sharh == null) continue;
          expect(m.rawdPage, isNotNull, reason: m.id);
          expect(m.rawdPage!, greaterThanOrEqualTo(rawd), reason: m.id);
          rawd = m.rawdPage!;
        }
      }
    }
  });

  test('the repository finds a cited page and nothing on an uncited one', () async {
    PageLinksRepository.reset();
    final repo = PageLinksRepository();
    final j = jsonDecode(File(PageLinksRepository.asset).readAsStringSync()) as Map<String, dynamic>;
    final key = (j['pages'] as Map<String, dynamic>).keys.first.split(':').map(int.parse).toList();
    expect(await repo.at(key[0], key[1]), isNotEmpty);
    expect(await repo.at(1, 999999), isEmpty);
  });
}

class _Observer extends NavigatorObserver {
  _Observer(this.pushed);
  final List<Route<dynamic>> pushed;
  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) => pushed.add(route);
}
