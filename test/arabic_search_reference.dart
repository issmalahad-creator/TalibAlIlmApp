import 'package:talib_alilm_app/services/books/arabic_search_normalizer.dart';

/// The book-search match scan as it was before the one-pass rewrite of
/// 2026-12-31 (runes, one full normalization of the text per call), built
/// on [arabicSearchNormalize]: the reference NormalizedText must equal.
(int, int)? referenceFind(String text, String needle) {
  if (needle.isEmpty) return null;
  final norm = StringBuffer();
  final rawAt = <int>[];
  var pendingSpace = false;
  var i = 0;
  for (final rune in text.runes) {
    final len = rune > 0xFFFF ? 2 : 1;
    final s = arabicSearchNormalize(String.fromCharCode(rune));
    final dropped = s.isEmpty && _isMark(rune);
    if (!dropped) {
      if (s.isEmpty) {
        pendingSpace = norm.isNotEmpty;
      } else {
        if (pendingSpace) {
          norm.write(' ');
          rawAt.add(i);
          pendingSpace = false;
        }
        norm.write(s);
        rawAt.add(i);
      }
    }
    i += len;
  }
  final n = norm.toString();
  final at = n.indexOf(needle);
  if (at < 0) return null;
  var end = rawAt[at + needle.length - 1] + 1;
  while (end < text.length && _isMark(text.codeUnitAt(end))) {
    end++;
  }
  return (rawAt[at], end);
}

bool _isMark(int c) =>
    (c >= 0x0610 && c <= 0x061A) || (c >= 0x064B && c <= 0x065F) || c == 0x0670 || (c >= 0x06D6 && c <= 0x06ED) || c == 0x0640;
