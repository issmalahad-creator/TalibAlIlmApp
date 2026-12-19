import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:path/path.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:talib_alilm_app/db/database_helper.dart';
import 'package:talib_alilm_app/repositories/mosque_repository.dart';
import 'package:talib_alilm_app/services/mosque/mosque_api_client.dart';
import 'package:talib_alilm_app/services/mosque/supabase_mosque_api.dart';
import 'package:talib_alilm_app/widgets/copy_source_button.dart';

class _OfflineClient extends http.BaseClient {
  @override
  Future<http.StreamedResponse> send(http.BaseRequest request) =>
      Future.error(const SocketException('offline (test)'));
}

/// Fixes from the Windows click-through run of 2026-12-19.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  sqfliteFfiInit();
  databaseFactory = databaseFactoryFfi;

  setUpAll(() {
    DatabaseHelper.databaseName = 'talib_ui_check_fixes_test.db';
    final f = File(join('.dart_tool', 'sqflite_common_ffi', 'databases', DatabaseHelper.databaseName));
    if (f.existsSync()) f.deleteSync();
  });

  test('the adhan preview is an MP3 (Windows cannot play Ogg Vorbis)', () {
    final pubspec = File('pubspec.yaml').readAsStringSync();
    expect(pubspec, contains('- assets/audio/adhan_beautiful.mp3'));
    expect(File('assets/audio/adhan_beautiful.mp3').existsSync(), isTrue);
    final screen = File('lib/screens/notification_settings_screen.dart').readAsStringSync();
    expect(screen, contains("AssetSource('audio/adhan_beautiful.mp3')"));
    expect(screen, isNot(contains('adhan_beautiful.ogg')));
    // The Android notification channel keeps its own native copy.
    expect(File('android/app/src/main/res/raw/adhan_beautiful.ogg').existsSync(), isTrue);
  });

  test('Mosques: a server that cannot be reached is reported, and a retry runs again', () async {
    await DatabaseHelper.instance.database;
    final offline = MosqueRepository(
      api: SupabaseMosqueApi(client: _OfflineClient(), url: 'https://ui.test.supabase.co', anonKey: 'ui-test-key'),
    );
    expect(await offline.waitForSync(), isFalse);
    expect(await offline.waitForSync(retry: true), isFalse);
    // The directory still reads (saved copy / demo row), it never hangs.
    expect(await offline.allMosques(), isA<List>());
    expect(await MosqueRepository(api: const LocalOnlyMosqueApi()).waitForSync(), isTrue);
  });

  testWidgets('copy with source confirms on the button itself, then turns back', (tester) async {
    String? copied;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(SystemChannels.platform, (call) async {
      if (call.method == 'Clipboard.setData') copied = (call.arguments as Map)['text'] as String;
      return null;
    });
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: Center(
          child: CopySourceButton(tooltip: 'Copy with source', copiedLabel: 'Copied', text: () => 'نص [مصدر]'),
        ),
      ),
    ));
    expect(find.byIcon(Icons.copy_rounded), findsOneWidget);
    await tester.tap(find.byType(IconButton));
    await tester.pump(const Duration(milliseconds: 200));
    expect(copied, 'نص [مصدر]');
    expect(find.byIcon(Icons.check_circle_rounded), findsOneWidget);
    expect(find.byType(SnackBar), findsNothing);
    await tester.pump(const Duration(seconds: 2));
    await tester.pump(const Duration(milliseconds: 200));
    expect(find.byIcon(Icons.copy_rounded), findsOneWidget);
  });
}
