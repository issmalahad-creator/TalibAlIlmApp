import 'dart:typed_data';

/// The one Arabic normalizer for book search (Phase D2,
/// docs/WINDOWS_DESKTOP_PLAN.md). It must match `search_normalize()` in
/// `tool/build_book_packs.py` exactly, because the packs' FTS5 index was
/// built with that one; `test/arabic_search_normalizer_test.dart` checks
/// both against the same fixture.
///
/// Tashkeel, Quranic marks and tatweel go; أ إ آ ٱ → ا, ى → ي, ة → ه,
/// ؤ → و, ئ → ي; Arabic-Indic digits (٠-٩, ۰-۹) → 0-9, so «حديث ٤٠»
/// finds the books' «حديث 40»; anything that is not an Arabic letter, a
/// digit or space becomes a space; runs of space collapse.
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
const _drop = 0;

/// [_map] for every code unit below U+0700 ([_drop] for a dropped mark);
/// everything from U+0700 up is a separator.
const _tableSize = 0x0700;
final Uint16List _table = () {
  final t = Uint16List(_tableSize);
  for (var c = 0; c < _tableSize; c++) {
    t[c] = _map(c) ?? _drop;
  }
  return t;
}();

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
  // Arabic-Indic and Extended Arabic-Indic digits: the same digits. The
  // packs hold none (checked 2026-12-31), so their index is unchanged.
  if (c >= 0x0660 && c <= 0x0669) return 0x30 + c - 0x0660;
  if (c >= 0x06F0 && c <= 0x06F9) return 0x30 + c - 0x06F0;
  return _space;
}

/// A raw text (with tashkeel) normalized once, with the raw offset of
/// every normalized character, so any number of needles can be looked up
/// in it without normalizing the text again. The result snippet of every
/// search hit uses one of these (one pass per page, not one per word).
class NormalizedText {
  factory NormalizedText(String raw) {
    final n = raw.length;
    final norm = Uint16List(n);
    final rawAt = Int32List(n);
    var len = 0;
    var pendingSpace = false;
    // Code units, not runes: a surrogate maps to a space like the
    // astral character it belongs to, so the result is the same.
    for (var i = 0; i < n; i++) {
      final u = raw.codeUnitAt(i);
      final c = u < _tableSize ? _table[u] : _space;
      if (c == _drop) continue;
      if (c == _space) {
        pendingSpace = len > 0;
        continue;
      }
      if (pendingSpace) {
        norm[len] = _space;
        rawAt[len++] = i;
        pendingSpace = false;
      }
      norm[len] = c;
      rawAt[len++] = i;
    }
    return NormalizedText._(raw, String.fromCharCodes(norm, 0, len), rawAt);
  }

  NormalizedText._(this.raw, this.normalized, this._rawAt);

  final String raw;

  /// Equals `arabicSearchNormalize(raw)`.
  final String normalized;

  /// Normalized char index -> raw offset of the code unit that produced it.
  final Int32List _rawAt;

  /// Where [needle] (already normalized) first occurs: the raw start/end
  /// offsets, or null.
  (int, int)? find(String needle) {
    if (needle.isEmpty) return null;
    final at = normalized.indexOf(needle);
    if (at < 0) return null;
    var end = _rawAt[at + needle.length - 1] + 1;
    // Keep the marks that sit on the last letter.
    while (end < raw.length && _map(raw.codeUnitAt(end)) == null) {
      end++;
    }
    return (_rawAt[at], end);
  }
}

/// Where [needle] (already normalized) first occurs in [text] (raw, with
/// tashkeel): the raw start/end offsets, or null. Used to cut a result
/// snippet out of the original text, since the index is contentless. To
/// look up several needles in one text, build one [NormalizedText].
(int, int)? findNormalized(String text, String needle) =>
    needle.isEmpty ? null : NormalizedText(text).find(needle);
