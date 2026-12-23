import 'dart:async';
import 'dart:io';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:talib_alilm_app/services/quran_audio_download_service.dart';
import 'package:talib_alilm_app/services/quran_audio_engine.dart';

class _FakePlayer extends Fake implements AudioPlayer {
  final played = <String>[];
  final _complete = StreamController<void>.broadcast();

  @override
  Stream<void> get onPlayerComplete => _complete.stream;

  @override
  Future<void> play(
    Source source, {
    double? volume,
    double? balance,
    AudioContext? ctx,
    Duration? position,
    PlayerMode? mode,
  }) async => played.add((source as DeviceFileSource).path);

  @override
  Future<void> stop() async {}
}

/// Nothing is on disk; each download finishes when the test says so.
class _SlowDownloads extends Fake implements QuranAudioDownloadService {
  final pending = <int, Completer<File?>>{};

  @override
  Future<File?> localFileIfExists(String reciterId, int surah, int ayah) async => null;

  @override
  Future<File?> ensureAyahDownloaded(String reciterId, int surah, int ayah) =>
      (pending[ayah] = Completer<File?>()).future;
}

void main() {
  test('an ayah stopped while downloading never plays over the next one', () async {
    final player = _FakePlayer();
    final downloads = _SlowDownloads();
    final engine = QuranAudioEngine(player: player, downloads: downloads);

    final first = engine.playAyah('r', 2, 1);
    await pumpEventQueue();
    engine.stop();
    unawaited(engine.playAyah('r', 2, 2));
    await pumpEventQueue();

    downloads.pending[2]!.complete(File('2.mp3'));
    await pumpEventQueue();
    downloads.pending[1]!.complete(File('1.mp3'));
    await pumpEventQueue();

    expect(player.played, ['2.mp3']);
    expect(await first, isTrue);
  });
}
