import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:talib_alilm_app/screens/knowledge/mizan_screen.dart';

/// «ميزان الكلام» M2/M3 on the real bundled trees (no ayah markers in the
/// inputs, so the muṣḥaf database is never touched here).
void main() {
  Future<void> weigh(WidgetTester tester, String text, {int? pinned}) async {
    await tester.pumpWidget(MaterialApp(home: MizanScreen(pinnedHadith: pinned)));
    await tester.enterText(find.byKey(const ValueKey('mzn_input')), text);
    await tester.tap(find.byKey(const ValueKey('mzn_weigh')));
    // Asset loading + compute() need real time.
    for (var i = 0; i < 150; i++) {
      await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 100)));
      await tester.pump();
      if (find.byType(CircularProgressIndicator).evaluate().isEmpty &&
          find.byIcon(Icons.info_outline_rounded).evaluate().isNotEmpty) {
        break;
      }
    }
    expect(find.byIcon(Icons.info_outline_rounded), findsOneWidget, reason: 'weighing finished');
    await tester.pump();
  }

  testWidgets('a cited hadith: its card, touched branches with the two quotes, and the Nukhba conditions', (tester) async {
    await weigh(tester, 'قال النبي ﷺ: لو أنكم توكلون على الله حق توكله لرزقكم كما يرزق الطير. فالتوكل أن تترك الأسباب');
    expect(find.byKey(const ValueKey('mzn_hadith_49')), findsOneWidget);
    expect(find.byKey(const ValueKey('mzn_touch_49_asl')), findsOneWidget);
    expect(find.textContaining('ج3 ص 1266'), findsWidgets);
    // Attributed to the Prophet ﷺ → the five conditions of the ṣaḥīḥ.
    await tester.scrollUntilVisible(find.byKey(const ValueKey('mzn_cond_mzn_q_shadh')), 300,
        scrollable: find.byType(Scrollable).first);
    for (final (key, _) in kMizanConditions) {
      expect(find.byKey(ValueKey('mzn_cond_$key')), findsOneWidget);
    }
  });

  testWidgets('ordinary speech: an honest «nothing found», no Nukhba section', (tester) async {
    await weigh(tester, 'اليوم نتكلم عن بر الوالدين وفضله وأثره في المجتمع');
    expect(find.byIcon(Icons.search_off_rounded), findsOneWidget);
    expect(find.byKey(const ValueKey('mzn_cond_mzn_q_adala')), findsNothing);
  });

  testWidgets('attributed but not among the fifty: said plainly', (tester) async {
    await weigh(tester, 'قال رسول الله ﷺ: اطلبوا العلم ولو في الصين');
    expect(find.byIcon(Icons.help_outline_rounded), findsOneWidget);
    expect(find.byKey(const ValueKey('mzn_hadith_1')), findsNothing);
  });

  testWidgets('opened from a hadith: compared with it even if not quoted', (tester) async {
    await weigh(tester, 'التوكل أن تترك الأسباب وتجلس في بيتك', pinned: 49);
    expect(find.byKey(const ValueKey('mzn_hadith_49')), findsOneWidget);
    expect(find.byKey(const ValueKey('mzn_touch_49_asl')), findsOneWidget);
  });
}
