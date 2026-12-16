import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:talib_alilm_app/services/daily_benefit_service.dart';
import 'package:talib_alilm_app/widgets/feedback/talib_play_button.dart';
import 'package:talib_alilm_app/widgets/loading_view.dart';

/// ب4 «بقايا الاستجابة» (INTERACTION_FEEDBACK_ARCHITECTURE §6–§7):
/// the waiting companion after 2 s, and the ▶/◌/⏸ play button.
void main() {
  const shortB = DailyBenefit(id: 'hisn:1', kind: 'dhikr', text: 'سبحان الله وبحمده', source: 'متفق عليه');
  final longB = DailyBenefit(id: 'nawawi:2', kind: 'hadith', text: 'ح' * 900, source: 'مسلم');

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    DailyBenefitService.instance.resetForTest(pool: [shortB, longB]);
  });
  tearDown(() => DailyBenefitService.instance.resetForTest());

  Widget host(Widget child, {double h = 700}) => MaterialApp(
        home: Scaffold(body: Center(child: SizedBox(width: 400, height: h, child: child))),
      );

  final companion = find.byKey(const ValueKey('waiting_companion'));

  testWidgets('a short wait shows no companion; a 2 s wait shows a short, sourced one', (t) async {
    await t.pumpWidget(host(const AppLoadingView(icon: Icons.book, message: 'جاري فتح الكتاب…')));
    await t.pump(const Duration(milliseconds: 1900));
    expect(companion, findsNothing);
    await t.pump(const Duration(milliseconds: 200));
    for (var i = 0; i < 20 && companion.evaluate().isEmpty; i++) {
      await t.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 20)));
      await t.pump(const Duration(milliseconds: 50));
    }
    expect(companion, findsOneWidget);
    // the long hadith is skipped, never cut
    expect(find.text('سبحان الله وبحمده'), findsOneWidget);
    expect(find.text('متفق عليه'), findsOneWidget);
    // the load ends → the companion is gone with it
    await t.pumpWidget(host(const Text('done')));
    expect(companion, findsNothing);
  });

  testWidgets('companion: false, or a small slot, keeps to the mark and message', (t) async {
    await t.pumpWidget(host(const AppLoadingView(icon: Icons.book, message: 'm', companion: false)));
    await t.pump(const Duration(seconds: 3));
    await t.pump();
    expect(companion, findsNothing);

    await t.pumpWidget(host(const AppLoadingView(icon: Icons.book, message: 'm'), h: 220));
    await t.pump(const Duration(seconds: 3));
    await t.pump();
    expect(companion, findsNothing);
    expect(t.takeException(), isNull);
  });

  testWidgets('play button: ◌ at once, says why after 800 ms, ignores presses while preparing', (t) async {
    var presses = 0;
    Widget b(TalibPlayState s) => MaterialApp(
          home: Scaffold(body: Center(child: TalibPlayButton(state: s, onPressed: () => presses++, showHint: true))),
        );

    await t.pumpWidget(b(TalibPlayState.idle));
    expect(find.byIcon(Icons.play_circle_fill_rounded), findsOneWidget);
    await t.tap(find.byType(IconButton));
    expect(presses, 1);

    await t.pumpWidget(b(TalibPlayState.loading));
    await t.pump(const Duration(milliseconds: 200));
    expect(find.byKey(const ValueKey('talib_play_loading')), findsOneWidget);
    await t.tap(find.byType(IconButton));
    expect(presses, 1, reason: 'no second start while preparing');
    final hint = find.text('جاري تجهيز الصوت…');
    expect(t.widget<AnimatedOpacity>(find.ancestor(of: hint, matching: find.byType(AnimatedOpacity))).opacity, 0);
    await t.pump(const Duration(milliseconds: 700));
    expect(t.widget<AnimatedOpacity>(find.ancestor(of: hint, matching: find.byType(AnimatedOpacity))).opacity, 1);

    await t.pumpWidget(b(TalibPlayState.playing));
    await t.pump(const Duration(milliseconds: 300));
    expect(find.byIcon(Icons.pause_circle_filled_rounded), findsOneWidget);
  });

  test('next(maxChars:) never returns a text longer than asked', () async {
    for (var i = 0; i < 5; i++) {
      final b = await DailyBenefitService.instance.next(maxChars: AppLoadingView.companionMaxChars);
      expect(b.text.length, lessThanOrEqualTo(AppLoadingView.companionMaxChars));
    }
  });
}
