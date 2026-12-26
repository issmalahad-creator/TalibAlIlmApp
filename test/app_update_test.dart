import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:talib_alilm_app/config/app_version.dart';
import 'package:talib_alilm_app/l10n/basic_translations.dart';
import 'package:talib_alilm_app/services/app_update_service.dart';
import 'package:talib_alilm_app/theme/app_theme.dart';
import 'package:talib_alilm_app/widgets/app_update_prompt.dart';

const _new = '{"version":"99.0.0","notes":{"ar":"إصلاحات","en":"Fixes"}}';

void main() {
  var calls = 0;
  var now = DateTime(2027, 1, 1, 8);

  AppUpdateService service(String body, {int status = 200, bool offline = false}) => AppUpdateService(
        now: () => now,
        client: MockClient((r) async {
          calls++;
          expect(r.url.toString(), AppUpdateService.manifestUrl);
          if (offline) throw http.ClientException('no network');
          return http.Response.bytes(utf8.encode(body), status);
        }),
      );

  setUp(() {
    calls = 0;
    now = DateTime(2027, 1, 1, 8);
    SharedPreferences.setMockInitialValues({});
  });

  test('compares versions by number, never by text', () {
    expect(AppUpdateService.isNewer('1.0.10', '1.0.9'), isTrue);
    expect(AppUpdateService.isNewer('1.1', '1.0.9'), isTrue);
    expect(AppUpdateService.isNewer('1.0', '1.0.0'), isFalse);
    expect(AppUpdateService.isNewer('0.9.9', '1.0.0'), isFalse);
    expect(AppUpdateService.isNewer('latest', '1.0.0'), isFalse);
  });

  test('reports a newer version with its notes', () async {
    final (status, update) = await service(_new).check();
    expect(status, UpdateStatus.available);
    expect(update!.version, '99.0.0');
    expect(update.notesFor('en'), 'Fixes');
    expect(update.notesFor('so'), 'إصلاحات');
  });

  test('same version is up to date; bad answers count as offline', () async {
    expect((await service('{"version":"$kAppVersion"}').check()).$1, UpdateStatus.upToDate);
    expect((await service('<html>').check()).$1, UpdateStatus.offline);
    expect((await service('[]').check()).$1, UpdateStatus.offline);
    expect((await service('{"version":"https://x"}').check()).$1, UpdateStatus.offline);
    expect((await service('{"version":"99.0.0","notes":{"ar":"${'x' * 20000}"}}').check()).$1, UpdateStatus.offline);
    expect((await service(_new, status: 404).check()).$1, UpdateStatus.offline);
    expect((await service(_new, offline: true).check()).$1, UpdateStatus.offline);
  });

  test('at launch: once a day, and offline tries again next launch', () async {
    expect(await service('', offline: true).checkQuietly(), isNull);
    expect(await service('{"version":"$kAppVersion"}').checkQuietly(), isNull);
    expect(calls, 2);
    expect(await service(_new).checkQuietly(), isNull);
    expect(calls, 2);
    now = now.add(const Duration(days: 1));
    expect((await service(_new).checkQuietly())?.version, '99.0.0');
    expect(await service(_new).checkQuietly(), isNull); // not on every launch
  });

  test('«later» is quiet for three days, but not for an even newer version', () async {
    final s = service(_new);
    await s.remindLater((await s.checkQuietly())!);
    expect(await s.checkQuietly(), isNull);
    now = now.add(const Duration(days: 1));
    expect((await service('{"version":"99.0.1"}').checkQuietly())?.version, '99.0.1');
    now = now.add(const Duration(days: 3));
    expect((await s.checkQuietly())?.version, '99.0.0');
  });

  test('texts exist in all 13 languages', () {
    for (final k in basicTranslations.keys.where((k) => k.startsWith('update_'))) {
      expect(basicTranslations[k]!.length, 13, reason: k);
    }
  });

  testWidgets('settings row opens the dialog, and «later» closes it', (tester) async {
    await tester.pumpWidget(MaterialApp(theme: buildAppTheme(), home: Scaffold(body: AppUpdateTile(service: service(_new)))));
    await tester.tap(find.text(basicText('update_check', 'ar')));
    await tester.pumpAndSettle();
    expect(find.text(basicText('update_available', 'ar')), findsOneWidget);
    expect(find.text('إصلاحات'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await tester.tap(find.text(basicText('update_later', 'ar')));
    await tester.pumpAndSettle();
    expect(find.text(basicText('update_available', 'ar')), findsNothing);
  });

  testWidgets('settings row says when the app is up to date', (tester) async {
    await tester.pumpWidget(MaterialApp(theme: buildAppTheme(), home: Scaffold(body: AppUpdateTile(service: service('{"version":"$kAppVersion"}')))));
    await tester.tap(find.text(basicText('update_check', 'ar')));
    await tester.pumpAndSettle();
    expect(find.text(basicText('update_none', 'ar')), findsOneWidget);
  });
}
