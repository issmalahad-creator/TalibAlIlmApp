import 'dart:convert';

import 'package:flutter/services.dart' show AssetBundle, rootBundle;

import '../models/tashjeer.dart';

/// Loads the mushajjarat (TASHJEER_LIBRARY.md T1) from their small bundled
/// assets — read on first open, never at launch (lightweight-feature-rules).
/// Same in full and lite: text only, a few dozen KB per tree.
class TashjeerRepository {
  TashjeerRepository({AssetBundle? bundle}) : _bundle = bundle ?? rootBundle;

  static const indexAsset = 'assets/knowledge_trees/tashjeer_index.json';

  final AssetBundle _bundle;
  static final Map<String, TashjeerTree> _cache = {};
  static List<TashjeerIndexEntry>? _index;

  /// Parsed once and kept (≈ 60 small rows) — the library, the hadith
  /// screen and «ميزان الكلام» all ask for it.
  Future<List<TashjeerIndexEntry>> index() async {
    final hit = _index;
    if (hit != null) return hit;
    final j = jsonDecode(await _bundle.loadString(indexAsset)) as Map<String, dynamic>;
    return _index = [for (final r in (j['trees'] as List).cast<Map<String, dynamic>>()) TashjeerIndexEntry.fromJson(r)];
  }

  Future<TashjeerTree> tree(String asset) async {
    final hit = _cache[asset];
    if (hit != null) return hit;
    final t = TashjeerTree.fromJson(jsonDecode(await _bundle.loadString(asset)) as Map<String, dynamic>);
    return _cache[asset] = t;
  }
}
