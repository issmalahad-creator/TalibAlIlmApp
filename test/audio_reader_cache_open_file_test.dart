// The fake paths need the two platform-interface packages path_provider brings.
// ignore_for_file: depend_on_referenced_packages

import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';
import 'package:talib_alilm_app/services/tts/audio_reader_cache.dart';

class _FakePaths extends Fake with MockPlatformInterfaceMixin implements PathProviderPlatform {
  _FakePaths(this.dir);
  final String dir;

  @override
  Future<String?> getApplicationSupportPath() async => dir;
}

/// Holds [file] open for reading only, as the Windows sound player does while
/// it has the next paragraph ready. Returns the process that holds it.
Future<Process> _holdOpen(File file) async {
  final process = await Process.start('powershell', [
    '-NoProfile',
    '-Command',
    "\$f = [IO.File]::Open('${file.path}', 'Open', 'Read', 'Read'); 'held'; [Console]::In.ReadLine() | Out-Null",
  ]);
  await process.stdout.transform(utf8.decoder).firstWhere((s) => s.contains('held'));
  return process;
}

void main() {
  // Only Windows refuses changes to a file another player has open.
  const windowsOnly = 'needs Windows file locks';

  late Directory dir;
  final cache = AudioReaderCache();

  setUp(() async {
    dir = await Directory.systemTemp.createTemp('reader_cache');
    PathProviderPlatform.instance = _FakePaths(dir.path);
  });
  tearDown(() => dir.delete(recursive: true));

  Future<File> write(String book, int paragraph) => cache.write(
        voiceId: 'v',
        sourceId: book,
        unitIndex: 1,
        paragraphIndex: paragraph,
        wavBytes: Uint8List.fromList([1, 2, 3]),
      );

  test('a paragraph the next player holds open is still read from the cache', () async {
    final file = await write('book', 1);
    final holder = await _holdOpen(file);
    try {
      final again = await cache.read(voiceId: 'v', sourceId: 'book', unitIndex: 1, paragraphIndex: 1);
      expect(again?.path, file.path);
    } finally {
      holder.kill();
      await holder.exitCode;
    }
  }, skip: Platform.isWindows ? false : windowsOnly);

  test('clearing and evicting skip a file that is playing', () async {
    final playing = await write('old', 0);
    final other = await write('old', 1);
    final holder = await _holdOpen(playing);
    try {
      await write('new1', 0);
      await write('new2', 0);
      await cache.evictExceptRecentBooks(voiceId: 'v');
      await cache.clearAll();
      expect(await playing.exists(), isTrue);
      expect(await other.exists(), isFalse);
    } finally {
      holder.kill();
      await holder.exitCode;
    }
  }, skip: Platform.isWindows ? false : windowsOnly);

  test('clearing removes every saved sound', () async {
    final a = await write('book', 0);
    await cache.clearAll();
    expect(await a.exists(), isFalse);
    expect(await cache.totalSizeBytes(), 0);
  });
}
