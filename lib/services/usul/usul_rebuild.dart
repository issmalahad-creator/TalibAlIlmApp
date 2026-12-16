import '../../models/knowledge_tree_node.dart';
import '../../repositories/usul_tree_repository.dart';

/// U6 of docs/quran/USUL_TAFSIR_TREE.md — «أعد بناء الشجرة»: each parent
/// node with children is one recall card («أقسام أصول التفسير»,
/// «أنواع اختلاف السلف في التفسير»…). The student recalls the children,
/// uncovers them, and rates themself; the card then lives in the existing
/// `KnowledgeReviewRepository` station engine — no third review engine,
/// no score, no multiple choice.
class TreeRecallGroup {
  const TreeRecallGroup({required this.parent, required this.prompt, required this.itemId});

  final KnowledgeTreeNode parent;

  /// «أقسام أصول التفسير» — the science's own word for the edge + the parent.
  final String prompt;

  /// Stable id in `knowledge_review_progress` (under the tree's review type).
  final int itemId;

  List<KnowledgeTreeNode> get children => parent.children;
}

/// The usul tree's cards (U6) — the same model every tree uses.
typedef UsulRebuildGroup = TreeRecallGroup;

const usulReviewType = 'usul_tree';

/// Every recall card of any knowledge tree, in reading order (root first):
/// one per node that has children. [relOf] gives the edge word (أقسامه،
/// أنواعه…) that heads the prompt; [itemIdOf] the stable review id.
List<TreeRecallGroup> treeRecallGroups(
  KnowledgeTreeNode root, {
  required String? Function(KnowledgeTreeNode node) relOf,
  required int Function(KnowledgeTreeNode node) itemIdOf,
}) {
  final out = <TreeRecallGroup>[];
  void visit(KnowledgeTreeNode n) {
    if (n.children.isNotEmpty) {
      out.add(
        TreeRecallGroup(
          parent: n,
          prompt: '${relNoun(relOf(n.children.first))} ${n.title}'.trim(),
          itemId: itemIdOf(n),
        ),
      );
    }
    n.children.forEach(visit);
  }

  visit(root);
  return out;
}

/// Every usul recall card, in the tree's reading order (root first).
List<UsulRebuildGroup> usulRebuildGroups(UsulTreeNode root) =>
    treeRecallGroups(root, relOf: (n) => (n as UsulTreeNode).rel, itemIdOf: (n) => usulItemId(n.id));

/// «أقسامه» → «أقسام»: the edge word without its pronoun, so it can head
/// the parent's name.
String relNoun(String? rel) {
  if (rel == null || rel.isEmpty) return '';
  return rel.endsWith('ه') ? rel.substring(0, rel.length - 1) : rel;
}

/// A stable 31-bit id for a concept id (FNV-1a) — the review table keys
/// items by integer, and the tree's ids are strings. Same input, same id,
/// on every device and every build.
int usulItemId(String conceptId) {
  var h = 0x811c9dc5;
  for (final c in conceptId.codeUnits) {
    h ^= c;
    h = (h * 0x01000193) & 0xFFFFFFFF;
  }
  return h & 0x7FFFFFFF;
}
