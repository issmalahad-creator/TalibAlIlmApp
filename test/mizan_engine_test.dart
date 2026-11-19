import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:talib_alilm_app/models/tashjeer.dart';
import 'package:talib_alilm_app/services/mizan/mizan_engine.dart';

/// «ميزان الكلام» M1 (docs/quran/MIZAN_AL_KALAM_DESIGN.md §4) against the
/// real bundled trees — not fixtures — so a change to a tree is caught here.
void main() {
  final corpus = <MizanHadith>[];
  final trees = <int, TashjeerTree>{};
  setUpAll(() {
    final idx = jsonDecode(File('assets/knowledge_trees/tashjeer_index.json').readAsStringSync()) as Map;
    for (final e in (idx['trees'] as List).cast<Map<String, dynamic>>()) {
      final n = e['hadith'] as int?;
      if (n == null) continue;
      final t = TashjeerTree.fromJson(
          jsonDecode(File(e['asset'] as String).readAsStringSync()) as Map<String, dynamic>);
      trees[n] = t;
      corpus.add(MizanHadith(number: n, asset: e['asset'] as String, title: e['title'] as String, matn: t.root.quote));
    }
  });

  List<int> found(String s) => [for (final m in detectHadiths(s, corpus)) m.hadith.number];

  test('the corpus is the 50', () {
    expect(corpus.map((h) => h.number).toSet(), {for (var i = 1; i <= 50; i++) i});
  });

  test('every hadith is found first from its famous phrase', () {
    for (final h in corpus) {
      expect(found(h.title).first, h.number, reason: h.title);
    }
  });

  test('every hadith is found from a quoted stretch of its own wording', () {
    for (final h in corpus) {
      final toks = h.matnTokens;
      // The last ten words: past the isnad, inside the Prophet's words
      // (some root quotes are cut short with «…» by Ibn Rajab himself).
      final slice = toks.sublist((toks.length - 10).clamp(0, toks.length)).join(' ');
      expect(found(slice), contains(h.number), reason: '${h.number}: $slice');
    }
  });

  test('tashkeel, plain spelling and a typo all find the same hadith', () {
    expect(found('إِنَّمَا الأَعْمَالُ بِالنِّيَّاتِ').first, 1);
    expect(found('انما الاعمال بالنيات').first, 1);
    expect(found('انما الاعمل بالنيات').first, 1);
  });

  test('an isnad alone, or ordinary speech, cites nothing', () {
    expect(found('عن أبي هريرة رضي الله عنه قال قال رسول الله صلى الله عليه وسلم'), isEmpty);
    expect(found('الصلاة عماد الدين والصبر مفتاح الفرج والعلم نور'), isEmpty);
    expect(found('اليوم نتكلم عن بر الوالدين وفضله وأثره في المجتمع'), isEmpty);
    expect(found(''), isEmpty);
  });

  test('attribution to the Prophet ﷺ is noticed, and only then', () {
    expect(attributesToProphet('قال رسول الله ﷺ: الدين النصيحة'), isTrue);
    expect(attributesToProphet('جاء في الحديث أن الصدقة تطفئ الغضب'), isTrue);
    expect(attributesToProphet('عن النبي صلى الله عليه وسلم أنه قال'), isTrue);
    expect(attributesToProphet('قال الإمام أحمد: الناس محتاجون إلى العلم'), isFalse);
  });

  test('ayah candidates: inside ﴿…﴾ and after «قال تعالى»', () {
    expect(ayahCandidateSpans('قال الله: ﴿وَمَن يَتَّقِ اللَّهَ يَجْعَل لَّهُ مَخْرَجًا﴾ أي يجعل له فرجا'),
        contains('ومن يتق الله يجعل له مخرجا'));
    final s = ayahCandidateSpans('كما قال تعالى إن الله مع الصابرين، فاصبروا');
    expect(s, contains('ان الله مع الصابرين فاصبروا'));
    expect(ayahCandidateSpans('قال تعالى'), isEmpty);
    expect(ayahCandidateSpans('كلام عادي بلا آية'), isEmpty);
  });

  test('touched branches carry the shared words, strongest first, capped', () {
    final t = touchedNodes('التوكل أن تترك الأسباب وتجلس في بيتك فإن الله يرزق الطير', trees[49]!);
    expect(t.map((x) => x.node.id), contains('asl'));
    expect(t.first.shared, isNotEmpty);
    expect(t.length, lessThanOrEqualTo(4));
    expect(touchedNodes('', trees[49]!), isEmpty);
    expect(touchedNodes('قال فلان كلاما', trees[49]!), isEmpty);
  });

  test('the root and heading branches are never marked', () {
    for (final t in trees.values) {
      final touched = touchedNodes(t.root.quote, t, limit: 100);
      expect(touched.any((x) => x.node == t.root || x.node.quote.isEmpty), isFalse, reason: t.id);
    }
  });

  test('light stem peels clitics, keeps 3 letters', () {
    expect(mizanStem('الاسباب'), 'اسباب');
    expect(mizanStem('اسبابه'), 'اسباب');
    expect(mizanStem('والعلم'), 'علم');
    expect(mizanStem('علم'), 'علم');
  });
}
