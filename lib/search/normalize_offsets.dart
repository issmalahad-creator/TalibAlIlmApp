import 'dart:typed_data';

import '../utils/arabic_normalize.dart';

/// Offset-preserving twin of [normalizeForSearch].
///
/// Search matching runs against the normalised (diacritic-folded) text, but
/// results must highlight the **display** text. Normalisation changes string
/// length (marks stripped, `وٰ`→`ا`), so a match offset in the normalised
/// string does not map linearly back. [normalizeForSearchWithOffsets] returns
/// the same string [normalizeForSearch] would, plus [Normalized.map]:
/// for every char index `i` in the normalised string, the char index in the
/// original it came from. A trailing fence-post entry equals `input.length`,
/// so `input.substring(r.map[a], r.map[b])` is valid for `0 <= a <= b <= r.text.length`.
///
/// This runs once per search hit over the hit's whole body, so it is a single
/// pass over the UTF-16 units instead of [normalizeArabicForSearch]'s chain of
/// regex replacements. The two MUST produce the same text (apart from digits,
/// see [normalizeForSearch]); `test/search/normalize_offsets_test.dart` checks
/// text and offsets against the rule-by-rule version on random strings. If you
/// edit `arabic_normalize.dart`, edit the pass below to match.
class Normalized {
  const Normalized(this.text, this.map);

  /// == `normalizeForSearch(input)`.
  final String text;

  /// `map.length == text.length + 1`; `map[i]` is the origin index of
  /// `text[i]`; `map.last == input.length`. Non-decreasing.
  final List<int> map;

  /// Map a `[start, end)` range in [text] to a range in the original input.
  (int, int) toOriginal(int start, int end) => (map[start], map[end]);
}

/// Arabic-Indic digit (U+0660-0669) -> ASCII digit; any other unit unchanged.
int _foldDigit(int c) => c >= 0x660 && c <= 0x669 ? c - 0x660 + 0x30 : c;

/// The normaliser of the unified search: [normalizeArabicForSearch], except
/// that Arabic-Indic digits become ASCII digits, so `١٢٣` and `123` find each
/// other. The shared function deletes them, and Quran text search relies on
/// that (`text_normalized` holds no digits), so the difference stays here.
String normalizeForSearch(String input) => normalizeArabicForSearch(
    String.fromCharCodes(input.codeUnits.map(_foldDigit)));

/// The `d` filler of [normalizeArabicForSearch]: tatweel, U+064B-0655.
bool _isFiller(int c) => c == 0x640 || (c >= 0x64B && c <= 0x655);

int _skipFiller(String s, int i) {
  while (i < s.length && _isFiller(s.codeUnitAt(i))) {
    i++;
  }
  return i;
}

/// End of a match starting at [i] of one of the four word shapes whose dagger
/// alef is only a pronunciation mark (هذا/هؤلاء، ذلك، لكن، الرحمن), or 0.
int _markOnlyDaggerEnd(String s, int i) {
  final c = s.codeUnitAt(i);
  var j = _skipFiller(s, i + 1);
  if (c == 0x62D) {
    // ح … م … ٰ … ن
    if (j >= s.length || s.codeUnitAt(j) != 0x645) return 0;
    j = _skipFiller(s, j + 1);
  }
  if (j >= s.length || s.codeUnitAt(j) != 0x670) return 0;
  j = _skipFiller(s, j + 1);
  if (j >= s.length) return 0;
  final f = s.codeUnitAt(j);
  final matches = switch (c) {
    0x647 => f == 0x630 || f == 0x624, // ه … ذ/ؤ
    0x630 => f == 0x644, // ذ … ل
    0x644 => f == 0x643, // ل … ك
    _ => f == 0x646, // ح م … ن
  };
  return matches ? j + 1 : 0;
}

/// See [Normalized].
Normalized normalizeForSearchWithOffsets(String input) {
  final len = input.length;
  final out = Uint16List(len);
  final map = Uint32List(len + 1);
  var n = 0;
  // Units before [matchEnd] belong to a mark-only dagger match and all report
  // the match's start, [anchor], as their origin.
  var matchEnd = 0;
  var anchor = 0;
  var i = 0;
  while (i < len) {
    final c = input.codeUnitAt(i);
    final origin = i < matchEnd ? anchor : i;
    if (c == 0x647 || c == 0x630 || c == 0x644 || c == 0x62D) {
      final end = _markOnlyDaggerEnd(input, i);
      if (end > 0) {
        matchEnd = end;
        anchor = origin;
      }
    }
    final beforeDagger = i + 1 < len && input.codeUnitAt(i + 1) == 0x670;
    var put = c; // 0 = dropped
    var step = 1;
    if (c == 0x670) {
      put = i < matchEnd ? 0 : 0x627; // dagger alef: a mark, or a real ا
    } else if (c >= 0x660 && c <= 0x669) {
      put = _foldDigit(c);
    } else if ((c >= 0x64B && c <= 0x66F) ||
        (c >= 0x6D6 && c <= 0x6ED) ||
        c == 0x640) {
      put = 0; // tashkeel, waqf / small marks, tatweel
    } else if (c == 0x648 && beforeDagger) {
      put = 0x627; // waw + dagger alef -> ا
      step = 2;
    } else if (c == 0x649) {
      put = 0x64A; // ى -> ي, with or without a dagger alef
      if (beforeDagger) step = 2;
    } else if (c == 0x623 || c == 0x625 || c == 0x622 || c == 0x671) {
      put = 0x627; // alef variants -> ا
    } else if (c == 0x629) {
      put = 0x647; // ة -> ه
    }
    if (put != 0) {
      out[n] = put;
      map[n++] = origin;
    }
    i += step;
  }
  map[n] = len; // fence post
  return Normalized(
      String.fromCharCodes(out, 0, n), Uint32List.sublistView(map, 0, n + 1));
}
