import 'dart:async';

import 'package:flutter/foundation.dart' show ValueNotifier;

import 'package:audioplayers/audioplayers.dart';

import '../data/quran_surahs.dart';
import '../models/tahfeez_session_config.dart';
import 'quran_audio/quran_audio_provider_registry.dart';
import 'quran_audio_download_service.dart';
import 'tahfeez_session_prefs.dart';

/// تحفيظ playback engine — Ismail's exact method spec (`playAyah`/
/// `playRange`/`repeatAyah`/`repeatRange`/`setPauseBetweenAyat`/
/// `setRepeatCount`/`playListenAndRepeatSession`/`resumeSession`). Built on
/// `audioplayers` (same package/pattern as `book_screen.dart`'s
/// `_VoicePlayButton`: one `AudioPlayer`, `onPlayerComplete` drives
/// sequencing). Prefers a locally downloaded file over streaming — see
/// `QuranAudioDownloadService.localFileIfExists` — but works even with
/// nothing downloaded, since `UrlSource` streams directly from whichever
/// provider `QuranAudioProviderRegistry` resolves to.
class QuranAudioEngine {
  /// Created on the first play, not when the reader opens: the muṣḥaf is the
  /// app's start screen, and most openings never play audio.
  AudioPlayer? _p;
  AudioPlayer get _player => _p ??= AudioPlayer();
  final QuranAudioDownloadService _downloadService;

  /// [player] and [downloads] are only for tests.
  QuranAudioEngine({AudioPlayer? player, QuranAudioDownloadService? downloads})
      : _p = player,
        _downloadService = downloads ?? QuranAudioDownloadService();

  final _sessionPrefs = TahfeezSessionPrefs();
  final _stateController = StreamController<TahfeezPlaybackState>.broadcast();

  Duration _pauseBetweenAyat = const Duration(seconds: 2);
  int _defaultRepeatCount = 1;
  bool _cancelled = false;

  Stream<TahfeezPlaybackState> get stateStream => _stateController.stream;

  void setPauseBetweenAyat(Duration d) => _pauseBetweenAyat = d;
  void setRepeatCount(int n) => _defaultRepeatCount = n;

  /// True while an ayah's audio is being fetched before it can play — the
  /// reader shows «جارٍ تحميل التلاوة…» instead of a silent wait.
  final ValueNotifier<bool> loading = ValueNotifier(false);

  /// Completed by [stop] so a caller awaiting [playAyah] returns at once
  /// (onPlayerComplete never fires for a stopped player).
  Completer<void>? _stopped;

  void stop() {
    _cancelled = true;
    _sessionId++;
    _p?.stop();
    loading.value = false;
    final s = _stopped;
    if (s != null && !s.isCompleted) s.complete();
  }

  /// Real mid-playback pause/resume (unlike the caller-side `_audioPaused`
  /// flag pattern used before this, which only blocked the *next* ayah from
  /// starting and never actually silenced audio already playing).
  Future<void> pause() async => _p?.pause();
  Future<void> resume() async => _p?.resume();

  /// Plays one ayah and waits until it finishes (or [stop]).
  ///
  /// Fetches the file first (cached for next time) and plays it from disk:
  /// streaming straight from the network stalled on some phones until the
  /// user paused and resumed, with nothing on screen while it buffered.
  /// Falls back to streaming only if the download fails. Returns false when
  /// nothing could be played (offline and not cached).
  Future<bool> playAyah(String reciterId, int surah, int ayah) async {
    _cancelled = false;
    final stopped = _stopped = Completer<void>();
    Source? source;
    final local = await _downloadService.localFileIfExists(reciterId, surah, ayah);
    if (local != null) {
      source = DeviceFileSource(local.path);
    } else {
      loading.value = true;
      final f = await _downloadService.ensureAyahDownloaded(reciterId, surah, ayah);
      loading.value = false;
      // `stopped`, not only `_cancelled`: a new ayah clears `_cancelled`, and
      // this late download would then play over it.
      if (_cancelled || stopped.isCompleted) return true;
      if (f != null) {
        source = DeviceFileSource(f.path);
      } else {
        final url = QuranAudioProviderRegistry.ayahAudioUrl(reciterId: reciterId, surah: surah, ayah: ayah);
        if (url == null) return false;
        source = UrlSource(url);
      }
    }
    if (_cancelled || stopped.isCompleted) return true;
    final done = _player.onPlayerComplete.first; // subscribe before play
    try {
      await _player.play(source);
    } catch (_) {
      return false;
    }
    await Future.any([done, stopped.future]);
    return true;
  }

  /// Fetches an ayah in the background (the next one while this one plays),
  /// so recitation flows without a gap. Never throws.
  void prefetch(String reciterId, int surah, int ayah) {
    _downloadService.ensureAyahDownloaded(reciterId, surah, ayah).ignore();
  }

  /// Plays every ayah from (surahFrom, ayahFrom) through (surahTo, ayahTo)
  /// once, in order.
  Future<void> playRange(String reciterId, int surahFrom, int ayahFrom, int surahTo, int ayahTo) async {
    for (final pair in _ayahsInRange(surahFrom, ayahFrom, surahTo, ayahTo)) {
      if (_cancelled) return;
      await playAyah(reciterId, pair.$1, pair.$2);
    }
  }

  /// Plays one ayah [times] times (falls back to the count set via
  /// `setRepeatCount` when omitted), with `_pauseBetweenAyat` between
  /// repeats — the pause length used here is `_pauseBetweenAyat` fixed;
  /// `playListenAndRepeatSession` uses the ayah's own duration instead
  /// (per `TahfeezSessionConfig.silenceMultiplier`).
  Future<void> repeatAyah(String reciterId, int surah, int ayah, {int? times}) async {
    final count = times ?? _defaultRepeatCount;
    for (var i = 0; i < count; i++) {
      if (_cancelled) return;
      await playAyah(reciterId, surah, ayah);
      if (i < count - 1) await Future.delayed(_pauseBetweenAyat);
    }
  }

  Future<void> repeatRange(String reciterId, int surahFrom, int ayahFrom, int surahTo, int ayahTo, {int? times}) async {
    final count = times ?? _defaultRepeatCount;
    for (var i = 0; i < count; i++) {
      if (_cancelled) return;
      await playRange(reciterId, surahFrom, ayahFrom, surahTo, ayahTo);
      if (i < count - 1) await Future.delayed(_pauseBetweenAyat);
    }
  }

  /// Bumped by every new session and by [stop], so a session loop that was
  /// left waiting can tell it is no longer the live one (FIX_PLAN QTL-P1).
  int _sessionId = 0;

  /// The full تحفيظ session: for each pass through the range, each ayah
  /// plays once, then (if `singleAyahRepeatCount > 0`) repeats that many
  /// more times, with a silence gap after every play sized to the ayah's
  /// own duration × `silenceMultiplier` — long enough for the student to
  /// recite it back before the next play. Saves position (and pass) after
  /// every ayah via `TahfeezSessionPrefs` so `resumeSession()` can pick up
  /// here again.
  ///
  /// [startPass]/[startAt] continue a stopped session from where it was.
  ///
  /// Returns [TahfeezSessionEnd.couldNotPlay] when an ayah can't be played
  /// (offline and not downloaded), instead of throwing and leaving the
  /// screen stuck (FIX_PLAN QTL-P4). Only one session runs at a time: a new
  /// one, or [stop], ends the old loop even while it waits on the player,
  /// because `stop()` never fires `onPlayerComplete` (FIX_PLAN QTL-P1).
  Future<TahfeezSessionEnd> playListenAndRepeatSession(
    TahfeezSessionConfig config, {
    int startPass = 1,
    (int, int)? startAt,
  }) async {
    final id = ++_sessionId;
    _cancelled = false;
    final stopped = _stopped = Completer<void>();
    bool live() => !_cancelled && id == _sessionId;

    for (final step in tahfeezSessionSteps(config, startPass: startPass, startAt: startAt)) {
      if (!live()) return TahfeezSessionEnd.stopped;
      final (pass, surah, ayah, rep) = step;
      if (rep == 1) await _sessionPrefs.save(config, surah, ayah, pass: pass);
      if (!live()) return TahfeezSessionEnd.stopped;

      _emit(surah, ayah, TahfeezPlaybackMode.playing, pass, rep);
      final Source source;
      try {
        source = await _playableSource(config.reciterId, surah, ayah);
      } catch (_) {
        if (!live()) return TahfeezSessionEnd.stopped;
        _emit(surah, ayah, TahfeezPlaybackMode.idle, pass, rep);
        return TahfeezSessionEnd.couldNotPlay;
      }
      if (!live()) return TahfeezSessionEnd.stopped;
      final done = _player.onPlayerComplete.first; // subscribe before play
      try {
        await _player.play(source);
      } catch (_) {
        if (!live()) return TahfeezSessionEnd.stopped;
        _emit(surah, ayah, TahfeezPlaybackMode.idle, pass, rep);
        return TahfeezSessionEnd.couldNotPlay;
      }
      await Future.any([done, stopped.future]);
      if (!live()) return TahfeezSessionEnd.stopped;

      _emit(surah, ayah, TahfeezPlaybackMode.silence, pass, rep);
      final duration = await _player.getDuration() ?? const Duration(seconds: 3);
      await Future.any([Future<void>.delayed(duration * config.silenceMultiplier), stopped.future]);
    }
    if (!live()) return TahfeezSessionEnd.stopped;
    _emit(config.surahTo, config.ayahTo, TahfeezPlaybackMode.finished, config.rangeRepeatCount, 1);
    await _sessionPrefs.clear();
    return TahfeezSessionEnd.finished;
  }

  /// A downloaded file if there is one, otherwise fetch it now; a URL only
  /// as the last resort. Throws when there is nothing to play.
  Future<Source> _playableSource(String reciterId, int surah, int ayah) async {
    final local = await _downloadService.localFileIfExists(reciterId, surah, ayah);
    if (local != null) return DeviceFileSource(local.path);
    loading.value = true;
    try {
      final f = await _downloadService.ensureAyahDownloaded(reciterId, surah, ayah);
      if (f != null) return DeviceFileSource(f.path);
    } finally {
      loading.value = false;
    }
    final url = QuranAudioProviderRegistry.ayahAudioUrl(reciterId: reciterId, surah: surah, ayah: ayah);
    if (url == null || url.isEmpty) throw StateError('no audio for $surah:$ayah');
    return UrlSource(url);
  }

  /// Resumes the last saved session (if any) from the saved ayah and pass,
  /// keeping the original range and the passes still to come (FIX_PLAN
  /// QTL-P2: «استئناف» used to restart from the first ayah). Returns null
  /// when there is nothing to resume.
  Future<TahfeezSessionEnd?> resumeSession() async {
    final saved = await _sessionPrefs.load();
    if (saved == null) return null;
    final (config, surah, ayah, pass) = saved;
    return playListenAndRepeatSession(config, startPass: pass, startAt: (surah, ayah));
  }

  Future<bool> hasResumableSession() async => (await _sessionPrefs.load()) != null;

  void _emit(int surah, int ayah, TahfeezPlaybackMode mode, int pass, int rep) {
    _stateController.add(TahfeezPlaybackState(surah: surah, ayah: ayah, mode: mode, rangePass: pass, ayahRepeat: rep));
  }

  /// Same (surah, ayah) range-walking logic as
  /// `QuranAudioDownloadService._ayahsInRange` (kept as a separate copy —
  /// one lives in the I/O/download layer, this one in the playback layer —
  /// but both read ayah counts from the same real source, `quranSurahs`
  /// in `lib/data/quran_surahs.dart`, rather than a second hand-typed
  /// table that could drift or contain a transcription error).
  List<(int, int)> _ayahsInRange(int surahFrom, int ayahFrom, int surahTo, int ayahTo) {
    final pairs = <(int, int)>[];
    for (var s = surahFrom; s <= surahTo; s++) {
      final surah = quranSurahs.firstWhere((x) => x.number == s);
      final startAyah = s == surahFrom ? ayahFrom : 1;
      final endAyah = s == surahTo ? ayahTo : surah.ayahCount;
      for (var a = startAyah; a <= endAyah; a++) {
        pairs.add((s, a));
      }
    }
    return pairs;
  }

  void dispose() {
    _stateController.close();
    _p?.dispose();
  }
}

/// How a تحفيظ session ended.
enum TahfeezSessionEnd { finished, stopped, couldNotPlay }

/// Every play of a تحفيظ session in order, as (pass, surah, ayah, repeat).
/// Pure, so the order — and where a resumed session continues — is tested
/// without audio. [startAt] skips the ayat before it in [startPass] only;
/// later passes cover the whole range again.
List<(int, int, int, int)> tahfeezSessionSteps(
  TahfeezSessionConfig config, {
  int startPass = 1,
  (int, int)? startAt,
}) {
  final ayahs = <(int, int)>[];
  for (var s = config.surahFrom; s <= config.surahTo; s++) {
    final surah = quranSurahs.firstWhere((x) => x.number == s);
    final first = s == config.surahFrom ? config.ayahFrom : 1;
    final last = s == config.surahTo ? config.ayahTo : surah.ayahCount;
    for (var a = first; a <= last; a++) {
      ayahs.add((s, a));
    }
  }
  final repeats = config.singleAyahRepeatCount > 0 ? config.singleAyahRepeatCount : 1;
  final steps = <(int, int, int, int)>[];
  for (var pass = startPass < 1 ? 1 : startPass; pass <= config.rangeRepeatCount; pass++) {
    var skipping = pass == startPass && startAt != null && ayahs.contains(startAt);
    for (final (surah, ayah) in ayahs) {
      if (skipping) {
        if ((surah, ayah) != startAt) continue;
        skipping = false;
      }
      for (var rep = 1; rep <= repeats; rep++) {
        steps.add((pass, surah, ayah, rep));
      }
    }
  }
  return steps;
}
