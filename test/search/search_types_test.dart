import 'package:flutter_test/flutter_test.dart';
import 'package:talib_alilm_app/search/search_kind.dart';
import 'package:talib_alilm_app/search/search_types.dart';

void main() {
  group('SearchKind', () {
    test('key round-trips through searchKindFromKey', () {
      for (final k in SearchKind.values) {
        expect(searchKindFromKey(k.key), k);
      }
      expect(searchKindFromKey('nope'), isNull);
    });

    test('isUserContent flags exactly the 5 personal kinds', () {
      final user = SearchKind.values.where((k) => k.isUserContent).toSet();
      expect(user, {
        SearchKind.userNote,
        SearchKind.ayahStudy,
        SearchKind.turathNote,
        SearchKind.turathQuote,
        SearchKind.turathBenefit,
      });
    });

    test('SearchScope.kinds partitions cleanly; all -> null', () {
      expect(SearchScope.all.kinds, isNull);
      // every non-user, non-special kind lands in a scope
      for (final k in SearchKind.values) {
        final scope = k.scope;
        expect(scope.kinds, contains(k));
      }
      expect(SearchScope.myNotes.kinds,
          SearchKind.values.where((k) => k.isUserContent).toSet());
    });

    test('labelKey shape', () {
      expect(SearchKind.ayah.labelKey, 'search_kind_ayah');
      expect(SearchScope.quran.labelKey, 'search_scope_quran');
    });
  });

  group('value equality', () {
    test('QuranRef', () {
      expect(const QuranRef(2, 255), const QuranRef(2, 255));
      expect(const QuranRef(2), isNot(const QuranRef(2, 1)));
      expect(const QuranRef(2, 255).toJson(), {'s': 2, 'a': 255});
      expect(const QuranRef(2).toJson(), {'s': 2});
    });
    test('HadithRef', () {
      expect(const HadithRef(40), const HadithRef(40));
      expect(const HadithRef(40).toJson(), {'id': 40});
    });
    test('SearchSpan', () {
      expect(const SearchSpan(1, 4), const SearchSpan(1, 4));
      expect(const SearchSpan(1, 4), isNot(const SearchSpan(1, 5)));
    });
  });

  test('SearchResults.empty is inert', () {
    expect(SearchResults.empty.isEmpty, isTrue);
    expect(SearchResults.empty.totalHits, 0);
    expect(SearchResults.empty.plan.intent, QueryIntent.freeText);
  });

  test('SearchQueryPlan.isReference', () {
    const p = SearchQueryPlan(
      intent: QueryIntent.reference,
      raw: '2:255',
      normalized: '2:255',
      quranRef: QuranRef(2, 255),
    );
    expect(p.isReference, isTrue);
    const q = SearchQueryPlan(
        intent: QueryIntent.freeText, raw: 'صبر', normalized: 'صبر');
    expect(q.isReference, isFalse);
  });
}
