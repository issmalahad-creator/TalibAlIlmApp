import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:talib_alilm_app/l10n/basic_translations.dart';
import 'package:talib_alilm_app/screens/recitation_downloads_screen.dart';
import 'package:talib_alilm_app/services/quran_audio/quran_audio_provider_registry.dart';
import 'package:talib_alilm_app/services/quran_audio_download_service.dart';

/// «تحميل التلاوات» (R5c): what is on the device is read from the files
/// themselves; a range download skips what is there and reports failures.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory tmp;
  final reciter = QuranAudioProviderRegistry.reciters().first.id;

  setUp(() async {
    tmp = await Directory.systemTemp.createTemp('rdl_test');
    QuranAudioDownloadService.rootOverride = () async => tmp;
    SharedPreferences.setMockInitialValues({});
  });

  tearDown(() async {
    QuranAudioDownloadService.rootOverride = null;
    if (await tmp.exists()) await tmp.delete(recursive: true);
  });

  Future<void> fake(int surah, int ayah, {int bytes = 1000}) async {
    final d = Directory('${tmp.path}/quran_audio/$reciter');
    await d.create(recursive: true);
    final f = File('${d.path}/${surah.toString().padLeft(3, '0')}${ayah.toString().padLeft(3, '0')}.mp3');
    await f.writeAsBytes(List.filled(bytes, 0));
  }

  test('downloadedBySurah counts files and bytes per surah; deleteSurah clears one', () async {
    for (var a = 1; a <= 7; a++) {
      await fake(1, a);
    }
    await fake(112, 1, bytes: 500);
    final svc = QuranAudioDownloadService();
    final have = await svc.downloadedBySurah(reciter);
    expect(have[1], (7, 7000));
    expect(have[112], (1, 500));
    await svc.deleteSurah(reciter, 1);
    expect((await svc.downloadedBySurah(reciter)).containsKey(1), isFalse);
  });

  test('downloadRange: files already there are not fetched; stop means stop', () async {
    for (var a = 1; a <= 7; a++) {
      await fake(1, a);
    }
    final svc = QuranAudioDownloadService();
    var last = 0;
    final failed = await svc.downloadRange(
        reciterId: reciter, surahFrom: 1, ayahFrom: 1, surahTo: 1, ayahTo: 7, onProgress: (d, _) => last = d);
    expect(failed, 0);
    expect(last, 7);
    var calls = 0;
    await svc.downloadRange(
        reciterId: reciter, surahFrom: 2, ayahFrom: 1, surahTo: 2, ayahTo: 286,
        cancelled: () => true, onProgress: (_, _) => calls++);
    expect(calls, 0);
  });

  testWidgets('the screen lists what is downloaded for the reciter', (t) async {
    await t.runAsync(() async {
      for (var a = 1; a <= 7; a++) {
        await fake(1, a);
      }
    });
    await t.pumpWidget(const MaterialApp(home: RecitationDownloadsScreen()));
    for (var i = 0; i < 30 && find.text('1. الفاتحة').evaluate().length < 3; i++) {
      await t.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 50)));
      await t.pump();
    }
    expect(find.text(basicText('rdl_title', 'ar')), findsOneWidget);
    expect(find.text(basicText('rdl_none', 'ar')), findsNothing);
    // the downloaded row: «7 من 7 آية»
    expect(find.textContaining('7 من 7'), findsOneWidget);
    expect(find.byIcon(Icons.offline_pin_rounded), findsOneWidget);
    // range 1→1 is all there: nothing to download
    final btn = t.widget<ButtonStyleButton>(find.byKey(const ValueKey('rdl_download')));
    expect(btn.onPressed, isNull);
    expect(t.takeException(), isNull);
  });
}
