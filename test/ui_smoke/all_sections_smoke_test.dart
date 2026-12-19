import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:talib_alilm_app/db/database_helper.dart';
import 'package:talib_alilm_app/services/app_feature_registry.dart';
import 'package:talib_alilm_app/theme/app_theme.dart';

/// Click-through smoke test, the cloud half of `tool/ui_checker`.
///
/// Opens every section of the side menu (`appFeatures`) on its own, in
/// Arabic right-to-left, on a 540×960 phone-sized surface, and records any
/// exception or layout overflow that the first seconds of the screen throw.
/// It runs with `flutter test` (no Windows build, no device), so it catches
/// crashes and overflowing rows, not lag: the test clock is simulated.
///
/// Findings are written to `build/ui_smoke/report.json`. Known
/// test-environment limits (no network, no audio, no notifications plugin)
/// are kept apart under `env`. The run is report-only unless built with
/// `--dart-define=UI_SMOKE_STRICT=true`, which fails any section that throws.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  sqfliteFfiInit();
  databaseFactory = databaseFactoryFfi;

  final results = <Map<String, Object?>>[];

  setUpAll(() async {
    DatabaseHelper.databaseName = 'talib_ui_smoke_test.db';
    final f = File(p.join('.dart_tool', 'sqflite_common_ffi', 'databases', DatabaseHelper.databaseName));
    if (f.existsSync()) f.deleteSync();
  });

  setUp(() {
    SharedPreferences.setMockInitialValues({
      'side_tab_hint_count': 3,
      'has_seen_onboarding': true,
      'app_ui_language': 'ar',
    });
  });

  tearDownAll(() {
    final out = File(p.join('build', 'ui_smoke', 'report.json'));
    out.parent.createSync(recursive: true);
    out.writeAsStringSync(const JsonEncoder.withIndent('  ').convert({
      'kind': 'flutter_test smoke (simulated clock: no timing)',
      'sections': results,
    }));
  });

  // Messages that come from the test sandbox, not from the app.
  final envPatterns = RegExp(
    r'HttpClient|SocketException|MissingPluginException|status code 400|'
    r'No implementation found for method|PlatformException\(channel-error|'
    r'Unable to load asset|AudioPlayers|flutter_local_notifications|'
    r'Failed host lookup|LateInitializationError: Field .*plugin',
    caseSensitive: false,
  );

  for (final f in appFeatures) {
    testWidgets('section opens cleanly: ${f.id}', (tester) async {
      tester.view.physicalSize = const Size(540, 960);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);
      // The test host has no audio plugin; answer its channels with "ok" so
      // screens that make an AudioPlayer open as they do on a device.
      final messenger = tester.binding.defaultBinaryMessenger;
      messenger.allMessagesHandler = (channel, handler, message) {
        if (channel.startsWith('xyz.luan/audioplayers')) {
          return Future.value(const StandardMethodCodec().encodeSuccessEnvelope(null));
        }
        return handler?.call(message);
      };
      addTearDown(() => messenger.allMessagesHandler = null);

      final errors = <String>[];
      final overflows = <String>[];
      // The test binding keeps the first error of each frame; take it after
      // every pump so one screen's errors are all seen and none fails the run.
      // Keep each error's own first line; the binding only keeps a
      // "Multiple exceptions" summary when a frame throws more than once.
      final seen = <String>[];
      final passOn = FlutterError.onError;
      FlutterError.onError = (details) {
        seen.add(details.exceptionAsString().split('\n').first);
        passOn?.call(details);
      };
      void drain() {
        final ex = tester.takeException();
        final lines = [...seen];
        seen.clear();
        if (ex == null && lines.isEmpty) return;
        if (lines.isEmpty) lines.add(ex.toString().split('\n').first);
        for (final text in lines) {
          (text.contains('overflowed by') ? overflows : errors).add(text);
        }
      }

      try {
        await tester.pumpWidget(MaterialApp(
          theme: buildAppTheme(),
          locale: const Locale('ar'),
          home: Directionality(textDirection: TextDirection.rtl, child: Builder(builder: f.builder)),
        ));
        drain();
        // Real time for the database and assets, simulated time for animations.
        for (var i = 0; i < 6; i++) {
          await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 120)));
          drain();
          await tester.pump(const Duration(milliseconds: 500));
          drain();
        }
        // Leave the screen so its timers and streams are disposed.
        await tester.pumpWidget(const SizedBox.shrink());
        drain();
        // Let queries the screen started finish in real time, then run the
        // clock past sqflite's 10 s lock-warning timer so none is left pending
        // (CI machines are slower than a desktop).
        for (var i = 0; i < 5; i++) {
          await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 200)));
          await tester.pump(const Duration(seconds: 3));
          drain();
        }
      } catch (e) {
        errors.add(e.toString().split('\n').first);
      } finally {
        FlutterError.onError = passOn;
      }

      final all = errors;
      final app = all.where((e) => !envPatterns.hasMatch(e)).toList();
      final env = all.where((e) => envPatterns.hasMatch(e)).toList();
      results.add({
        'id': f.id,
        'group': f.group.name,
        'status': app.isNotEmpty ? 'error' : (overflows.isNotEmpty ? 'overflow' : 'ok'),
        'errors': app.toSet().toList(),
        'overflows': overflows.toSet().toList(),
        'env': env.toSet().toList(),
      });
      // Report-only by default so CI stays green while the findings are
      // worked through; `--dart-define=UI_SMOKE_STRICT=true` makes it a gate.
      if (const bool.fromEnvironment('UI_SMOKE_STRICT')) {
        expect(app, isEmpty, reason: 'section ${f.id} threw on open');
      } else if (app.isNotEmpty) {
        // ignore: avoid_print
        print('UI_SMOKE ${f.id}: ${app.first}');
      }
    });
  }
}
