/// Finds Quran verses inside a book's text by comparing the words with the
/// app's own Quran text (`assets/quran/quran-uthmani.txt`), so the book reader
/// can skip them however the book prints them: in ﴿ ﴾, in quotation marks, in
/// round brackets, cut by the edge of a page, or with no mark at all.
///
/// Used only to decide what the computer voice must not say. Nothing here is
/// ever shown to the reader as Quran text.
library;

import 'dart:typed_data';

import 'package:flutter/foundation.dart' show compute;
import 'package:flutter/services.dart' show rootBundle;

/// A part of a text, `[start, end)`, that is Quran.
typedef VerseSpan = ({int start, int end});

typedef _Token = ({String word, int start, int end});

class QuranVerseMatcher {
  QuranVerseMatcher._(this._ids, this._corpus, this._sorted, this._uses);

  /// Word skeleton → its number.
  final Map<String, int> _ids;

  /// The whole Quran as word numbers, in order.
  final Int32List _corpus;

  /// Every position of [_corpus], sorted by the words that follow it, so the
  /// longest match of any text is one binary search away. About 78,000 words:
  /// far smaller than a table of all phrases.
  final Int32List _sorted;

  /// How often each word number stands in the Quran.
  final Int32List _uses;

  static Future<QuranVerseMatcher>? _shared;

  /// The app's matcher, built once off the UI thread. A failed load is not
  /// kept, so the next page tries again.
  static Future<QuranVerseMatcher> load() => _shared ??= _load();

  static Future<QuranVerseMatcher> _load() async {
    try {
      final raw = await rootBundle.loadString('assets/quran/quran-uthmani.txt', cache: false);
      return await compute(QuranVerseMatcher.fromUthmani, raw);
    } catch (_) {
      _shared = null;
      rethrow;
    }
  }

  /// [raw] has one ayah a line: `surah|ayah|text`.
  factory QuranVerseMatcher.fromUthmani(String raw) {
    final ids = <String, int>{};
    final words = <int>[];
    for (final line in raw.split('\n')) {
      final parts = line.split('|');
      if (parts.length < 3) continue;
      for (final t in _tokens(parts[2])) {
        words.add(ids.putIfAbsent(t.word, () => ids.length));
      }
    }
    final corpus = Int32List.fromList(words);
    final sorted = Int32List.fromList(List.generate(corpus.length, (i) => i));
    sorted.sort((a, b) {
      while (a < corpus.length && b < corpus.length) {
        final d = corpus[a] - corpus[b];
        if (d != 0) return d;
        a++;
        b++;
      }
      return b - a; // the one that ran out first is the smaller
    });
    final uses = Int32List(ids.length);
    for (final id in corpus) {
      uses[id]++;
    }
    return QuranVerseMatcher._(ids, corpus, sorted, uses);
  }

  /// A run of this many Quran words in a row is a verse with no other sign,
  /// if they are not all everyday words (see [_weight]).
  static const _minWords = 4;

  /// From this many on, even everyday words are a verse.
  static const _surelyVerseWords = 6;

  /// Enough when the author announces it («قال تعالى») or puts exactly these
  /// words between quotation marks or brackets.
  static const _minAnnouncedWords = 3;

  /// Phrases every author uses in their own voice. They don't count towards
  /// a match, so «بسم الله الرحمن الرحيم الحمد لله رب العالمين» at the head
  /// of a book is still read; the whole of al-Fatiha is not.
  static final List<List<String>> _authorsOwn = [
    for (final s in const [
      'بسم الله الرحمن الرحيم',
      'الحمد لله رب العالمين',
      'لا إله إلا الله',
      'لا إله إلا هو',
      'إن شاء الله',
      'رب العالمين',
      'الرحمن الرحيم',
    ])
      [for (final t in _tokens(s)) t.word],
  ];

  static Set<String> _wordSet(List<String> words) => {for (final w in words) _skeleton(w)};

  /// «his saying»: what comes right after it is the verse.
  static final Set<String> _hisSaying = _wordSet(const ['قوله', 'وقوله', 'كقوله', 'لقوله', 'بقوله', 'فقوله']);
  static final Set<String> _saying = {
    ..._hisSaying,
    ..._wordSet(const ['قال', 'وقال', 'فقال', 'يقول', 'ويقول', 'قول', 'وقول', 'لقول']),
  };
  static final String _exalted = _skeleton('تعالى');

  /// The verses in [text], in order, never overlapping. [startsWithVerse]:
  /// the text opens with a verse (an opening bracket stood there), however
  /// short.
  List<VerseSpan> find(String text, {bool startsWithVerse = false}) {
    final tokens = _tokens(text);
    if (tokens.isEmpty) return const [];
    final ids = [for (final t in tokens) _ids[t.word] ?? -1];
    final spans = <VerseSpan>[];
    var i = 0;
    while (i < tokens.length) {
      var length = _longestAt(ids, i).length;
      final opens = startsWithVerse && i == 0 && length > 0;
      if (!opens && (length < _minAnnouncedWords || !_isVerse(text, tokens, ids, i, length))) {
        i++;
        continue;
      }
      // One differing word (a misprint, another spelling) does not end a
      // verse whose words go on in the same order after it.
      while (true) {
        final next = _resume(ids, i, length);
        if (next == length) break;
        length = next;
      }
      spans.add((start: tokens[i].start, end: tokens[i + length - 1].end));
      i += length;
    }
    return spans;
  }

  /// How far the Quran words that end exactly at [end] reach back: the tail of
  /// a verse whose beginning is on the page before. Null when even the last
  /// word is not from the Quran.
  int? tailStart(String text, int end) {
    final tokens = _tokens(text.substring(0, end));
    final ids = [for (final t in tokens) _ids[t.word] ?? -1];
    int? start;
    for (var i = tokens.length - 1; i >= 0; i--) {
      if (_longestAt(ids, i).length < tokens.length - i) break;
      start = tokens[i].start;
    }
    return start;
  }

  bool _isVerse(String text, List<_Token> tokens, List<int> ids, int i, int length) {
    final counted = length - _authorsOwnWords(tokens, i, length);
    if (counted >= _surelyVerseWords) return true;
    if (counted < _minAnnouncedWords) return false;
    final weight = _weight(ids, i, length);
    if (counted >= _minWords && weight >= 2) return true;
    final end = tokens[i + length - 1].end;
    return _announced(tokens, i) || (weight >= 1 && (_quotedAlone(text, tokens[i].start, end) || _cited(text, end)));
  }

  /// How far the words are from everyday speech. «ما خلق الله من» is four
  /// Quran words in a row and any author's own sentence; «مرصادا» alone is
  /// not. A rare word counts 2, a common one 1, «من» and «الله» nothing.
  int _weight(List<int> ids, int i, int length) {
    var weight = 0;
    for (final id in ids.getRange(i, i + length)) {
      weight += _uses[id] <= 12
          ? 2
          : _uses[id] <= 250
          ? 1
          : 0;
    }
    return weight;
  }

  /// «قوله …», «قوله تعالى …», «قال الله تعالى …» right before word [i].
  static bool _announced(List<_Token> tokens, int i) {
    if (i == 0) return false;
    if (_hisSaying.contains(tokens[i - 1].word)) return true;
    if (tokens[i - 1].word != _exalted) return false;
    for (var k = i - 2; k >= 0 && k >= i - 4; k--) {
      if (_saying.contains(tokens[k].word)) return true;
    }
    return false;
  }

  static int _authorsOwnWords(List<_Token> tokens, int i, int length) {
    var own = 0;
    for (var k = i; k < i + length;) {
      final phrase = _authorsOwn.where((p) {
        if (k + p.length > i + length) return false;
        for (var j = 0; j < p.length; j++) {
          if (tokens[k + j].word != p[j]) return false;
        }
        return true;
      }).firstOrNull;
      own += phrase?.length ?? 0;
      k += phrase?.length ?? 1;
    }
    return own;
  }

  static final RegExp _opensBefore = RegExp(r'[("“«\[﴿{][^\p{L}\p{N}\n]*$', unicode: true);
  static final RegExp _closesAfter = RegExp(r'^[^\p{L}\p{N}\n]*[)"”»\]﴾}]', unicode: true);

  static bool _quotedAlone(String text, int start, int end) =>
      _opensBefore.hasMatch(text.substring(start < 8 ? 0 : start - 8, start)) &&
      _closesAfter.hasMatch(text.substring(end, end + 8 > text.length ? text.length : end + 8));

  /// «… [الصف: 14]»: the place in the Quran right after the words.
  static final RegExp _citedAfter = RegExp(r'^[^\p{L}\n]{0,10}\[\s*\p{L}', unicode: true);

  static bool _cited(String text, int end) =>
      _citedAfter.hasMatch(text.substring(end, end + 16 > text.length ? text.length : end + 16));

  /// The length of the match [length] words long at [i], carried over one
  /// differing word when at least two more words go on in the same verse.
  int _resume(List<int> ids, int i, int length) {
    final after = i + length + 1;
    if (after + 1 >= ids.length) return length;
    final at = _longestAt(ids, i).position;
    final from = at + length + 1;
    var more = 0;
    while (after + more < ids.length && from + more < _corpus.length && ids[after + more] == _corpus[from + more]) {
      more++;
    }
    return more >= 2 ? length + 1 + more : length;
  }

  /// The longest run of Quran words at [ids]`[i]`, and one place it stands.
  ({int length, int position}) _longestAt(List<int> ids, int i) {
    if (ids[i] < 0) return (length: 0, position: 0);
    var low = 0;
    var high = _sorted.length;
    while (low < high) {
      final mid = (low + high) >> 1;
      if (_before(_sorted[mid], ids, i)) {
        low = mid + 1;
      } else {
        high = mid;
      }
    }
    var best = (length: 0, position: 0);
    for (final k in [low - 1, low]) {
      if (k < 0 || k >= _sorted.length) continue;
      final p = _sorted[k];
      var n = 0;
      while (i + n < ids.length && p + n < _corpus.length && ids[i + n] == _corpus[p + n]) {
        n++;
      }
      if (n > best.length) best = (length: n, position: p);
    }
    return best;
  }

  bool _before(int p, List<int> ids, int i) {
    while (p < _corpus.length && i < ids.length) {
      final d = _corpus[p] - ids[i];
      if (d != 0) return d < 0;
      p++;
      i++;
    }
    return p >= _corpus.length && i < ids.length;
  }

  static final RegExp _wordPattern = RegExp('[\u0610-\u061A\u0621-\u065F\u0670-\u06D3\u06D5-\u06DC\u06DF-\u06E8\u06EA-\u06ED]+');

  /// The words of [text]. «يا» is joined to the word after it, as the Quran's
  /// own spelling does.
  static List<_Token> _tokens(String text) {
    final out = <_Token>[];
    int? callStart;
    var call = '';
    for (final m in _wordPattern.allMatches(text)) {
      final raw = m[0]!;
      final plain = raw.replaceAll(_marks, '');
      if (plain == 'يا' || plain == 'ويا' || plain == 'فيا') {
        callStart = m.start;
        call = plain;
        continue;
      }
      final word = _skeleton('$call$raw');
      if (word.isEmpty) continue;
      out.add((word: word, start: callStart ?? m.start, end: m.end));
      callStart = null;
      call = '';
    }
    return out;
  }

  static final RegExp _marks = RegExp('[\u0610-\u061A\u0640\u064B-\u065F\u0670\u06D6-\u06ED]');
  static final RegExp _notWritten = RegExp('[\u0621-\u0627\u0671]');
  static final RegExp _doubled = RegExp(r'(.)\1+');
  static final RegExp _finalYa = RegExp('\u064A\$');

  /// الصلوة، الزكوة، الحيوة، الربوا: the old spelling, printed without the small
  /// alef that would tell the waw is silent.
  static final RegExp _oldWaw = RegExp('(?<=صل|زك|حي|نج|مشك)و(?=ه\$)|(?<=رب)و\$');

  /// What is left of a word once the differences between the Uthmani spelling
  /// and today's are gone: ٱلصَّلَوٰةَ and الصلاة, ٱلَّيْلِ and الليل, شَيْـًٔا and شيئا,
  /// ٱلنَّبِيِّـۧنَ and النبيين. Only for comparing.
  static String _skeleton(String word) => word
      .replaceAll('\u0648\u0670', '') // waw that is read as alef
      .replaceAll('\u0649\u0670', '') // alef maqsura inside a word, or at its end
      .replaceAll('\u06E7', '\u064A') // small ya written above the line
      .replaceAll(_marks, '')
      .replaceAll(_notWritten, '') // hamza on any seat, and alef
      .replaceAll('\u0629', '\u0647')
      .replaceAll(RegExp('[\u0649\u06CC]'), '\u064A')
      .replaceAll('\u06A9', '\u0643')
      .replaceAllMapped(_doubled, (m) => m[1]!)
      .replaceAll(_finalYa, '')
      .replaceAll(_oldWaw, '');
}
