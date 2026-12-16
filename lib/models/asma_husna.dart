import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;

/// «أسماء الله الحسنى» — the 99 names Ibn Uthaymeen gathered in
/// «القواعد المثلى» (81 from the Quran, 18 from the Sunnah), on Ismail's choice
/// of 2026-12-16. Built by `tool/asma/build_asma.py`: the list and his notes are
/// read from the Turath page, every ayah is the app's own `quran-uthmani.txt`
/// text, and each Sunnah name keeps the source Ibn Uthaymeen gives for it.
class AsmaHusnaData {
  final String book;
  final String author;
  final int turathBook;
  final List<int> pages;

  /// His words, as printed: the hadith that lists 99 names is weak.
  final String noteWeak;

  /// His words, as printed: 81 + 18, and his hesitation over two names.
  final String noteCount;
  final List<AsmaName> names;

  const AsmaHusnaData({
    required this.book,
    required this.author,
    required this.turathBook,
    required this.pages,
    required this.noteWeak,
    required this.noteCount,
    required this.names,
  });

  static const assetPath = 'assets/asma/asma_husna.json';
  static AsmaHusnaData? _cache;

  /// ~25 KB, parsed on first open of the screen (never at startup).
  static Future<AsmaHusnaData> load() async {
    final cached = _cache;
    if (cached != null) return cached;
    final raw = await rootBundle.loadString(assetPath);
    return _cache = AsmaHusnaData.fromJson(jsonDecode(raw) as Map<String, dynamic>);
  }

  factory AsmaHusnaData.fromJson(Map<String, dynamic> j) => AsmaHusnaData(
        book: j['book'] as String,
        author: j['author'] as String,
        turathBook: j['turath_book'] as int,
        pages: [for (final p in j['pages'] as List) p as int],
        noteWeak: j['note_weak'] as String,
        noteCount: j['note_count'] as String,
        names: [for (final n in j['names'] as List) AsmaName.fromJson(n as Map<String, dynamic>)],
      );

  List<AsmaName> get fromQuran => names.where((n) => n.ayah != null).toList();
  List<AsmaName> get fromSunnah => names.where((n) => n.ayah == null).toList();

  /// «القواعد المثلى — ابن عثيمين، ص ١٥–١٦»
  String sourceLine(String Function(int) digits) =>
      '$book — $author، ص ${pages.map(digits).join('–')}';
}

class AsmaName {
  final int number;
  final String name;

  /// For a Quran name: one ayah that holds it.
  final AsmaAyah? ayah;

  /// For a Sunnah name: the source Ibn Uthaymeen gives in his footnote.
  final String? source;

  const AsmaName({required this.number, required this.name, this.ayah, this.source});

  factory AsmaName.fromJson(Map<String, dynamic> j) => AsmaName(
        number: j['n'] as int,
        name: j['name'] as String,
        ayah: j['ayah'] == null ? null : AsmaAyah.fromJson(j['ayah'] as Map<String, dynamic>),
        source: j['source'] as String?,
      );
}

class AsmaAyah {
  final int surah;
  final int ayah;

  /// The name's word as it stands in the ayah (e.g. «حفيظ»).
  final String word;
  final String text;
  const AsmaAyah(this.surah, this.ayah, this.word, this.text);

  factory AsmaAyah.fromJson(Map<String, dynamic> j) =>
      AsmaAyah(j['surah'] as int, j['ayah'] as int, j['word'] as String, j['text'] as String);
}
