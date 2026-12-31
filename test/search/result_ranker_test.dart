import 'package:flutter_test/flutter_test.dart';
import 'package:talib_alilm_app/utils/arabic_normalize.dart';
import 'package:talib_alilm_app/search/result_ranker.dart';
import 'package:talib_alilm_app/search/search_kind.dart';
import 'package:talib_alilm_app/search/search_repository.dart';
import 'package:talib_alilm_app/search/search_types.dart';

SearchRow _row(
  String key,
  SearchKind kind, {
  String body = '',
  double weight = 1.0,
  String? userId,
  double bm25 = 0,
}) =>
    SearchRow(
      rowid: key.hashCode & 0x7fffffff,
      docKey: key,
      kind: kind,
      ref: const {},
      title: key,
      body: body.isEmpty ? key : body,
      bodyNorm: body.isEmpty ? key : body,
      weight: weight,
      userId: userId,
      bm25: bm25,
    );

SearchQueryPlan _plan(
  String normalized, {
  List<String>? tokens,
  String? phrase,
  Map<String, String> filters = const {},
}) =>
    SearchQueryPlan(
      intent: phrase != null ? QueryIntent.exactPhrase : QueryIntent.freeText,
      raw: normalized,
      normalized: normalized,
      tokens: tokens ?? normalized.split(' '),
      phrase: phrase,
      ftsTerms: tokens ?? normalized.split(' '),
      fieldFilters: filters,
    );

void main() {
  const ranker = ResultRanker();

  test('RRF: a doc ranked well by two strategies beats a single-list leader',
      () {
    final a = _row('a', SearchKind.tafsir);
    final b = _row('b', SearchKind.tafsir);
    final c = _row('c', SearchKind.tafsir);
    final res = ranker.fuse(
      _plan('x'),
      [
        StrategyResult(StrategyKind.lexical, [c, a, b]), // a is 2nd
        StrategyResult(StrategyKind.phrase, [a, b]), // a is 1st
      ],
      limit: 10,
    );
    expect(res.groups.single.hits.first.docKey, 'a');
  });

  test('source weight tilts ties', () {
    final light = _row('t', SearchKind.tafsir, weight: 1.0);
    final heavy = _row('a', SearchKind.ayah, weight: 1.5);
    final res = ranker.fuse(_plan('x'), [
      StrategyResult(StrategyKind.lexical, [light, heavy]),
    ], limit: 10);
    // heavy is 2nd in the list but its 1.5 weight overtakes
    expect(res.groups.first.kind, SearchKind.ayah);
  });

  test('exact-phrase bonus lifts a doc that contains the phrase', () {
    final withPhrase = _row('p', SearchKind.tafsir, body: 'قبل الصبر الجميل بعد');
    final without = _row('n', SearchKind.tafsir, body: 'الصبر وحده');
    final res = ranker.fuse(
      _plan('الصبر الجميل', phrase: 'الصبر الجميل'),
      [
        StrategyResult(StrategyKind.lexical, [without, withPhrase]),
      ],
      limit: 10,
    );
    expect(res.groups.single.hits.first.docKey, 'p');
    expect(res.groups.single.hits.first.reason, MatchReason.phrase);
  });

  test('fuzzy-only match is penalised and labelled', () {
    final solid = _row('s', SearchKind.tafsir);
    final fuzzy = _row('f', SearchKind.tafsir);
    final res = ranker.fuse(_plan('x'), [
      StrategyResult(StrategyKind.lexical, [solid]),
      StrategyResult(StrategyKind.fuzzy, [fuzzy, solid]),
    ], limit: 10);
    expect(res.groups.single.hits.first.docKey, 's');
    final fHit =
        res.groups.single.hits.firstWhere((h) => h.docKey == 'f');
    expect(fHit.reason, MatchReason.fuzzy);
  });

  test('personalisation nudges the user\'s own note up', () {
    final mine = _row('m', SearchKind.ayahStudy, userId: 'local');
    final other = _row('o', SearchKind.ayahStudy);
    final res = ranker.fuse(_plan('x'), [
      StrategyResult(StrategyKind.lexical, [other, mine]),
    ], limit: 10);
    expect(res.groups.single.hits.first.docKey, 'm');
  });

  test('groups come back in SearchKind order, empties dropped', () {
    final res = ranker.fuse(_plan('x'), [
      StrategyResult(StrategyKind.lexical, [
        _row('h', SearchKind.hadith),
        _row('a', SearchKind.ayah),
        _row('n', SearchKind.userNote),
      ]),
    ], limit: 10);
    expect(res.groups.map((g) => g.kind).toList(),
        [SearchKind.ayah, SearchKind.hadith, SearchKind.userNote]);
    expect(res.totalHits, 3);
  });

  group('snippet + spans', () {
    test('windows around the first match, marks every occurrence', () {
      final body = 'كلام طويل جدا قبل الكلمة ثم الصبر هنا وبعدها الصبر مرة '
          'أخرى ثم كلام طويل جدا بعد ذلك لملء النافذة تماما';
      final (snip, spans) = ranker.snippetOf(body, ['الصبر']);
      expect(snip, contains('الصبر'));
      expect(spans.length, greaterThanOrEqualTo(2));
      for (final s in spans) {
        expect(snip.substring(s.start, s.end), 'الصبر');
      }
    });

    test('diacritic body, tashkīl-free term → span covers the display glyphs',
        () {
      final (snip, spans) =
          ranker.snippetOf('فَٱصْبِرْ ۖ إِنَّ ٱلصَّبْرَ جَمِيلٌ', ['الصبر']);
      expect(spans, hasLength(1));
      final marked = snip.substring(spans.first.start, spans.first.end);
      expect(normalizeArabicForSearch(marked), 'الصبر'); // the tashkīl'd form
    });

    test('no term match → clipped body, no spans', () {
      final (snip, spans) = ranker.snippetOf('نص لا يحوي الكلمة', ['xyz']);
      expect(spans, isEmpty);
      expect(snip, startsWith('نص'));
    });

    test('empty body', () {
      expect(ranker.snippetOf('', ['x']), ('', const <SearchSpan>[]));
    });
  });

  test('single(): reference hit, no fusion', () {
    final res = ranker.single(
      _plan('2:255'),
      _row('ayah:2:255', SearchKind.ayah, body: 'اللَّهُ لَا إِلَٰهَ إِلَّا هُوَ'),
    );
    expect(res.groups.single.hits.single.reason, MatchReason.direct);
    expect(res.groups.single.hits.single.spans, isEmpty);
  });

  test('single(null) → empty', () {
    expect(ranker.single(_plan('x'), null).isEmpty, isTrue);
  });
}
