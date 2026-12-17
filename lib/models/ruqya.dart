import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;

/// «الرقية الشرعية» — the data built by `tool/ruqya/build_ruqya.py`.
///
/// Nothing here is typed by hand: every ayah comes from the app's own
/// `quran-uthmani.txt`, every hadith text and number was found in the Turath
/// edition named in [RuqyaRef], every grade outside the two Sahihs is
/// al-Albani's as printed with its «صحيح الجامع» number, and every scholar's
/// line was found on its page. See docs/RUQYA.md.
class RuqyaData {
  final List<RuqyaSection> sections;
  const RuqyaData(this.sections);

  static const assetPath = 'assets/ruqya/ruqya.json';
  static RuqyaData? _cache;

  /// ~156 KB, parsed once on first open of the screen (never at startup).
  static Future<RuqyaData> load() async {
    final cached = _cache;
    if (cached != null) return cached;
    final raw = await rootBundle.loadString(assetPath);
    return _cache = RuqyaData.fromJson(jsonDecode(raw) as Map<String, dynamic>);
  }

  factory RuqyaData.fromJson(Map<String, dynamic> j) => RuqyaData([
        for (final s in j['sections'] as List) RuqyaSection.fromJson(s as Map<String, dynamic>),
      ]);

  int get itemCount => sections.fold(0, (n, s) => n + s.items.length);
}

class RuqyaSection {
  final String id;

  /// A `basicText` key (`ruqya_sec_*`).
  final String titleKey;
  final List<RuqyaItem> items;
  const RuqyaSection(this.id, this.titleKey, this.items);

  factory RuqyaSection.fromJson(Map<String, dynamic> j) => RuqyaSection(
        j['id'] as String,
        j['title'] as String,
        [for (final i in j['items'] as List) RuqyaItem.fromJson(i as Map<String, dynamic>)],
      );
}

enum RuqyaKind { quran, hadith, scholar }

class RuqyaItem {
  final String id;
  final RuqyaKind kind;
  final String title;
  final List<RuqyaAyah> ayat;

  /// The dua as cut from the first reference's page.
  final String? text;

  /// The instruction around it (how/when), cut from the same page.
  final String? how;

  /// A `basicText` key shown under the ayat (e.g. «the whole surah»).
  final String? ayatNoteKey;
  final List<RuqyaRef> refs;
  final RuqyaGrade? grade;
  final List<RuqyaQuote> quotes;

  /// How it is done, in the commentators' own words (an-Nawawi on Muslim,
  /// Ibn Hajar's «فتح الباري»), each cut from its cited page.
  final List<RuqyaSharh> sharh;

  const RuqyaItem({
    required this.id,
    required this.kind,
    required this.title,
    this.ayat = const [],
    this.text,
    this.how,
    this.ayatNoteKey,
    this.refs = const [],
    this.grade,
    this.quotes = const [],
    this.sharh = const [],
  });

  factory RuqyaItem.fromJson(Map<String, dynamic> j) => RuqyaItem(
        id: j['id'] as String,
        kind: RuqyaKind.values.byName(j['kind'] as String),
        title: j['title'] as String,
        ayat: [for (final a in (j['ayat'] as List?) ?? const []) RuqyaAyah.fromJson(a as Map<String, dynamic>)],
        text: j['text'] as String?,
        how: j['how'] as String?,
        ayatNoteKey: j['ayat_note'] as String?,
        refs: [for (final r in (j['refs'] as List?) ?? const []) RuqyaRef.fromJson(r as Map<String, dynamic>)],
        grade: j['grade'] == null ? null : RuqyaGrade.fromJson(j['grade'] as Map<String, dynamic>),
        quotes: [for (final q in (j['quotes'] as List?) ?? const []) RuqyaQuote.fromJson(q as Map<String, dynamic>)],
        sharh: [for (final q in (j['sharh'] as List?) ?? const []) RuqyaSharh.fromJson(q as Map<String, dynamic>)],
      );

  /// Consecutive ayat of one surah grouped, for «البقرة ٢٨٥–٢٨٦».
  List<(int surah, int from, int to)> get ranges {
    final out = <(int, int, int)>[];
    for (final a in ayat) {
      if (out.isNotEmpty && out.last.$1 == a.surah && out.last.$3 == a.ayah - 1) {
        out[out.length - 1] = (a.surah, out.last.$2, a.ayah);
      } else {
        out.add((a.surah, a.ayah, a.ayah));
      }
    }
    return out;
  }

  /// Plain text for copying/sharing, with its sources.
  String shareText(String Function(int surah) surahName) {
    final b = StringBuffer(title)..writeln();
    for (final r in ranges) {
      final ayatText = ayat.where((a) => a.surah == r.$1 && a.ayah >= r.$2 && a.ayah <= r.$3)
          .map((a) => '${a.text} ﴿${arabicDigits(a.ayah)}﴾')
          .join(' ');
      b
        ..writeln(ayatText)
        ..writeln('[${surahName(r.$1)}: ${arabicDigits(r.$2)}${r.$3 != r.$2 ? '–${arabicDigits(r.$3)}' : ''}]');
    }
    if (text != null) b.writeln('«$text»');
    if (how != null) b.writeln(how);
    for (final r in refs) {
      b.writeln(r.label);
    }
    if (grade != null) b.writeln(grade!.label);
    for (final r in refs.where((r) => r.full != null).take(1)) {
      b
        ..writeln()
        ..writeln('${r.full} — ${r.label}');
    }
    for (final x in sharh) {
      b
        ..writeln()
        ..writeln('${x.text} — ${x.label}');
    }
    for (final q in quotes) {
      b.writeln('«${q.quote}» — ${q.label}');
    }
    return b.toString().trim();
  }
}

class RuqyaAyah {
  final int surah;
  final int ayah;
  final String text;
  const RuqyaAyah(this.surah, this.ayah, this.text);

  factory RuqyaAyah.fromJson(Map<String, dynamic> j) =>
      RuqyaAyah(j['s'] as int, j['a'] as int, j['t'] as String);
}

class RuqyaRef {
  /// bukhari | muslim | abudawud | tirmidhi | ibnmajah | ahmad
  final String collection;
  final String book;
  final String edition;
  final int number;

  /// Muslim's in-kitab number as printed beside the main number.
  final int? sub;
  final int turathBook;
  final int pageId;
  final String vol;
  final int? page;

  /// The whole hadith as the edition prints it (chain, story and words),
  /// cut from the same pages as [number].
  final String? full;

  const RuqyaRef({
    required this.collection,
    required this.book,
    required this.edition,
    required this.number,
    this.sub,
    required this.turathBook,
    required this.pageId,
    required this.vol,
    this.page,
    this.full,
  });

  factory RuqyaRef.fromJson(Map<String, dynamic> j) => RuqyaRef(
        collection: j['c'] as String,
        book: j['book'] as String,
        edition: j['edition'] as String,
        number: j['n'] as int,
        sub: j['sub'] as int?,
        turathBook: j['turath'] as int,
        pageId: j['page_id'] as int,
        vol: (j['vol'] ?? '').toString(),
        page: j['page'] as int?,
        full: j['full'] as String?,
      );

  /// «صحيح مسلم (٢٢٠٣/٦٧)» — the number as the named edition prints it.
  String get label => '$book (${arabicDigits(number)}${sub != null ? '/${arabicDigits(sub!)}' : ''})';
}

class RuqyaGrade {
  final String grade;
  final String by;
  final String work;
  final int number;
  const RuqyaGrade(this.grade, this.by, this.work, this.number);

  factory RuqyaGrade.fromJson(Map<String, dynamic> j) =>
      RuqyaGrade(j['grade'] as String, j['by'] as String, j['work'] as String, j['number'] as int);

  /// «صحيح — الألباني، صحيح الجامع (٥٧٦٦)»
  String get label => '$grade — $by، $work (${arabicDigits(number)})';
}

class RuqyaQuote {
  final String name;
  final String? author;
  final int turathBook;
  final int pageId;
  final String vol;
  final int? page;
  final String quote;
  const RuqyaQuote(this.name, this.author, this.turathBook, this.pageId, this.vol, this.page, this.quote);

  factory RuqyaQuote.fromJson(Map<String, dynamic> j) => RuqyaQuote(
        j['name'] as String,
        j['author'] as String?,
        j['turath'] as int,
        j['page_id'] as int,
        (j['vol'] ?? '').toString(),
        j['page'] as int?,
        j['quote'] as String,
      );

  /// «مجموع فتاوى ابن باز ٣/٢٧٩»
  String get label {
    if (page == null) return name;
    final v = int.tryParse(vol);
    final volPart = vol.isEmpty ? '' : '${v != null ? arabicDigits(v) : vol}/';
    return '$name $volPart${arabicDigits(page!)}';
  }
}

class RuqyaSharh {
  final String name;
  final String author;
  final int turathBook;
  final int pageId;
  final String vol;
  final int? page;
  final String text;
  const RuqyaSharh(this.name, this.author, this.turathBook, this.pageId, this.vol, this.page, this.text);

  factory RuqyaSharh.fromJson(Map<String, dynamic> j) => RuqyaSharh(
        j['name'] as String,
        j['author'] as String,
        j['turath'] as int,
        j['page_id'] as int,
        (j['vol'] ?? '').toString(),
        j['page'] as int?,
        j['text'] as String,
      );

  /// «النووي، شرح النووي على صحيح مسلم ١٤/١٨٤»
  String get label {
    final v = int.tryParse(vol);
    final volPart = vol.isEmpty ? '' : '${v != null ? arabicDigits(v) : vol}/';
    return '$author، $name${page == null ? '' : ' $volPart${arabicDigits(page!)}'}';
  }
}

String arabicDigits(int n) {
  const d = '٠١٢٣٤٥٦٧٨٩';
  return n.toString().split('').map((c) => d[int.parse(c)]).join();
}
