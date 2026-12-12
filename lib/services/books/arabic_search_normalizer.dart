/// The one Arabic normalizer for book search (Phase D2,
/// docs/WINDOWS_DESKTOP_PLAN.md). It must match `search_normalize()` in
/// `tool/build_book_packs.py` exactly, because the packs' FTS5 index was
/// built with that one; `test/arabic_search_normalizer_test.dart` checks
/// both against the same fixture.
///
/// Tashkeel, Quranic marks and tatweel go; أ إ آ ٱ → ا, ى → ي, ة → ه,
/// ؤ → و, ئ → ي; anything that is not an Arabic letter, a digit or space
/// becomes a space; runs of space collapse.
String arabicSearchNormalize(String s) {
  final out = StringBuffer();
  var pendingSpace = false;
  for (final rune in s.runes) {
    final c = _map(rune);
    if (c == null) continue; // a mark: dropped, no space
    if (c == _space) {
      pendingSpace = out.isNotEmpty;
      continue;
    }
    if (pendingSpace) {
      out.writeCharCode(_space);
      pendingSpace = false;
    }
    out.writeCharCode(c);
  }
  return out.toString();
}

const _space = 0x20;

/// null = drop the character; [_space] = a separator; else the letter.
int? _map(int c) {
  if ((c >= 0x0610 && c <= 0x061A) || (c >= 0x064B && c <= 0x065F) || c == 0x0670 || (c >= 0x06D6 && c <= 0x06ED) || c == 0x0640) {
    return null;
  }
  switch (c) {
    case 0x0625: // إ
    case 0x0623: // أ
    case 0x0622: // آ
    case 0x0671: // ٱ
      return 0x0627;
    case 0x0649: // ى
      return 0x064A;
    case 0x0629: // ة
      return 0x0647;
    case 0x0624: // ؤ
      return 0x0648;
    case 0x0626: // ئ
      return 0x064A;
  }
  if (c >= 0x0621 && c <= 0x064A) return c;
  if (c >= 0x30 && c <= 0x39) return c; // ASCII digits, as Python's [0-9]
  return _space;
}

/// Where [needle] (already normalized) first occurs in [text] (raw, with
/// tashkeel): the raw start/end offsets, or null. Used to cut a result
/// snippet out of the original text, since the index is contentless.
(int, int)? findNormalized(String text, String needle) {
  if (needle.isEmpty) return null;
  // Normalized char -> raw offset of the code unit that produced it.
  final norm = StringBuffer();
  final rawAt = <int>[];
  var pendingSpace = false;
  var i = 0;
  for (final rune in text.runes) {
    final len = rune > 0xFFFF ? 2 : 1;
    final c = _map(rune);
    if (c != null) {
      if (c == _space) {
        pendingSpace = norm.isNotEmpty;
      } else {
        if (pendingSpace) {
          norm.writeCharCode(_space);
          rawAt.add(i);
          pendingSpace = false;
        }
        norm.writeCharCode(c);
        rawAt.add(i);
      }
    }
    i += len;
  }
  final n = norm.toString();
  final at = n.indexOf(needle);
  if (at < 0) return null;
  final endNorm = at + needle.length - 1;
  var end = rawAt[endNorm] + 1;
  // Keep the marks that sit on the last letter.
  while (end < text.length && _map(text.codeUnitAt(end)) == null) {
    end++;
  }
  return (rawAt[at], end);
}
