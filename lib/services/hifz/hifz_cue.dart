/// How much of an ayah shows while the student recites it from memory
/// («كرّر غيبًا» in `PageHifzSessionScreen`, 2026-12-17).
///
/// Hifz apps that students rate highly (Tarteel's memorization mode, and
/// the progressive-hiding finding in docs/memorization/
/// 14-TARTEEL-REVIEW-FINDINGS.md) let the student choose how strong the cue
/// is and uncover an ayah one word at a time, instead of all or nothing.
/// The cue only changes what is shown — never the text itself, never the
/// review schedule.
library;

enum HifzHideLevel {
  /// The first word of the ayah, the rest hidden (the screen's first mode).
  firstWord,

  /// The first letter of every word — the classic «أوائل الكلمات» cue.
  firstLetters,

  /// Nothing but the ayah number.
  all,
}

final RegExp _combiningMark = RegExp('[\u064B-\u065F\u0670\u06D6-\u06ED]');

/// Letters that never join to the next one — no tatweel after them.
const _nonJoining = {
  'ا',
  'أ',
  'إ',
  'آ',
  'ٱ',
  'د',
  'ذ',
  'ر',
  'ز',
  'و',
  'ؤ',
  'ء',
  'ة',
  'ى',
};

/// The first letter of [word] with its vowel marks, drawn as the start of a
/// word («بِـ») so it reads as a cue, not a whole word.
String firstLetterCue(String word) {
  if (word.isEmpty) return word;
  final runes = word.runes.toList();
  final b = StringBuffer(String.fromCharCode(runes.first));
  var i = 1;
  while (i < runes.length &&
      _combiningMark.hasMatch(String.fromCharCode(runes[i]))) {
    b.writeCharCode(runes[i]);
    i++;
  }
  final first = String.fromCharCode(runes.first);
  if (i < runes.length && !_nonJoining.contains(first)) b.write('ـ');
  return b.toString();
}

/// What to show of [text] at [level], with the first [revealedWords] words
/// uncovered in full (tapping the ayah uncovers one more each time).
String hifzCueText(String text, HifzHideLevel level, {int revealedWords = 0}) {
  final words = text.split(' ').where((w) => w.isNotEmpty).toList();
  if (words.isEmpty) return text;
  if (revealedWords >= words.length) return words.join(' ');
  final shown = words.take(revealedWords).toList();
  final rest = words.skip(revealedWords).toList();
  switch (level) {
    case HifzHideLevel.firstWord:
      // The first word always shows, so each tap uncovers the word after it.
      final upTo = revealedWords + 1;
      if (upTo >= words.length) return words.join(' ');
      return '${words.take(upTo).join(' ')} …';
    case HifzHideLevel.firstLetters:
      return [...shown, ...rest.map(firstLetterCue)].join(' ');
    case HifzHideLevel.all:
      return shown.isEmpty ? '…' : '${shown.join(' ')} …';
  }
}

/// How many words an ayah has (taps needed to uncover it all).
int hifzWordCount(String text) =>
    text.split(' ').where((w) => w.isNotEmpty).length;

/// Whether [text] already shows in full at [level] after [revealedWords]
/// taps (the first-word cue starts one word ahead).
bool hifzCueComplete(String text, HifzHideLevel level, int revealedWords) =>
    revealedWords + (level == HifzHideLevel.firstWord ? 1 : 0) >=
    hifzWordCount(text);
