import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;

/// «أسماء الله الحسنى» — the 99 names Ibn Uthaymeen gathered in
/// «القواعد المثلى» (81 from the Quran, 18 from the Sunnah), on Ismail's choice
/// of 2026-12-16. Built by `tool/asma/build_asma.py`: the list and his notes are
/// read from the Turath page, every ayah is the app's own `quran-uthmani.txt`
/// text, and each Sunnah name keeps the source Ibn Uthaymeen gives for it,
/// with the text of one hadith that holds the name, found by its number in
/// its Turath edition (al-Albani's grade outside al-Bukhari and Muslim).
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

  /// ~40 KB, parsed on first open of the screen (never at startup).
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

  /// For a Sunnah name: one hadith that holds it, as printed in its edition.
  final AsmaHadith? hadith;

  const AsmaName({required this.number, required this.name, this.ayah, this.source, this.hadith});

  factory AsmaName.fromJson(Map<String, dynamic> j) => AsmaName(
        number: j['n'] as int,
        name: j['name'] as String,
        ayah: j['ayah'] == null ? null : AsmaAyah.fromJson(j['ayah'] as Map<String, dynamic>),
        source: j['source'] as String?,
        hadith: j['hadith'] == null ? null : AsmaHadith.fromJson(j['hadith'] as Map<String, dynamic>),
      );
}

class AsmaHadith {
  final String text;

  /// «صحيح مسلم», «سنن أبي داود», or «الجامع الصغير وزيادته».
  final String book;

  /// Its number in that edition (none for an entry of al-Jami').
  final int? number;
  final int turathBook;
  final int pageId;
  final AsmaGrade? grade;

  const AsmaHadith({
    required this.text,
    required this.book,
    this.number,
    required this.turathBook,
    required this.pageId,
    this.grade,
  });

  factory AsmaHadith.fromJson(Map<String, dynamic> j) => AsmaHadith(
        text: j['text'] as String,
        book: j['book'] as String,
        number: j['n'] as int?,
        turathBook: j['turath'] as int,
        pageId: j['page_id'] as int,
        grade: j['grade'] == null ? null : AsmaGrade.fromJson(j['grade'] as Map<String, dynamic>),
      );

  /// «صحيح مسلم (٩١)»
  String citation(String Function(int) digits) =>
      number == null ? book : '$book (${digits(number!)})';
}

/// al-Albani's verdict: «صحيح» or «حسن» (anything weaker is left out).
class AsmaGrade {
  final String grade;

  /// «صحيح الجامع», or the edition that prints it under the hadith.
  final String work;
  final int number;
  const AsmaGrade(this.grade, this.work, this.number);

  factory AsmaGrade.fromJson(Map<String, dynamic> j) =>
      AsmaGrade(j['grade'] as String, j['work'] as String, j['number'] as int);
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
