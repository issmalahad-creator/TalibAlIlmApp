import '../../models/tashjeer.dart';
import 'offline_book_store.dart';

/// D3 (docs/WINDOWS_DESKTOP_PLAN.md): a full offline book's own table of
/// contents drawn as a mushajjar on the shared map, every node opening its
/// printed page. Nothing is authored: the titles are the edition's own
/// headings; the only words added are the volume labels «الجزء ١…» when the
/// edition's headings don't already start with its volumes.
///
/// Built on first open of the tree from the book pack (a few thousand rows
/// at most, al-Bidaya's 2,500), held only while its screen is open.
abstract final class BookTree {
  static const science = 'book';

  /// Reads the toc from the pack; null when the book is not on this device.
  static Future<TashjeerTree?> load(OfflineBook book, {OfflineBookStore? store}) async {
    final rows = await (store ?? OfflineBookStore.instance).tocRows(book.bookId);
    if (rows.isEmpty) return null;
    return fromToc(book, rows);
  }

  static String _locator(int? vol, int? page, {required bool volumes}) =>
      [if (volumes && vol != null) 'ج $vol', if (page != null) 'ص $page'].join(' ');

  /// The pure part, for tests: toc rows (in book order) → a tree. A heading
  /// hangs under the last heading of a higher level; with volumes, every
  /// volume restarts the nesting.
  static TashjeerTree fromToc(OfflineBook book, List<BookTocRow> rows) {
    final multi = book.volumes > 1;
    final topLevel = rows.where((r) => r.level == 0).length;
    // Zad al-Ma'ad's own top headings ARE its five volumes; Madarij's and
    // al-Bidaya's are not, so their volumes become the first branches.
    final byVolume = multi && topLevel > book.volumes;
    const rootId = 'book';
    final nodes = <Map<String, dynamic>>[
      {'id': rootId, 'parent': null, 'title': book.title, 'quote': '', 'locator': '', 'source_ref_id': 'src:book', 'pg': book.firstPg},
    ];
    final stack = <(int, String)>[];
    int? lastVol;
    String? volumeNode;
    for (final (i, r) in rows.indexed) {
      final vol = r.volume ?? lastVol;
      if (byVolume && vol != null && vol != lastVol) {
        volumeNode = 'v$vol';
        stack.clear();
        nodes.add({
          'id': volumeNode,
          'parent': rootId,
          'title': 'الجزء $vol',
          'quote': '',
          'locator': _locator(vol, r.page, volumes: true),
          'source_ref_id': 'src:book',
          'pg': r.pg,
        });
      }
      lastVol = vol;
      while (stack.isNotEmpty && stack.last.$1 >= r.level) {
        stack.removeLast();
      }
      final id = 't$i';
      nodes.add({
        'id': id,
        'parent': stack.isNotEmpty ? stack.last.$2 : (volumeNode ?? rootId),
        'title': r.title,
        'quote': '',
        'locator': _locator(vol, r.page, volumes: multi),
        'source_ref_id': 'src:book',
        'pg': r.pg,
      });
      stack.add((r.level, id));
    }
    return TashjeerTree.fromJson({
      'id': 'book.${book.key}',
      'title': book.shortTitle,
      'science': science,
      'turath_book_id': book.bookId,
      'sources': [
        {'id': 'src:book', 'name': book.title, 'author': book.author, 'edition': book.edition},
      ],
      'nodes': nodes,
    });
  }
}
