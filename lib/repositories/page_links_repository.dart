import 'dart:convert';

import 'package:flutter/services.dart' show AssetBundle, rootBundle;

/// What a tree node is, for the reader's «في التشجيرات» row.
enum PageLinkKind { tashjeer, fiqhChapter, fiqhMasala }

/// One tree node that cites a book page (D3, docs/WINDOWS_DESKTOP_PLAN.md):
/// the reverse of «every node opens its page».
class PageLink {
  const PageLink({required this.asset, required this.treeTitle, required this.nodeId, required this.label, required this.kind, this.open});

  final String asset;
  final String treeTitle;
  final String nodeId;

  /// The node's title; for a ruling, its first words (the text is in the tree).
  final String label;
  final PageLinkKind kind;

  /// A mushajjar: the node its screen opens as the trunk. A ruling: its chapter.
  final String? open;
}

/// Reads `assets/knowledge_trees/page_links.json` (built from the shipped
/// trees by tool/knowledge/build_page_links.py, ~120 KB): loaded on the
/// first reader page that asks, never at launch, then kept — one small map.
class PageLinksRepository {
  PageLinksRepository({AssetBundle? bundle}) : _bundle = bundle ?? rootBundle;

  static const asset = 'assets/knowledge_trees/page_links.json';
  static Map<String, List<PageLink>>? _pages;
  static Future<Map<String, List<PageLink>>>? _loading;

  final AssetBundle _bundle;

  /// For tests.
  static void reset() {
    _pages = null;
    _loading = null;
  }

  static Map<String, List<PageLink>> parse(Map<String, dynamic> j) {
    final trees = [for (final t in j['trees'] as List) (t as List).cast<String>()];
    PageLinkKind kind(String k) => switch (k) {
          't' => PageLinkKind.tashjeer,
          'c' => PageLinkKind.fiqhChapter,
          _ => PageLinkKind.fiqhMasala,
        };
    return {
      for (final e in (j['pages'] as Map<String, dynamic>).entries)
        e.key: [
          for (final r in (e.value as List).cast<List>())
            PageLink(
              asset: trees[r[0] as int][0],
              treeTitle: trees[r[0] as int][1],
              nodeId: r[1] as String,
              label: r[2] as String,
              kind: kind(r[3] as String),
              open: r.length > 4 ? r[4] as String? : null,
            ),
        ],
    };
  }

  /// The tree nodes that cite page [pg] of book [bookId] (Turath page ids).
  Future<List<PageLink>> at(int bookId, int pg) async {
    final pages = _pages ?? await (_loading ??= _bundle.loadString(asset).then((raw) => _pages = parse(jsonDecode(raw) as Map<String, dynamic>)));
    return pages['$bookId:$pg'] ?? const [];
  }
}
