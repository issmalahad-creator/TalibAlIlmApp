import '../../models/tashjeer.dart';
import '../../repositories/tashjeer_repository.dart';
import '../usul/usul_rebuild.dart';

/// «أعد بناء الشجرة» for the mushajjarat (TASHJEER_LIBRARY.md): the same
/// recall cards as the usul tree — one per node with children, prompt =
/// the matn's own edge word + the node («أقسام الخبر باعتبار عدد طرقه») —
/// filed in the shared station engine under one review type.
const tashjeerReviewType = 'tashjeer';

/// Stable across devices and builds: the tree id + node id, hashed.
int tashjeerItemId(String treeId, String nodeId) => usulItemId('tashjeer:$treeId:$nodeId');

/// The cards of [tree], from [from] down (null = the whole matn).
List<TreeRecallGroup> tashjeerRecallGroups(TashjeerTree tree, {TashjeerNode? from}) => treeRecallGroups(
  from ?? tree.root,
  relOf: (n) => (n as TashjeerNode).rel,
  itemIdOf: (n) => tashjeerItemId(tree.id, n.id),
);

/// Every card of every bundled mushajjar — for «مراجعتك اليوم», which only
/// knows item ids.
Future<List<TreeRecallGroup>> allTashjeerRecallGroups([TashjeerRepository? repo]) async {
  final r = repo ?? TashjeerRepository();
  final out = <TreeRecallGroup>[];
  for (final e in await r.index()) {
    out.addAll(tashjeerRecallGroups(await r.tree(e.asset)));
  }
  return out;
}
