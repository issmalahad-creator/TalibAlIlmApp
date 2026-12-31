import '../data/quran_surahs.dart';
import '../utils/arabic_normalize.dart';
import 'search_types.dart';

/// Detects an explicit **reference** in a search query — a Quran location
/// (`2:255`, `البقرة ٢٥٥`, `سورة الكهف آية ١٠`) or a hadith number
/// (`الحديث ٤٠`) — so the engine can jump straight to it instead of running a
/// text search (`docs/search/S1_BUILD_PLAN.md` §2.3 step 1).
///
/// Only unambiguous forms parse: a bare surah name or a lone number is NOT a
/// reference (it is almost always a real text query). Synonyms / fuzzy surah
/// names are S-2.
///
/// Supersedes the inline `RegExp(r'^(.+?)\s*[:\s]\s*(\d+)$')` in
/// `quran_search_repository.dart` (that repo can delegate here later).
class RefParse {
  const RefParse({this.quran, this.hadith});
  final QuranRef? quran;
  final HadithRef? hadith;
  bool get isEmpty => quran == null && hadith == null;
  static const none = RefParse();
}

const int _nawawiCount = 42; // Al-Arbaʿīn al-Nawawiyyah: hadith 1..42

final Map<int, int> _ayahCount = {
  for (final s in quranSurahs) s.number: s.ayahCount,
};

/// Parse [raw] as a reference, or return [RefParse.none].
RefParse parseReference(String raw) {
  final s = _foldDigits(raw).trim().replaceAll(RegExp(r'\s+'), ' ');
  if (s.isEmpty) return RefParse.none;

  // ---- hadith: (الحديث | حديث [النووي] | النووي | nawawi) <n> ----
  final h = RegExp(
    r'^(?:الحديث|حديث(?:\s+(?:النووي|نووي))?|النووي|nawawi)\s*[:\-]?\s*(\d{1,3})$',
    caseSensitive: false,
  ).firstMatch(s);
  if (h != null) {
    final n = int.parse(h.group(1)!);
    return (n >= 1 && n <= _nawawiCount)
        ? RefParse(hadith: HadithRef(n))
        : RefParse.none;
  }

  // ---- Quran ----
  var explicitSurah = false;
  var body = s;
  final pre = RegExp(r'^(?:سورة|سوره)\s+').firstMatch(body);
  if (pre != null) {
    explicitSurah = true;
    body = body.substring(pre.end);
  }
  // drop "آية / الآية / رقم" connective words
  body = body
      .replaceAll(RegExp(r'(?:الآية|الايه|الاية|آية|ايه|اية|رقم)'), ' ')
      .replaceAll(RegExp(r'\s+'), ' ')
      .trim();
  if (body.isEmpty) return RefParse.none;

  // N : M  /  N M   (surah number + ayah number)
  final nn = RegExp(r'^(\d{1,3})\s*[:\s]\s*(\d{1,3})$').firstMatch(body);
  if (nn != null) {
    return _validate(int.parse(nn.group(1)!), int.parse(nn.group(2)!));
  }

  // <name> : M  /  <name> M
  final nm = RegExp(r'^(.+?)\s*[:\s]\s*(\d{1,3})$').firstMatch(body);
  if (nm != null) {
    final sur = _surahByName(nm.group(1)!);
    return sur == null ? RefParse.none : _validate(sur, int.parse(nm.group(2)!));
  }

  // bare number / bare name — only when the query said "سورة"
  if (explicitSurah) {
    final justNum = RegExp(r'^(\d{1,3})$').firstMatch(body);
    if (justNum != null) {
      final n = int.parse(justNum.group(1)!);
      return (n >= 1 && n <= 114)
          ? RefParse(quran: QuranRef(n))
          : RefParse.none;
    }
    final sur = _surahByName(body);
    if (sur != null) return RefParse(quran: QuranRef(sur));
  }

  return RefParse.none;
}

RefParse _validate(int surah, int ayah) {
  if (surah < 1 || surah > 114) return RefParse.none;
  final count = _ayahCount[surah] ?? 0;
  if (ayah < 1 || ayah > count) return RefParse.none;
  return RefParse(quran: QuranRef(surah, ayah));
}

int? _surahByName(String q) {
  final n = normalizeArabicForSearch(q.trim());
  if (n.isEmpty) return null;
  for (final s in quranSurahs) {
    if (normalizeArabicForSearch(s.name) == n) return s.number;
  }
  return null;
}

/// Arabic-Indic (U+0660–0669) and extended/Persian (U+06F0–06F9) digits → ASCII.
String _foldDigits(String s) {
  final b = StringBuffer();
  for (final r in s.runes) {
    if (r >= 0x0660 && r <= 0x0669) {
      b.writeCharCode(0x30 + (r - 0x0660));
    } else if (r >= 0x06F0 && r <= 0x06F9) {
      b.writeCharCode(0x30 + (r - 0x06F0));
    } else {
      b.writeCharCode(r);
    }
  }
  return b.toString();
}
