import '../../data/quran_surahs.dart';

/// Shared helpers for the ingest mappers.

final Map<int, String> _surahName = {
  for (final s in quranSurahs) s.number: s.name,
};

String surahName(int n) => _surahName[n] ?? 'سورة $n';

/// Western digits in [v] → Arabic-Indic, for display titles (`البقرة ٢٥٥`).
String arDigits(Object? v) {
  final b = StringBuffer();
  for (final c in '$v'.runes) {
    b.writeCharCode(c >= 0x30 && c <= 0x39 ? 0x0660 + (c - 0x30) : c);
  }
  return b.toString();
}

final RegExp _ws = RegExp(r'\s+');

/// Collapse all whitespace to single spaces + trim — for one-line titles.
String oneLine(String s) => s.replaceAll(_ws, ' ').trim();

/// `«surah name» «ayah»` with Arabic-Indic numerals.
String ayahTitle(int surah, int ayah) => '${surahName(surah)} ${arDigits(ayah)}';

/// `«from»` or `«from»-«to»` in Arabic-Indic numerals.
String ayahRange(int from, int? to) =>
    (to == null || to == from) ? arDigits(from) : '${arDigits(from)}-${arDigits(to)}';
