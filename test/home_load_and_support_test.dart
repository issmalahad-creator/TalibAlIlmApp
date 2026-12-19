import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:talib_alilm_app/l10n/basic_translations.dart';
import 'package:talib_alilm_app/models/book_content.dart';
import 'package:talib_alilm_app/screens/home_screen.dart';
import 'package:talib_alilm_app/screens/support_screen.dart';
import 'package:talib_alilm_app/services/language_preference_service.dart';
import 'package:talib_alilm_app/services/telegram_service.dart';

// FIX_PLAN STR-P2 (Home stuck on its skeleton when a load fails) and
// STR-P3 (support form and FAQ on builds made with the example config).
void main() {
  group('homeLoadPart', () {
    test('returns the value when the read works', () async {
      final failures = <String>[];
      final v = await homeLoadPart('goals', () async => 7, 0, failures);
      expect(v, 7);
      expect(failures, isEmpty);
    });

    test('returns the fallback and records the part when the read throws', () async {
      final failures = <String>[];
      final v = await homeLoadPart<int>('tasks', () async => throw StateError('db'), 3, failures);
      expect(v, 3);
      expect(failures, ['tasks']);
    });

    test('also catches a read that throws before returning a Future', () async {
      final failures = <String>[];
      final v = await homeLoadPart<String>('profile', () => throw StateError('sync'), 'old', failures);
      expect(v, 'old');
      expect(failures, ['profile']);
    });
  });

  testWidgets('HomeLoadErrorRow shows the message and retries on tap', (tester) async {
    var retried = 0;
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(body: HomeLoadErrorRow(lang: 'en', onRetry: () async => retried++)),
    ));
    expect(find.text(basicText('home_load_failed', 'en')), findsOneWidget);
    await tester.tap(find.text(basicText('retry_action', 'en')));
    expect(retried, 1);
  });

  test('the Quran card counts surahs, so its label says surahs (STR-P5)', () {
    expect(basicText('surahs_memorized_so_far', 'en'), contains('surahs'));
    expect(basicText('surahs_memorized_so_far', 'ar'), contains('سورة'));
  });

  group('isTelegramConfigured', () {
    test('placeholders from app_config.example.dart are not a real bot', () {
      expect(
        isTelegramConfigured('REPLACE_WITH_NEW_BOT_TOKEN_FROM_BOTFATHER', ['REPLACE_WITH_YOUR_OWN_CHAT_ID']),
        isFalse,
      );
    });

    test('empty token or no chat ids is not configured', () {
      expect(isTelegramConfigured('', ['123']), isFalse);
      expect(isTelegramConfigured('123456:ABCdef', []), isFalse);
      expect(isTelegramConfigured('123456:ABCdef', ['', 'REPLACE_WITH_X']), isFalse);
    });

    test('a token of the bot shape with one real chat id is configured', () {
      expect(isTelegramConfigured('123456:ABCdef', ['REPLACE_WITH_X', '-1001234']), isTrue);
    });
  });

  group('faqWithFallback', () {
    test('an empty feed gives the built-in answers', () {
      final faq = faqWithFallback(const [], 'en');
      expect(faq, hasLength(2));
      expect(faq.first.question, basicText('faq_builtin_language_q', 'en'));
      expect(faq.every((f) => f.answer.isNotEmpty), isTrue);
    });

    test('the admin feed wins when it has entries', () {
      final feed = [FaqEntry(question: 'Q', answer: 'A', date: '2026-12-18')];
      expect(faqWithFallback(feed, 'en').single.question, 'Q');
    });

    test('blank feed entries are ignored', () {
      final feed = [FaqEntry(question: '  ', answer: '', date: '')];
      expect(faqWithFallback(feed, 'en'), hasLength(2));
    });
  });

  testWidgets('support screen on a build without a bot says so, keeps Send off and shows built-in FAQ',
      (tester) async {
    // CI builds copy app_config.example.dart, so this is the placeholder case.
    expect(TelegramService.configured, isFalse);
    LanguagePreferenceService.languageNotifier.value = 'en';
    addTearDown(() => LanguagePreferenceService.languageNotifier.value = LanguagePreferenceService.defaultLanguage);
    // Tall enough that the lazy ListView builds the whole FAQ.
    tester.view.physicalSize = const Size(800, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const MaterialApp(home: SupportScreen()));
    await tester.pumpAndSettle();

    expect(find.byKey(const ValueKey('support_not_set_up')), findsOneWidget);
    final send = tester.widget<ButtonStyleButton>(find.byWidgetPredicate((w) => w is FilledButton));
    expect(send.onPressed, isNull);
    expect(find.text(basicText('faq_builtin_language_q', 'en')), findsOneWidget);
    expect(find.text(basicText('faq_builtin_tour_q', 'en')), findsOneWidget);
  });
}
