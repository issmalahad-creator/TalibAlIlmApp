import '../../repositories/tashjeer_repository.dart';
import 'mizan_engine.dart';

/// The 50 hadiths as «ميزان الكلام» matches against them, built from the
/// bundled jawāmiʿ trees (root quote = the matn as Ibn Rajab heads the
/// chapter). Loaded when the student first weighs something, kept for the
/// app's life (≈ 50 small trees, already cached by [TashjeerRepository]).
class MizanCorpus {
  MizanCorpus({TashjeerRepository? repo}) : _repo = repo ?? TashjeerRepository();

  final TashjeerRepository _repo;
  static List<MizanHadith>? _cache;

  Future<List<MizanHadith>> hadiths() async {
    final hit = _cache;
    if (hit != null) return hit;
    final out = <MizanHadith>[];
    for (final e in await _repo.index()) {
      final n = e.hadith;
      if (n == null) continue;
      final tree = await _repo.tree(e.asset);
      out.add(MizanHadith(number: n, asset: e.asset, title: e.title, matn: tree.root.quote));
    }
    out.sort((a, b) => a.number.compareTo(b.number));
    return _cache = out;
  }
}
