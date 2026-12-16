import 'knowledge_tree_node.dart';

/// A mushajjar (docs/quran/TASHJEER_LIBRARY.md T1): a classical matn's own
/// divisions as a tree, every node a verbatim quote with its printed page.
/// Built by `tool/knowledge/build_tashjeer.py` into
/// `assets/knowledge_trees/tashjeer_<id>.json` — one format for every
/// science, drawn by the one `KnowledgeTree3D`.
class TashjeerSource {
  const TashjeerSource({required this.id, required this.name, required this.author, this.edition, this.notes});

  final String id;
  final String name;
  final String author;
  final String? edition;
  final String? notes;

  factory TashjeerSource.fromJson(Map<String, dynamic> j) => TashjeerSource(
    id: j['id'] as String,
    name: j['name'] as String,
    author: j['author'] as String,
    edition: j['edition'] as String?,
    notes: j['notes'] as String?,
  );
}

class TashjeerNode implements KnowledgeTreeNode {
  TashjeerNode({
    required this.id,
    required this.title,
    required this.depth,
    this.parentId,
    this.rel,
    required this.quote,
    required this.locator,
    required this.sourceRefId,
    this.kind,
    this.opens = const [],
    this.pg,
  });

  @override
  final String id;
  @override
  final String title;
  @override
  final int depth;
  @override
  final String? parentId;

  /// The science's own word for the edge from the parent (أقسامه، أنواعه…).
  final String? rel;

  /// The matn's words, verbatim, and where they are («ص 722»).
  final String quote;
  final String locator;
  final String sourceRefId;

  /// The Turath reader's page id (`pg`) of the quote — where a study note
  /// on it is filed (MIZAN_AL_KALAM_DESIGN.md §9-٣). Null on headings.
  final int? pg;

  /// A grouping heading of ours, with no quote of its own («ألفاظه وحدود معناها»).
  bool get isHeading => quote.isEmpty;

  /// JAWAMI_AL_KALIM_DESIGN.md §3: qism (a division he states) · qawl (a
  /// view he reports, attributed) · manzila (its standing) · isnad. Null in
  /// the matn trees.
  final String? kind;

  /// Trees this node opens — «مدار الدين» → the hadiths an imam named.
  final List<String> opens;

  @override
  final List<TashjeerNode> children = [];

  /// Every node below this one.
  int get descendants => children.fold(0, (s, c) => s + 1 + c.descendants);
}

class TashjeerTree {
  TashjeerTree({
    required this.id,
    required this.title,
    required this.science,
    required this.sources,
    required this.root,
    required this.byId,
    this.turathBookId,
  });

  final String id;
  final String title;
  final String science;
  final Map<String, TashjeerSource> sources;
  final TashjeerNode root;
  final Map<String, TashjeerNode> byId;

  /// The Turath book the quotes come from (its `book_id`).
  final int? turathBookId;

  /// Parses the built asset. Throws [FormatException] on a malformed tree
  /// (no single root, a parent that does not exist) — a broken asset must
  /// fail loudly in tests, never draw half a tree.
  factory TashjeerTree.fromJson(Map<String, dynamic> j) {
    final rows = (j['nodes'] as List).cast<Map<String, dynamic>>();
    final parentOf = {for (final r in rows) r['id'] as String: r['parent'] as String?};
    final roots = rows.where((r) => r['parent'] == null).toList();
    if (roots.length != 1) throw FormatException('tashjeer ${j['id']}: ${roots.length} roots');
    final byId = <String, TashjeerNode>{};
    int depthOf(String id) {
      var d = 0;
      for (var p = parentOf[id]; p != null; p = parentOf[p]) {
        if (!parentOf.containsKey(p)) throw FormatException('tashjeer ${j['id']}: unknown parent $p');
        if (++d > 64) throw FormatException('tashjeer ${j['id']}: cycle at $id');
      }
      return d;
    }

    for (final r in rows) {
      final id = r['id'] as String;
      byId[id] = TashjeerNode(
        id: id,
        title: r['title'] as String,
        depth: depthOf(id),
        parentId: r['parent'] as String?,
        rel: r['rel'] as String?,
        quote: r['quote'] as String,
        locator: r['locator'] as String,
        sourceRefId: r['source_ref_id'] as String,
        kind: r['kind'] as String?,
        opens: [for (final o in (r['opens'] as List? ?? const [])) o as String],
        pg: r['pg'] as int?,
      );
    }
    for (final r in rows) {
      final p = r['parent'] as String?;
      if (p != null) byId[p]!.children.add(byId[r['id']]!);
    }
    return TashjeerTree(
      id: j['id'] as String,
      title: j['title'] as String,
      science: j['science'] as String,
      sources: {
        for (final s in (j['sources'] as List).cast<Map<String, dynamic>>()) s['id'] as String: TashjeerSource.fromJson(s),
      },
      root: byId[roots.single['id']]!,
      byId: byId,
      turathBookId: j['turath_book_id'] as int?,
    );
  }

  /// From the root down to [id] (both included) — the screen's breadcrumb.
  List<TashjeerNode> pathTo(String id) {
    final out = <TashjeerNode>[];
    for (TashjeerNode? n = byId[id]; n != null; n = n.parentId == null ? null : byId[n.parentId]) {
      out.insert(0, n);
    }
    return out;
  }
}

/// What the map draws: [focus] as the trunk and [levels] levels below it.
/// A long matn (نخبة الفكر is 6 deep) never shrinks to unreadable text —
/// a deeper branch opens on its own («افتح هذا الفرع»).
class TashjeerView implements KnowledgeTreeNode {
  TashjeerView._(this.node, this.depth, this.children, this.hidden);

  /// Two levels below the trunk, unless that would draw more than [most]
  /// nodes (a volume of al-Bidaya under the book's root): then one, and each
  /// branch opens on its own.
  static int levelsFor(TashjeerNode focus, {int most = 160}) {
    final two = focus.children.fold<int>(0, (s, c) => s + 1 + c.children.length);
    return two <= most ? 2 : 1;
  }

  factory TashjeerView.of(TashjeerNode focus, {int levels = 2}) {
    TashjeerView build(TashjeerNode n, int d) {
      if (d >= levels) return TashjeerView._(n, d, const [], n.descendants);
      return TashjeerView._(n, d, [for (final c in n.children) build(c, d + 1)], 0);
    }

    return build(focus, 0);
  }

  final TashjeerNode node;

  /// Nodes below this one that the current view does not draw.
  final int hidden;

  @override
  String get id => node.id;
  @override
  String get title => node.title;
  @override
  final int depth;
  @override
  String? get parentId => depth == 0 ? null : node.parentId;
  @override
  final List<TashjeerView> children;
}

/// One row of `assets/knowledge_trees/tashjeer_index.json`.
class TashjeerIndexEntry {
  const TashjeerIndexEntry({required this.id, required this.title, required this.science, required this.asset, required this.nodes, required this.source, required this.author, this.hadith});

  final String id;
  final String title;
  final String science;
  final String asset;
  final int nodes;
  final String source;
  final String author;

  /// The hadith number (Nawawi/Ibn Rajab) a «جوامع الكلم» tree explains.
  final int? hadith;

  factory TashjeerIndexEntry.fromJson(Map<String, dynamic> j) => TashjeerIndexEntry(
    id: j['id'] as String,
    title: j['title'] as String,
    science: j['science'] as String,
    asset: j['asset'] as String,
    nodes: (j['nodes'] as num).toInt(),
    source: j['source'] as String,
    author: j['author'] as String,
    hadith: (j['hadith'] as num?)?.toInt(),
  );
}
