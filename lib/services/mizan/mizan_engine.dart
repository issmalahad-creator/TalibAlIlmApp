import 'dart:math' as math;

import '../../models/tashjeer.dart';
import '../../utils/arabic_normalize.dart';
import '../../utils/fuzzy_match.dart' as fuzzy;

/// «ميزان الكلام» (docs/quran/MIZAN_AL_KALAM_DESIGN.md §4): deterministic,
/// pure functions that lay a speaker's words beside the bundled trees. It
/// never judges — it only answers «which of the 50 is cited?», «which
/// branches share words with it?» and «is something attributed to the
/// Prophet ﷺ?». No database, no network, no scores shown to the student.

/// Normalised word tokens: [normalizeArabicForSearch] (the same function
/// everywhere — ERRATA: two texts are compared with one normaliser), then
/// everything that is not an Arabic letter or a digit becomes a space.
List<String> mizanTokens(String text) {
  final n = normalizeArabicForSearch(text.replaceAll('ﷺ', ' صلي الله عليه وسلم '));
  return n
      .replaceAll(RegExp(r'[^ء-ي0-9٠-٩]+'), ' ')
      .split(' ')
      .where((w) => w.isNotEmpty)
      .toList();
}

/// Particles and narration words: they carry no meaning of their own, so a
/// run made only of them («عن أبي هريرة قال قال رسول الله») never counts.
const Set<String> _stop = {
  'في', 'من', 'علي', 'الي', 'عن', 'ان', 'او', 'ما', 'لا', 'لم', 'لن', 'ثم', 'قد', 'هو', 'هي', 'هم', 'هذا',
  'هذه', 'ذلك', 'التي', 'الذي', 'الذين', 'كان', 'كانت', 'يكون', 'مع', 'كل', 'بل', 'اذا', 'اذ', 'حتي', 'فان',
  'وان', 'ولا', 'وما', 'فلا', 'به', 'بها', 'له', 'لها', 'لهم', 'منه', 'منها', 'فيه', 'فيها', 'عليه', 'عليها',
  'و', 'ف', 'ب', 'ل', 'يا', 'اي', 'قال', 'قالت', 'فقال', 'وقال', 'يقول', 'قالوا', 'سمعت', 'رسول', 'الله',
  'النبي', 'صلي', 'وسلم', 'واله', 'رضي', 'عنه', 'عنها', 'عنهما', 'تعالي', 'ابي', 'ابو', 'بن', 'ابن', 'رواه',
  'خرجه', 'حديث', 'الحديث', 'وهذا', 'فهذا', 'وهو', 'وقد', 'الل', 'يعني',
  'كلام', 'كلاما', 'وكلام', 'فلان',
};

bool _isStop(String w) => _stop.contains(w) || w.length < 2;

/// Token equality: exact, or a likely typo ([fuzzy.isFuzzyMatch]) for words
/// of 4+ letters whose lengths are close. Memoised — the same pairs recur.
class _Eq {
  final Map<String, bool> _memo = {};
  bool call(String a, String b) {
    if (a == b) return true;
    if (a.length < 4 || b.length < 4 || (a.length - b.length).abs() > 2) return false;
    final k = a.compareTo(b) < 0 ? '$a|$b' : '$b|$a';
    return _memo[k] ??= fuzzy.isFuzzyMatch(a, b);
  }
}

/// One of the 50, prepared for matching from its tree's root quote (the
/// matn as Ibn Rajab heads the chapter) and its title (the famous phrase).
class MizanHadith {
  MizanHadith({required this.number, required this.asset, required this.title, required String matn})
      : matnTokens = mizanTokens(matn),
        titleTokens = mizanTokens(title);

  final int number;
  final String asset;
  final String title;
  final List<String> matnTokens;
  final List<String> titleTokens;
}

/// A hadith the pasted text cites. [run] = meaningful words in the longest
/// stretch quoted in a row; [titleHit] = its famous phrase appears whole.
class MizanHadithMatch {
  const MizanHadithMatch(this.hadith, {required this.run, required this.titleHit});
  final MizanHadith hadith;
  final int run;
  final bool titleHit;
}

/// Minimum meaningful (non-particle) words quoted in a row to call a hadith
/// «cited» without its famous phrase.
const int kMizanMinRun = 4;

/// Hadiths among [corpus] that [text] cites, strongest first. Ties are all
/// returned — the student chooses, the app never picks for them.
List<MizanHadithMatch> detectHadiths(String text, List<MizanHadith> corpus) {
  final input = mizanTokens(text);
  if (input.isEmpty) return const [];
  final eq = _Eq();
  final out = <MizanHadithMatch>[];
  for (final h in corpus) {
    final run = _longestMeaningfulRun(input, h.matnTokens, eq);
    final titleHit = h.titleTokens.length >= 2 &&
        h.titleTokens.any((w) => !_isStop(w)) &&
        _containsRun(input, h.titleTokens, eq);
    if (run >= kMizanMinRun || titleHit) out.add(MizanHadithMatch(h, run: run, titleHit: titleHit));
  }
  out.sort((a, b) {
    final t = (b.titleHit ? 1 : 0).compareTo(a.titleHit ? 1 : 0);
    return t != 0 ? t : b.run.compareTo(a.run);
  });
  return out;
}

/// Longest common contiguous stretch, counting only meaningful words.
int _longestMeaningfulRun(List<String> a, List<String> b, _Eq eq) {
  var best = 0;
  var prev = List<int>.filled(b.length + 1, 0);
  for (var i = 1; i <= a.length; i++) {
    final cur = List<int>.filled(b.length + 1, 0);
    final w = a[i - 1];
    for (var j = 1; j <= b.length; j++) {
      if (eq(w, b[j - 1])) {
        // Stretch length in meaningful words; particles keep the stretch
        // alive without adding to it. A stretch that never had a
        // meaningful word stays at 0.
        cur[j] = prev[j - 1] + (_isStop(w) ? 0 : 1);
        if (prev[j - 1] == 0 && _isStop(w)) cur[j] = 0;
        if (cur[j] > best) best = cur[j];
      }
    }
    prev = cur;
  }
  return best;
}

bool _containsRun(List<String> hay, List<String> needle, _Eq eq) {
  for (var i = 0; i + needle.length <= hay.length; i++) {
    var ok = true;
    for (var k = 0; k < needle.length && ok; k++) {
      ok = eq(hay[i + k], needle[k]);
    }
    if (ok) return true;
  }
  return false;
}

/// Light stem for meaning-overlap only (never for identifying a hadith):
/// peels the commonest clitics so «الأسباب» meets «أسبابه» and «وتجلس»
/// meets «الجلوس»'s neighbours no better than chance — deliberately crude,
/// always leaving ≥ 3 letters.
String mizanStem(String w) {
  var s = w;
  if (s.length > 4 && (s.startsWith('و') || s.startsWith('ف'))) s = s.substring(1);
  for (final p in const ['بال', 'كال', 'فال', 'وال', 'لل', 'ال']) {
    if (s.startsWith(p) && s.length - p.length >= 3) {
      s = s.substring(p.length);
      break;
    }
  }
  if (s.length > 4 && (s.startsWith('ب') || s.startsWith('ل'))) s = s.substring(1);
  for (final x in const ['هما', 'كم', 'هم', 'ها', 'ات', 'ون', 'ين', 'ه', 'ك']) {
    if (s.endsWith(x) && s.length - x.length >= 3) {
      s = s.substring(0, s.length - x.length);
      break;
    }
  }
  return s;
}

List<String> _stems(String text) => [
  for (final w in mizanTokens(text))
    if (!_isStop(w))
      if (mizanStem(w) case final s when !_isStop(s)) s,
];

/// A branch of the tree that shares words with the speaker's statement.
class MizanTouch {
  const MizanTouch(this.node, this.shared);
  final TashjeerNode node;

  /// The speaker's own words found in this branch, rarest first.
  final List<String> shared;
}

/// Branches of [tree] the statement touches: they share at least one of
/// the statement's words that is rare inside this tree (found in ≤ ⅓ of
/// its quoted branches — words every branch repeats, like the hadith's own
/// key word, say nothing). Strongest [limit] only, rarest shared words
/// weigh most. The shared words are returned so the student sees WHY a
/// branch is marked; no number is meant to be shown.
List<MizanTouch> touchedNodes(String text, TashjeerTree tree, {int limit = 4}) {
  final eq = _Eq();
  final quoted = [for (final n in tree.byId.values) if (n != tree.root && n.quote.isNotEmpty) n];
  if (quoted.isEmpty) return const [];
  final words = _stems(text).toSet();
  if (words.isEmpty) return const [];
  final nodeTokens = {for (final n in quoted) n: _stems(n.quote).toSet()};
  bool inNode(String w, Set<String> toks) => toks.contains(w) || toks.any((t) => eq(w, t));
  final df = {for (final w in words) w: quoted.where((n) => inNode(w, nodeTokens[n]!)).length};
  final rareLimit = math.max(1, quoted.length ~/ 3);
  final out = <(MizanTouch, double)>[];
  for (final n in quoted) {
    final shared = [
      for (final w in words)
        if (df[w]! > 0 && df[w]! <= rareLimit && inNode(w, nodeTokens[n]!)) w,
    ]..sort((a, b) => df[a]!.compareTo(df[b]!));
    if (shared.isEmpty) continue;
    final weight = shared.fold<double>(0, (s, w) => s + math.log(quoted.length / df[w]!));
    out.add((MizanTouch(n, shared), weight));
  }
  out.sort((a, b) => b.$2.compareTo(a.$2));
  return [for (final r in out.take(limit)) r.$1];
}

/// Phrases that attribute words to the Prophet ﷺ (normalised).
const List<String> _attribution = [
  'قال رسول الله', 'قال النبي', 'عن النبي', 'عن رسول الله', 'يقول النبي', 'يقول رسول الله',
  'صلي الله عليه وسلم', 'عليه الصلاه والسلام', 'في الحديث', 'في الحديث الصحيح', 'جاء في الحديث', 'روي عن النبي',
];

/// Whether [text] attributes something to the Prophet ﷺ.
bool attributesToProphet(String text) {
  final t = ' ${mizanTokens(text).join(' ')} ';
  return _attribution.any((p) => t.contains(' $p '));
}

/// Stretches of [text] that are probably an ayah: whatever sits inside
/// ﴿…﴾, and up to 8 words after «قال تعالى / قوله تعالى / يقول الله». The
/// caller looks each one up in the muṣḥaf; nothing is assumed from here.
List<String> ayahCandidateSpans(String text) {
  final spans = <String>[];
  for (final m in RegExp(r'﴿([^﴾]{3,})﴾').allMatches(text)) {
    final toks = mizanTokens(m.group(1)!);
    if (toks.length >= 3) spans.add(toks.take(8).join(' '));
  }
  final toks = mizanTokens(text.replaceAll(RegExp(r'﴿[^﴾]*﴾'), ' . '));
  const markers = [
    ['قال', 'تعالي'], ['قوله', 'تعالي'], ['لقوله', 'تعالي'], ['وقوله', 'تعالي'], ['يقول', 'الله'],
    ['قال', 'الله', 'تعالي'], ['قال', 'الله', 'عز', 'وجل'], ['يقول', 'الله', 'تعالي'],
  ];
  for (var i = 0; i < toks.length; i++) {
    for (final mk in markers) {
      if (i + mk.length > toks.length) continue;
      var ok = true;
      for (var k = 0; k < mk.length && ok; k++) {
        ok = toks[i + k] == mk[k];
      }
      if (!ok) continue;
      var start = i + mk.length;
      while (start < toks.length && const {'تعالي', 'عز', 'وجل'}.contains(toks[start])) {
        start++;
      }
      final span = toks.skip(start).take(8).toList();
      if (span.length >= 4) spans.add(span.join(' '));
    }
  }
  return spans.toSet().toList();
}
