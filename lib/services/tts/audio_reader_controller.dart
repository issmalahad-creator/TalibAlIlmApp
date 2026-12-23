/// حالة/منطق تشغيل القارئ الصوتي — المرحلة 4 من docs/audio-reader/TODO.md.
/// لا تصميم واجهة هنا (ذاك في الودجت المستهلِك) — `ChangeNotifier` بحت
/// يُدير: الفقرة الحالية، التشغيل/الإيقاف، السرعة، التخطّي، الاستئناف من
/// آخر موضع، والاستباق الخلفي عبر `AudioReaderService.prefetch`.
///
/// **6 ميزات جديدة (2026-09-18)**: مؤقّت نوم، تقدير الوقت المتبقّي، تخطّي
/// فقرة كاملة — كلها هنا. تفصيل الاستخراج/الترميز (تقسيم الفقرات الطويلة،
/// تشذيب الصمت) في `text_sources`/`tts_engine.dart` — كل تحسين حيث ينتمي
/// معماريًا، لا كل شيء في ملف واحد.
library;

import 'dart:async';
import 'dart:io';
import 'dart:typed_data' show Endian;

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart' show ChangeNotifier, debugPrint;
import 'package:shared_preferences/shared_preferences.dart';

import 'audio_reader_service.dart';
import 'text_sources/readable_text_source.dart';

/// مفتاح تفضيل السرعة المحفوظ — عام عبر كل الكتب/الأصوات عمدًا (طلب ضمني:
/// المستخدم يضبط سرعة مريحة له مرة، لا يريد إعادة ضبطها لكل كتاب يفتحه).
const _kSpeedPrefKey = 'audio_reader_speed';

enum AudioReaderPlaybackState { idle, loading, playing, paused, finished }

class AudioReaderController extends ChangeNotifier {
  AudioReaderController({
    required this.source,
    required this.voiceId,
    AudioReaderService? service,
    AudioPlayer? player,
    AudioPlayer? standbyPlayer,
  }) : _service = service ?? AudioReaderService(),
       _players = [player ?? AudioPlayer(), standbyPlayer ?? AudioPlayer()] {
    for (var i = 0; i < _players.length; i++) {
      final index = i;
      _completeSubs.add(
        _players[i].onPlayerComplete.listen((_) {
          // Only the player that is reading counts: the other one is just
          // holding the next paragraph ready.
          if (index == _active) _onParagraphComplete();
        }),
      );
    }
  }

  final ReadableTextSource source;
  final String voiceId;
  final AudioReaderService _service;

  /// Two players, used in turn (2026-12-17, «القراءة سلسة»): while one reads
  /// a paragraph, the other already holds the next one loaded, so the next
  /// paragraph starts the moment this one ends. Before, each paragraph waited
  /// for a new `play()` to open its file and start, a short silence between
  /// every two paragraphs that made the reading sound halting.
  final List<AudioPlayer> _players;
  int _active = 0;
  AudioPlayer get _player => _players[_active];
  AudioPlayer get _standby => _players[1 - _active];
  final List<StreamSubscription<void>> _completeSubs = [];

  /// Which paragraph the standby player holds ready, as 'unit:paragraph',
  /// or null. Any jump drops it.
  String? _standbyHolds;
  int _preloadGeneration = 0;

  /// The next page's paragraphs, read while the last paragraph of this page
  /// plays, so turning the page needs no wait for the text.
  int? _nextUnitIndex;
  List<String>? _nextUnitParagraphs;

  bool _disposed = false;

  int _unitIndex = 1;
  List<String> _paragraphs = const [];
  int _paragraphIndex = 0;

  // **خلل جذري حقيقي وُجِد عبر تسجيل تشخيصي فعلي (2026-09-19)**: `prefetch()`
  // كانت تُستدعى من جديد عند كل `_playCurrentParagraph()` بـ
  // `fromParagraphIndex: _paragraphIndex` (الفقرة الحالية نفسها، لا التالية)
  // وتمسح نافذة lookahead كاملة (5 فقرات) في كل مرة — فقرات كثيرة كانت
  // تُطلَب من جديد 3-5 مرات متتالية رغم أنها وُلِّدت فعلًا، تُزاحم طابور
  // TTS المتسلسل (بعد إصلاح سباق العزلة اليوم) وتُؤخِّر التشغيل الحقيقي
  // ثوانٍ طويلة — هذا ما شعر به إسماعيل كـ"توقّف/تكرار" رغم أن
  // `_paragraphIndex` كان يتقدّم بشكل صحيح فعليًا (أثبته السجلّ). الحل:
  // تتبّع أعلى فهرس طُلِب استباقه فعلًا، فلا يُعاد طلب نفس الفقرة أبدًا.
  int _prefetchedUpTo = -1;
  double _speed = 1.0;
  AudioReaderPlaybackState _state = AudioReaderPlaybackState.idle;
  Object? _lastError;

  Timer? _sleepTimer;
  Duration? _sleepTimerDuration;

  // ميزة 7 — الانتقال التلقائي للصفحة التالية عند انتهاء الحالية، قابل
  // للتفعيل/الإيقاف (طلب إسماعيل 2026-09-18). مفعَّل افتراضيًا: يناسب روح
  // "القارئ الصوتي المتواصل" أكثر من التوقّف عند كل حد صفحة.
  bool _autoAdvancePage = true;
  int? _totalUnitsCache;

  // متوسط متحرّك بسيط لمدة الفقرة الفعلية — أساس تقدير الوقت المتبقّي
  // (ميزة 3). لا حاجة لدقة عالية، تقدير تقريبي كافٍ لغرضه.
  double? _avgParagraphSeconds;

  int get unitIndex => _unitIndex;
  int get paragraphIndex => _paragraphIndex;
  int get paragraphCount => _paragraphs.length;
  double get speed => _speed;
  AudioReaderPlaybackState get state => _state;
  Object? get lastError => _lastError;
  String get currentParagraphText => _paragraphIndex < _paragraphs.length ? _paragraphs[_paragraphIndex] : '';
  Duration? get sleepTimerDuration => _sleepTimerDuration;
  bool get autoAdvancePage => _autoAdvancePage;

  set autoAdvancePage(bool value) {
    _autoAdvancePage = value;
    notifyListeners();
  }

  /// حارس ضد "استُخدِم بعد dispose()" — `start()`/`_playCurrentParagraph()`
  /// غير متزامنتين، فقد يُغلَق المستخدم الورقة السفلية (يُشغِّل dispose())
  /// أثناء انتظار توليد أول فقرة (2026-09-18، خطأ حقيقي وُجِد على جهاز
  /// حقيقي: "A AudioReaderController was used after being disposed").
  /// `notifyListeners()` العادي يرمي استثناءً إن استُدعِي بعد dispose — هذا
  /// يتجاهله بصمت بدل ذلك (لا فائدة من تحديث واجهة لم تعد موجودة).
  void _safeNotify() {
    if (!_disposed) notifyListeners();
  }

  /// تقدير تقريبي للوقت المتبقّي حتى نهاية الوحدة الحالية — null حتى تُقاس
  /// أول فقرة فعليًا (لا تخمين قبل وجود بيانات حقيقية).
  Duration? get estimatedTimeRemaining {
    final avg = _avgParagraphSeconds;
    if (avg == null) return null;
    final remainingParagraphs = (_paragraphs.length - _paragraphIndex).clamp(0, _paragraphs.length);
    return Duration(milliseconds: (avg * remainingParagraphs * 1000 / _speed).round());
  }

  /// يبدأ من آخر موضع استماع مُسجَّل لهذا المصدر (أو الوحدة 1 إن لم يوجد)،
  /// يحمِّل فقرات تلك الوحدة، ويشغِّل الفقرة الحالية فورًا.
  Future<void> start() async {
    _state = AudioReaderPlaybackState.loading;
    notifyListeners();
    try {
      // تفضيل السرعة المحفوظ (طلب إسماعيل 2026-09-18) — لا يعيد ضبط 1.0×
      // في كل كتاب جديد إن كان قد اختار سرعة أخرى سابقًا.
      final prefs = await SharedPreferences.getInstance();
      final savedSpeed = prefs.getDouble(_kSpeedPrefKey);
      if (savedSpeed != null) _speed = savedSpeed.clamp(0.75, 1.5);
      if (_disposed) return;

      _unitIndex = await source.lastReadUnit ?? 1;
      await _loadUnit(_unitIndex, startParagraph: 0);
      await _playCurrentParagraph();
    } catch (e, st) {
      debugPrint('[AudioReader] فشل start(): $e\n$st');
      _lastError = e;
      _state = AudioReaderPlaybackState.idle;
      _safeNotify();
    }
  }

  Future<void> _loadUnit(int unitIndex, {required int startParagraph}) async {
    _unitIndex = unitIndex;
    final ready = _nextUnitIndex == unitIndex ? _nextUnitParagraphs : null;
    _nextUnitIndex = null;
    _nextUnitParagraphs = null;
    _paragraphs = ready ?? await source.paragraphsForUnit(unitIndex);
    _paragraphIndex = startParagraph.clamp(0, _paragraphs.isEmpty ? 0 : _paragraphs.length - 1);
    _prefetchedUpTo = _paragraphIndex - 1; // وحدة جديدة — لا شيء استُبق منها بعد.
  }

  Future<void> _playCurrentParagraph({bool isSilentRetry = false}) async {
    debugPrint('[AudioReader] _playCurrentParagraph: فقرة=$_paragraphIndex/${_paragraphs.length} وحدة=$_unitIndex isSilentRetry=$isSilentRetry');
    if (_disposed) return;
    if (_paragraphs.isEmpty) {
      _state = AudioReaderPlaybackState.finished;
      _safeNotify();
      return;
    }
    _state = AudioReaderPlaybackState.loading;
    _lastError = null;
    _safeNotify();

    try {
      final file = await _service.fileForParagraph(
        source: source,
        voiceId: voiceId,
        unitIndex: _unitIndex,
        paragraphIndex: _paragraphIndex,
        text: _paragraphs[_paragraphIndex],
      );
      unawaited(_updateAverageDuration(file));
      if (_standbyHolds == '$_unitIndex:$_paragraphIndex') {
        // Already loaded in the other player: start it now, no gap.
        _active = 1 - _active;
        _standbyHolds = null;
        await _player.resume();
      } else {
        _dropStandby();
        await _player.play(DeviceFileSource(file.path));
      }
      await _player.setPlaybackRate(_speed);
      _state = AudioReaderPlaybackState.playing;
      _safeNotify();
      unawaited(_preloadNext());
    } catch (e, st) {
      // كان هذا الخطأ يُبلَع صامتًا (لا طباعة إطلاقًا) رغم تعليق سابق يدّعي
      // أن التفصيل التقني "يذهب لـ debugPrint" — لم يكن يذهب لأي مكان فعليًا،
      // هذا هو سبب عدم ظهور أي أثر عبر 5 محاولات التقاط logcat سابقة
      // (2026-09-18).
      debugPrint('[AudioReader] فشل _playCurrentParagraph() فقرة=$_paragraphIndex وحدة=$_unitIndex: $e\n$st');

      // محاولة صامتة واحدة قبل إظهار خطأ للمستخدم (ميزة طلبها إسماعيل
      // 2026-09-18) — كثير من فشل التوليد عابر (هزّة عزلة خلفية لحظية، إلخ)
      // ويعمل من المحاولة الثانية مباشرة؛ لا داعي لإزعاج المستخدم برسالة
      // خطأ لخلل تعافى منه النظام نفسه خلال ثانية. محاولة واحدة إضافية فقط
      // (isSilentRetry يمنع حلقة لا نهائية)، وليس إن كانت العزلة قد أُغلِقت.
      if (!isSilentRetry && !_disposed) {
        debugPrint('[AudioReader] محاولة صامتة تلقائية واحدة قبل إظهار الخطأ...');
        await _playCurrentParagraph(isSilentRetry: true);
        return;
      }

      _lastError = e;
      _state = AudioReaderPlaybackState.idle;
      _safeNotify();
      return;
    }

    // استباق خلفي — لا ننتظره، لا يحجب التشغيل الحالي. يُطلَب فقط الجزء
    // الجديد من نافذة الاستباق (بعد _prefetchedUpTo) — لا إعادة مسح النافذة
    // كاملة في كل استدعاء (راجع تعليق _prefetchedUpTo أعلاه لسبب هذا).
    const lookahead = 4;
    final windowEnd = (_paragraphIndex + lookahead).clamp(0, _paragraphs.length - 1);
    if (windowEnd > _prefetchedUpTo) {
      final windowStart = (_prefetchedUpTo + 1).clamp(0, _paragraphs.length - 1);
      _prefetchedUpTo = windowEnd;
      unawaited(
        _service.prefetch(
          source: source,
          voiceId: voiceId,
          unitIndex: _unitIndex,
          paragraphs: _paragraphs,
          fromParagraphIndex: windowStart,
          lookahead: windowEnd - windowStart,
        ),
      );
    }
  }

  /// يقرأ ترويسة WAV (44 بايت أولى، لا الملف كاملًا) لحساب مدة الفقرة
  /// الفعلية من حجم بيانات PCM ومعدّل العيّنة — أساس تقدير الوقت المتبقّي.
  void _dropStandby() {
    _preloadGeneration++;
    if (_standbyHolds != null) {
      _standbyHolds = null;
      unawaited(_standby.stop().catchError((_) {}));
    }
  }

  /// Loads the paragraph after the current one into the standby player (and
  /// at the end of a page, the first paragraph of the next page).
  Future<void> _preloadNext() async {
    final generation = ++_preloadGeneration;
    try {
      int unit;
      int index;
      String text;
      if (_paragraphIndex + 1 < _paragraphs.length) {
        unit = _unitIndex;
        index = _paragraphIndex + 1;
        text = _paragraphs[index];
      } else {
        if (!_autoAdvancePage) return;
        _totalUnitsCache ??= await source.totalUnits;
        final next = _unitIndex + 1;
        if (_totalUnitsCache! <= 0 || next > _totalUnitsCache!) return;
        if (_nextUnitIndex != next) {
          final paragraphs = await source.paragraphsForUnit(next);
          if (_disposed || generation != _preloadGeneration) return;
          _nextUnitIndex = next;
          _nextUnitParagraphs = paragraphs;
          unawaited(
            _service
                .prefetch(
                  source: source,
                  voiceId: voiceId,
                  unitIndex: next,
                  paragraphs: paragraphs,
                  fromParagraphIndex: 0,
                  lookahead: 2,
                )
                .catchError((Object e) => debugPrint('[AudioReader] تعذّر استباق الصفحة التالية: $e')),
          );
        }
        final paragraphs = _nextUnitParagraphs!;
        if (paragraphs.isEmpty) return;
        unit = next;
        index = 0;
        text = paragraphs.first;
      }
      final file = await _service.fileForParagraph(
        source: source,
        voiceId: voiceId,
        unitIndex: unit,
        paragraphIndex: index,
        text: text,
      );
      if (_disposed || generation != _preloadGeneration) return;
      await _standby.setSource(DeviceFileSource(file.path));
      if (_disposed || generation != _preloadGeneration) return;
      _standbyHolds = '$unit:$index';
    } catch (e) {
      // Not fatal: the paragraph is then loaded the usual way when its turn comes.
      debugPrint('[AudioReader] تعذّر تجهيز الفقرة التالية مسبقًا: $e');
    }
  }

  Future<void> _updateAverageDuration(File wavFile) async {
    try {
      final raf = await wavFile.open();
      final header = await raf.read(44);
      await raf.close();
      if (header.length < 44) return;
      final byteData = header.buffer.asByteData();
      final sampleRate = byteData.getUint32(24, Endian.little);
      final dataBytes = byteData.getUint32(40, Endian.little);
      if (sampleRate == 0) return;
      final seconds = dataBytes / 2 / sampleRate; // 16-bit mono
      _avgParagraphSeconds = _avgParagraphSeconds == null ? seconds : (_avgParagraphSeconds! * 0.7 + seconds * 0.3);
    } catch (_) {
      // تقدير تقريبي غير أساسي — فشل القراءة لا يُوقِف التشغيل.
    }
  }

  Future<void> _onParagraphComplete() async {
    await source.saveLastListenedUnit(_unitIndex);
    if (_paragraphIndex + 1 < _paragraphs.length) {
      _paragraphIndex++;
      await _playCurrentParagraph();
      return;
    }

    if (_autoAdvancePage) {
      _totalUnitsCache ??= await source.totalUnits;
      final total = _totalUnitsCache!;
      if (total > 0 && _unitIndex < total) {
        await _loadUnit(_unitIndex + 1, startParagraph: 0);
        await _playCurrentParagraph();
        return;
      }
    }

    _state = AudioReaderPlaybackState.finished;
    _safeNotify();
  }

  Future<void> pause() async {
    await _player.pause();
    _state = AudioReaderPlaybackState.paused;
    _safeNotify();
  }

  /// **لا يُستدعى بعد فشل** — `_player.resume()` يستأنف مشغِّلًا قد لا يحمل
  /// أي مصدر صالح إطلاقًا إن كان آخر توليد قد فشل قبل الوصول لـ`_player.play()`
  /// أصلًا، فيُنتِج حالة "يُشغِّل" ظاهريًا بلا صوت فعلي ورسالة الخطأ لا تزال
  /// معروضة — خلل حقيقي وُجِد فعليًا (2026-09-18). استخدم [retry] بدلًا منه
  /// حين `lastError != null`.
  Future<void> resume() async {
    await _player.resume();
    _state = AudioReaderPlaybackState.playing;
    _safeNotify();
  }

  /// إعادة محاولة توليد/تشغيل الفقرة الحالية نفسها بعد فشل — المسار
  /// الصحيح للتعافي، لا [resume].
  Future<void> retry() {
    _dropStandby();
    return _playCurrentParagraph();
  }

  Future<void> replayParagraph() async {
    await _player.seek(Duration.zero);
    await _player.resume();
    _state = AudioReaderPlaybackState.playing;
    _safeNotify();
  }

  Future<void> skip(Duration delta) async {
    final position = await _player.getCurrentPosition() ?? Duration.zero;
    final target = position + delta;
    await _player.seek(target < Duration.zero ? Duration.zero : target);
  }

  /// 0.75×–1.5× عبر معدّل تشغيل المشغّل نفسه — لا إعادة توليد الصوت
  /// (docs/audio-reader/TODO.md 4.2).
  Future<void> setSpeed(double speed) async {
    _speed = speed.clamp(0.75, 1.5);
    unawaited(SharedPreferences.getInstance().then((p) => p.setDouble(_kSpeedPrefKey, _speed)));
    await _player.setPlaybackRate(_speed);
    _safeNotify();
  }

  /// القراءة من موضع لمسه المستخدم يدويًا (4.4) — يقفز لفقرة محدَّدة مباشرة.
  Future<void> jumpToParagraph(int index) async {
    if (index < 0 || index >= _paragraphs.length) return;
    _dropStandby();
    await _player.stop();
    _paragraphIndex = index;
    await _playCurrentParagraph();
  }

  /// ميزة 5 — تخطّي فقرة كاملة (لا 10 ثوانٍ فقط)، للأمام أو الخلف.
  Future<void> previousParagraph() => jumpToParagraph(_paragraphIndex - 1);
  Future<void> nextParagraph() => jumpToParagraph(_paragraphIndex + 1);

  /// حجم الكاش الصوتي الكلي بالبايت — لزر "مسح ذاكرة الصوت المؤقتة" (طلب
  /// إسماعيل 2026-09-18).
  Future<int> cacheSizeBytes() => _service.cacheSizeBytes();

  /// مسح كامل الكاش الصوتي يدويًا — إجراء المستخدم الصريح فقط.
  Future<void> clearCache() => _service.clearCache();

  /// ميزة 2 — مؤقّت نوم. `null` يُلغي المؤقّت الحالي. عند الانتهاء: إيقاف
  /// مؤقّت للتشغيل (لا إغلاق الورقة السفلية) — المستخدم يقرّر الخطوة التالية.
  void setSleepTimer(Duration? duration) {
    _sleepTimer?.cancel();
    _sleepTimerDuration = duration;
    if (duration != null) {
      _sleepTimer = Timer(duration, () {
        if (_disposed) return;
        _sleepTimerDuration = null;
        pause();
      });
    }
    _safeNotify();
  }

  @override
  void dispose() {
    _disposed = true;
    _preloadGeneration++;
    for (final sub in _completeSubs) {
      sub.cancel();
    }
    _sleepTimer?.cancel();
    for (final player in _players) {
      player.dispose();
    }
    super.dispose();
  }
}
