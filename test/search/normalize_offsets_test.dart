import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:talib_alilm_app/search/normalize_offsets.dart';
import 'package:talib_alilm_app/utils/arabic_normalize.dart';

/// S1-b — [normalizeForSearchWithOffsets] must produce exactly what
/// [normalizeArabicForSearch] does, and its offset map must be a valid,
/// non-decreasing index back into the original.

/// Real Uthmani-style fragments + every tricky form `arabic_normalize.dart`'s
/// own comments call out (dagger alef's roles, the U+0653 maddah, tatweel,
/// ta-marbuta, alef variants).
const _samples = <String>[
  'بِسْمِ ٱللَّهِ ٱلرَّحْمَٰنِ ٱلرَّحِيمِ',
  'ٱلْحَمْدُ لِلَّهِ رَبِّ ٱلْعَٰلَمِينَ',
  'مَٰلِكِ يَوْمِ ٱلدِّينِ',
  'إِيَّاكَ نَعْبُدُ وَإِيَّاكَ نَسْتَعِينُ',
  'ٱهْدِنَا ٱلصِّرَٰطَ ٱلْمُسْتَقِيمَ',
  'صِرَٰطَ ٱلَّذِينَ أَنْعَمْتَ عَلَيْهِمْ',
  'وَأَقِيمُوا۟ ٱلصَّلَوٰةَ وَءَاتُوا۟ ٱلزَّكَوٰةَ',
  'إِنَّ ٱللَّهَ عَلَىٰ كُلِّ شَىْءٍ قَدِيرٌ',
  'وَقَالَ مُوسَىٰ رَبِّى',
  'هَٰذَا وَذَٰلِكَ وَلَٰكِنَّ ٱلنَّاسَ',
  'إِنَّ ٱلَّذِينَ كَفَرُوا۟ سَوَآءٌ عَلَيْهِمْ',
  'وَٱلَّذِينَ فِى أَمْوَٰلِهِمْ حَقٌّ مَّعْلُومٌ',
  'لِلْفُقَرَآءِ ٱلَّذِينَ أُحْصِرُوا۟',
  'ٱلظَّٰلِمِينَ وَٱلْمُهْتَدِينَ',
  'كَذَٰلِكَ يُبَيِّنُ ٱللَّهُ لَكُمُ ٱلْـَٔايَٰتِ',
  'رَحْمَةً لِّلْعَٰلَمِينَ',
  'قُلْ هُوَ ٱللَّهُ أَحَدٌ',
  'ٱلصَّبْرُ عِنْدَ ٱلصَّدْمَةِ ٱلْأُولَىٰ',
  'مِنَ ٱلْجِنَّةِ وَٱلنَّاسِ',
  'تَبَٰرَكَ ٱلَّذِى بِيَدِهِ ٱلْمُلْكُ',
  'الطالب المجتهد يقرأ القرآن كل يوم', // plain modern Arabic, no marks
  'ـــالتطويلـــ في وسط الكلمة', // kashida
  '', // empty
  'a b c 123', // non-Arabic
];

typedef _Rule = ({Pattern from, String Function(Match) to});

// Mirrors normalizeArabicForSearch, step for step. `_d` = the optional
// tatweel/diacritic filler that can sit between letters in the Uthmani rasm.
const _d = '[ـً-ٕ]*';
final List<_Rule> _rules = [
  (from: 'وٰ', to: (_) => 'ا'), // waw + dagger alef -> ا
  (from: 'ىٰ', to: (_) => 'ى'), // alif maqsura + dagger alef -> ى
  (from: RegExp('ه($_d)ٰ($_d[ذؤ])'), to: (m) => 'ه${m[1]}${m[2]}'), // هذا/هذه/هؤلاء
  (from: RegExp('ذ($_d)ٰ($_dل)'), to: (m) => 'ذ${m[1]}${m[2]}'), // ذلك/كذلك
  (from: RegExp('ل($_d)ٰ($_dك)'), to: (m) => 'ل${m[1]}${m[2]}'), // لكن
  (from: RegExp('ح($_dم$_d)ٰ($_dن)'), to: (m) => 'ح${m[1]}${m[2]}'), // الرحمن
  (from: 'ٰ', to: (_) => 'ا'), // remaining dagger alef -> ا
  (from: RegExp('[ً-ٯۖ-ۭ]'), to: (_) => ''), // tashkeel + waqf/small-mark block
  (from: 'ـ', to: (_) => ''), // tatweel
  (from: RegExp('[أإآٱ]'), to: (_) => 'ا'), // alef variants -> ا
  (from: 'ى', to: (_) => 'ي'), // alef maksura -> ya
  (from: 'ة', to: (_) => 'ه'), // ta marbuta -> ha
];

/// The original rule-by-rule version, kept as the reference.
Normalized _ruleByRule(String input) {
  var text = input;
  // origin index of each current char; starts as identity.
  var map = List<int>.generate(input.length + 1, (i) => i);

  for (final rule in _rules) {
    final sb = StringBuffer();
    final next = <int>[];
    var last = 0;
    for (final m in rule.from.allMatches(text)) {
      for (var i = last; i < m.start; i++) {
        sb.writeCharCode(text.codeUnitAt(i));
        next.add(map[i]);
      }
      final repl = rule.to(m);
      final anchor = map[m.start];
      for (var i = 0; i < repl.length; i++) {
        sb.writeCharCode(repl.codeUnitAt(i));
        next.add(anchor);
      }
      last = m.end;
    }
    for (var i = last; i < text.length; i++) {
      sb.writeCharCode(text.codeUnitAt(i));
      next.add(map[i]);
    }
    next.add(input.length); // fence post
    text = sb.toString();
    map = next;
  }

  return Normalized(text, map);
}

void main() {
  test('one pass == rule by rule, text and offsets, on random strings', () {
    // Dense in the characters the rules react to, so rare sequences do occur.
    const alphabet = 'هذؤلكحمنوىيةأإآٱابت \u0640\u064B\u064E\u0651\u0653\u0655'
        '\u0656\u0670\u0670\u0670\u0670\u06D6\u06ED\u066Aa1';
    final rnd = Random(1);
    for (var n = 0; n < 200000; n++) {
      final s = String.fromCharCodes([
        for (var i = rnd.nextInt(14); i > 0; i--)
          alphabet.codeUnitAt(rnd.nextInt(alphabet.length)),
      ]);
      final got = normalizeForSearchWithOffsets(s), want = _ruleByRule(s);
      if (got.text != want.text || got.map.join(',') != want.map.join(',')) {
        fail('diverged on ${s.codeUnits.map((c) => c.toRadixString(16))}');
      }
      if (got.text != normalizeArabicForSearch(s)) fail('text diverged: $s');
    }
  });

  test('Arabic digits fold to ASCII and keep their offsets', () {
    final r = normalizeForSearchWithOffsets('سَنة ١٢٣');
    expect(r.text, 'سنه 123');
    expect(r.text, normalizeForSearch('سَنة ١٢٣'));
    expect(r.toOriginal(4, 7), (5, 8));
    // Quran text search depends on the shared function still dropping them.
    expect(normalizeArabicForSearch('سنة ١٢٣'), 'سنه ');
  });

  test('text output == normalizeArabicForSearch for every sample', () {
    for (final s in _samples) {
      expect(normalizeForSearchWithOffsets(s).text, normalizeArabicForSearch(s),
          reason: 'diverged on: $s');
    }
  });

  test('offset map invariants', () {
    for (final s in _samples) {
      final r = normalizeForSearchWithOffsets(s);
      expect(r.map.length, r.text.length + 1, reason: 'fence-post length: $s');
      expect(r.map.last, s.length, reason: 'fence-post value: $s');
      for (var i = 0; i < r.map.length; i++) {
        expect(r.map[i], inInclusiveRange(0, s.length), reason: 'in range at $i: $s');
        if (i > 0) {
          expect(r.map[i], greaterThanOrEqualTo(r.map[i - 1]),
              reason: 'non-decreasing at $i: $s');
        }
      }
    }
  });

  test('a normalised token maps back onto text that re-normalises to it', () {
    for (final s in _samples) {
      final r = normalizeForSearchWithOffsets(s);
      final tokens = RegExp(r'\S+').allMatches(r.text);
      for (final t in tokens) {
        final (o0, o1) = r.toOriginal(t.start, t.end);
        final original = s.substring(o0, o1);
        // Re-normalising the mapped-back slice yields the same token (the
        // slice may include a leading/trailing mark that folds away).
        expect(normalizeArabicForSearch(original), t.group(0),
            reason: 'token "${t.group(0)}" -> "$original" in: $s');
      }
    }
  });

  test('deletion (tashkīl) maps the following char to its real origin', () {
    // "بِسْمِ" -> "بسم"; the "س" in the output must point at the "س" in the input.
    const src = 'بِسْمِ';
    final r = normalizeForSearchWithOffsets(src);
    expect(r.text, 'بسم');
    final sIdx = r.text.indexOf('س');
    expect(src[r.map[sIdx]], 'س');
  });

  test('collapse (وٰ -> ا) anchors on the waw', () {
    const src = 'ٱلصَّلَوٰةَ';
    final r = normalizeForSearchWithOffsets(src);
    expect(r.text, normalizeArabicForSearch(src)); // 'الصلاه'
    // every map entry still addressable in src
    for (final m in r.map) {
      expect(m, inInclusiveRange(0, src.length));
    }
  });
}
