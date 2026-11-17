import 'dart:convert';

import 'package:flutter/services.dart';

/// «تشجير السورة» — the skeleton built by tool/knowledge/build_surah_trees.py
/// (assets/knowledge_trees/surahs.json): every surah split into Tanzil's
/// ruku' divisions, each ruku' into the ayat al-Sa'di explains together,
/// each labelled with the Quranpedia topic covering most of its ayat. No
/// heading is ours: the range is always shown, the topic as «موضوع».
class SurahTreeTopic {
  const SurahTreeTopic(this.id, this.name);
  final int id;
  final String name;

  static SurahTreeTopic? fromJson(Object? j) {
    if (j is! Map) return null;
    return SurahTreeTopic((j['id'] as num).toInt(), j['name'] as String);
  }

  /// The topic name before its bracketed gloss: «الكلب» from «الكلب [..]».
  String get short {
    final i = name.indexOf('[');
    return (i > 0 ? name.substring(0, i) : name).trim();
  }
}

/// An ayah range of one surah: a ruku' or one of al-Sa'di's groups.
class SurahTreeSpan {
  const SurahTreeSpan({required this.a1, required this.a2, this.topic, this.groups = const []});
  final int a1;
  final int a2;
  final SurahTreeTopic? topic;

  /// al-Sa'di's groups inside a ruku' (empty for a group itself).
  final List<SurahTreeSpan> groups;

  bool contains(int ayah) => ayah >= a1 && ayah <= a2;

  factory SurahTreeSpan.fromJson(Map<String, dynamic> j) => SurahTreeSpan(
        a1: (j['a1'] as num).toInt(),
        a2: (j['a2'] as num).toInt(),
        topic: SurahTreeTopic.fromJson(j['topic']),
        groups: [for (final g in (j['groups'] as List? ?? const [])) SurahTreeSpan.fromJson(g as Map<String, dynamic>)],
      );
}

class SurahTree {
  const SurahTree({required this.surah, required this.ayat, required this.rukus});
  final int surah;
  final int ayat;
  final List<SurahTreeSpan> rukus;

  static const asset = 'assets/knowledge_trees/surahs.json';
  static List<SurahTree>? _all;

  /// All 114 trees (≈190 KB, parsed once).
  static Future<List<SurahTree>> all({AssetBundle? bundle}) async {
    if (_all != null && bundle == null) return _all!;
    final raw = await (bundle ?? rootBundle).loadString(asset);
    final list = [
      for (final s in ((jsonDecode(raw) as Map<String, dynamic>)['surahs'] as List).cast<Map<String, dynamic>>())
        SurahTree(
          surah: (s['s'] as num).toInt(),
          ayat: (s['ayat'] as num).toInt(),
          rukus: [for (final r in s['rukus'] as List) SurahTreeSpan.fromJson(r as Map<String, dynamic>)],
        ),
    ];
    if (bundle == null) _all = list;
    return list;
  }

  static Future<SurahTree> load(int surah, {AssetBundle? bundle}) async =>
      (await all(bundle: bundle))[surah - 1];

  /// The ruku' and al-Sa'di group an ayah sits in.
  (SurahTreeSpan, SurahTreeSpan)? locate(int ayah) {
    for (final r in rukus) {
      if (!r.contains(ayah)) continue;
      for (final g in r.groups) {
        if (g.contains(ayah)) return (r, g);
      }
    }
    return null;
  }
}

/// «مقصودها» — al-Biqa'i's own statement of the surah's purpose, from
/// «مصاعد النظر للإشراف على مقاصد السور» (tool/knowledge/build_surah_maqasid.py;
/// the author's words only, the editor's footnotes dropped).
class SurahMaqsad {
  const SurahMaqsad({required this.surah, required this.text, required this.page});
  final int surah;
  final String text;

  /// The surah's page in the Turath edition (book [turathId]).
  final int page;

  static const asset = 'assets/knowledge_trees/surah_maqasid.json';
  static const turathId = 1404;
  static const bookTitle = 'مصاعد النظر للإشراف على مقاصد السور';
  static Map<int, SurahMaqsad>? _all;

  static Future<SurahMaqsad?> forSurah(int surah, {AssetBundle? bundle}) async {
    var all = bundle == null ? _all : null;
    if (all == null) {
      final raw = await (bundle ?? rootBundle).loadString(asset);
      all = {
        for (final s in ((jsonDecode(raw) as Map<String, dynamic>)['surahs'] as List).cast<Map<String, dynamic>>())
          (s['s'] as num).toInt(): SurahMaqsad(
            surah: (s['s'] as num).toInt(),
            text: s['text'] as String,
            page: (s['page'] as num).toInt(),
          ),
      };
      if (bundle == null) _all = all;
    }
    return all[surah];
  }

  /// The first sentence — the one-line form under the tree's title.
  String get lead {
    final t = text.replaceFirst(RegExp(r'^(?:(?:و|ف)?مقصودها|والمقصود من هذه السورة)\s*[:،]?\s*'), '');
    final m = RegExp(r'^.{20,}?[.؛]').firstMatch(t);
    final s = (m?.group(0) ?? t).trim();
    return s.length > 220 ? '${s.substring(0, 220)}…' : s;
  }
}

/// «تناسب الآيات» — al-Biqa'i's opening of one section of «نظم الدرر في تناسب
/// الآيات والسور»: how it follows from what came before («ولما كان … قال»),
/// in his words, up to the ayah he then quotes
/// (tool/knowledge/build_nazm_munasabat.py). [text] is null where the
/// section opens on the ayah itself — the page still opens in the book.
class NazmSection {
  const NazmSection({required this.surah, required this.ayah, required this.page, this.text});
  final int surah;

  /// The section's first ayah.
  final int ayah;

  /// Its page in the Turath edition (book [turathId]).
  final int page;
  final String? text;

  static const asset = 'assets/knowledge_trees/nazm_munasabat.json';
  static const turathId = 9098;
  static const bookTitle = 'نظم الدرر في تناسب الآيات والسور';
  static Map<int, List<NazmSection>>? _all;

  static Future<List<NazmSection>> forSurah(int surah, {AssetBundle? bundle}) async {
    var all = bundle == null ? _all : null;
    if (all == null) {
      final raw = await (bundle ?? rootBundle).loadString(asset);
      all = <int, List<NazmSection>>{};
      for (final j in ((jsonDecode(raw) as Map<String, dynamic>)['sections'] as List).cast<Map<String, dynamic>>()) {
        final s = NazmSection(
          surah: (j['s'] as num).toInt(),
          ayah: (j['a'] as num).toInt(),
          page: (j['page'] as num).toInt(),
          text: j['t'] as String?,
        );
        (all[s.surah] ??= []).add(s);
      }
      if (bundle == null) _all = all;
    }
    return all[surah] ?? const [];
  }

  /// The sections that begin inside ayat [a1]..[a2] of [surah].
  static Future<List<NazmSection>> startingIn(int surah, int a1, int a2, {AssetBundle? bundle}) async => [
    for (final s in await forSurah(surah, bundle: bundle))
      if (s.ayah >= a1 && s.ayah <= a2) s,
  ];
}
