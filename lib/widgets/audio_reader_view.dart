/// ورقة سفلية واحدة للقارئ الصوتي — تقبل أي `ReadableTextSource` (تراث أو
/// مكتبتي)، لا شاشتان منفصلتان (docs/audio-reader/TODO.md 4.1).
///
/// عناصر ودجت أساسية مُثبَتة فقط (Row/Column/IconButton/Text/Slider/Wrap) —
/// لا ExpansionTile أو ودجت متحرِّك جديد، تحاشيًا لنفس فخ التجمّد الذي حدث
/// في بطاقة الختمة (`FilledButton.tonal` كشقيق TextField في Row). صفوف
/// التحكّم كلها `Wrap` لا `Row` — درس فيضان حقيقي حدث فعليًا على هاتف
/// إسماعيل الحقيقي (شاشة أضيق من المحاكي الذي اختُبِر عليه أولًا).
library;

import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';

import '../l10n/basic_translations.dart';
import '../services/language_preference_service.dart';

import '../services/tts/audio_reader_controller.dart';
import '../services/tts/text_sources/readable_text_source.dart';
import '../theme/app_theme.dart';
import '../services/packs/content_pack_engine.dart';
import 'feedback/talib_play_button.dart';
import 'packs/pack_ui.dart';
import '../services/tts/tts_engine.dart';
import '../services/tts/tts_voice_importer.dart';
import '../services/tts/tts_voice_registry.dart';

/// This screen's strings — `basicText` in the current app language.
String _t(String key) => basicText(key, LanguagePreferenceService.currentLanguage);


class AudioReaderView extends StatefulWidget {
  const AudioReaderView({super.key, required this.source, required this.voiceId});

  final ReadableTextSource source;
  final String voiceId;

  /// Opens the reader. With no [voiceId] it reads with the voice picked last
  /// in the reader's voice menu (the default voice until one is picked).
  static Future<void> open(BuildContext context, {required ReadableTextSource source, String? voiceId}) async {
    voiceId ??= (await TtsVoiceRegistry.preferredVoice()).voiceId;
    if (!context.mounted) return;
    // Lite (S7): the voice model is a one-time download — offer it (size,
    // network) instead of opening a reader whose first paragraph would fail.
    final packId = TtsVoiceRegistry.byId(voiceId).packId;
    if (packId != null && !await ContentPackEngine.instance.isUsable(packId)) {
      final pack = (await ContentPackEngine.instance.manifest())?.byId(packId);
      if (pack != null && context.mounted) await showPackDownloadSheet(context, pack);
      return;
    }
    if (!context.mounted) return;
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.surfaceCard,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) => AudioReaderView(source: source, voiceId: voiceId!),
    );
  }

  @override
  State<AudioReaderView> createState() => _AudioReaderViewState();
}

class _AudioReaderViewState extends State<AudioReaderView> {
  late AudioReaderController _controller;
  late String _voiceId;

  @override
  void initState() {
    super.initState();
    _voiceId = widget.voiceId;
    _startController();
  }

  void _startController() {
    _controller = AudioReaderController(source: widget.source, voiceId: _voiceId);
    _controller.addListener(_onControllerChanged);
    _controller.start();
  }

  /// Reads on with another voice: the reader starts again from the page it
  /// is on (the paragraphs already made with the old voice stay cached).
  Future<void> _switchVoice(String voiceId) async {
    await TtsVoiceRegistry.setPreferredVoice(voiceId);
    if (!mounted || voiceId == _voiceId) return;
    final old = _controller;
    old.removeListener(_onControllerChanged);
    old.dispose();
    setState(() {
      _voiceId = voiceId;
      _startController();
    });
  }

  void _onControllerChanged() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _controller.removeListener(_onControllerChanged);
    _controller.dispose();
    // A page fetch may still be in flight when the sheet closes; free the
    // source a little later so it never runs on a disposed PDF document.
    final source = widget.source;
    Future<void>.delayed(const Duration(seconds: 5), source.close);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    widget.source.title,
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: AppColors.textDark),
                    textAlign: TextAlign.right,
                  ),
                ),
                _buildVoiceButton(),
                _buildAutoAdvanceButton(),
                _buildSleepTimerButton(),
                _buildClearCacheButton(),
                IconButton(icon: const Icon(Icons.close), onPressed: () => Navigator.of(context).pop()),
              ],
            ),
            const SizedBox(height: 12),
            _buildBody(),
            _buildRemainingTimeLabel(),
            const SizedBox(height: 12),
            _buildSpeedRow(),
            const SizedBox(height: 8),
            _buildControlsRow(),
          ],
        ),
      ),
    );
  }

  Widget _buildBody() {
    if (_controller.lastError != null) {
      return Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(color: Colors.red.withValues(alpha: 0.08), borderRadius: BorderRadius.circular(12)),
        child: Text(
          // رسالة صديقة للمستخدم — لا نص استثناء تقني خام (docs/audio-reader/
          // AUDIO_100_ROADMAP.md §7.1). التفصيل التقني في debugPrint للمطوّر
          // فقط، لا في واجهة المستخدم.
          _t('ar_gen_failed'),
          textAlign: TextAlign.center,
          style: const TextStyle(color: AppColors.textDark),
        ),
      );
    }
    if (_controller.state == AudioReaderPlaybackState.loading && _controller.currentParagraphText.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 24),
        child: Column(children: [
          const CircularProgressIndicator(),
          const SizedBox(height: 12),
          Text(_t('loading_audio'), style: const TextStyle(color: AppColors.textMuted)),
        ]),
      );
    }
    if (_controller.state == AudioReaderPlaybackState.finished) {
      return Text(_t('ar_finished'), textAlign: TextAlign.center, style: const TextStyle(color: AppColors.textMuted));
    }
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(12)),
      child: Text(
        _controller.currentParagraphText,
        textAlign: TextAlign.right,
        style: const TextStyle(fontSize: 16, height: 1.6, color: AppColors.textDark),
      ),
    );
  }

  /// الوقت المتبقّي التقديري — لا يظهر حتى تُقاس أول فقرة فعليًا (لا تخمين
  /// مسبق بلا بيانات حقيقية).
  Widget _buildRemainingTimeLabel() {
    final remaining = _controller.estimatedTimeRemaining;
    if (remaining == null || _controller.state == AudioReaderPlaybackState.finished) {
      return const SizedBox.shrink();
    }
    final minutes = (remaining.inSeconds / 60).ceil();
    return Padding(
      padding: const EdgeInsets.only(top: 6),
      child: Text(
        minutes <= 1 ? _t('ar_less_minute') : _t('ar_minutes_left').replaceAll('{n}', '$minutes'),
        textAlign: TextAlign.center,
        style: const TextStyle(fontSize: 12, color: AppColors.textMuted),
      ),
    );
  }

  Widget _buildAutoAdvanceButton() {
    final on = _controller.autoAdvancePage;
    return IconButton(
      icon: Icon(on ? Icons.playlist_play : Icons.playlist_play_outlined, color: on ? AppColors.primary : null),
      tooltip: on ? _t('ar_autonext_on') : _t('ar_autonext_off'),
      onPressed: () => _controller.autoAdvancePage = !on,
    );
  }

  Widget _buildSleepTimerButton() {
    final active = _controller.sleepTimerDuration != null;
    return PopupMenuButton<Duration?>(
      icon: Icon(active ? Icons.bedtime : Icons.bedtime_outlined, color: active ? AppColors.primary : null),
      tooltip: _t('ar_sleep_timer'),
      onSelected: _controller.setSleepTimer,
      itemBuilder: (context) => [
        for (final m in const [5, 15, 30, 60])
          PopupMenuItem(value: Duration(minutes: m), child: Text(_t('ar_n_minutes').replaceAll('{n}', '$m'))),
        PopupMenuItem(value: null, child: Text(_t('ar_timer_off'))),
      ],
    );
  }

  /// Voice menu (2026-12-17): the voices built into the app, voices added
  /// from files on this device (a Piper voice — later Ismail's own), and
  /// "add a voice". Works the same on Windows and Android: every voice runs
  /// through the same offline engine (sherpa_onnx) on both.
  Widget _buildVoiceButton() {
    return IconButton(
      icon: const Icon(Icons.record_voice_over_outlined),
      tooltip: _t('ar_voice'),
      onPressed: _showVoiceSheet,
    );
  }

  Future<void> _showVoiceSheet() async {
    await TtsVoiceRegistry.loadImported();
    if (!mounted) return;
    final picked = await showModalBottomSheet<String>(
      context: context,
      backgroundColor: AppColors.surfaceCard,
      builder: (sheetContext) => SafeArea(
        child: StatefulBuilder(
          builder: (sheetContext, setSheet) => ListView(
            shrinkWrap: true,
            padding: const EdgeInsets.symmetric(vertical: 12),
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
                child: Text(
                  _t('ar_voice'),
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: AppColors.textDark),
                ),
              ),
              for (final voice in TtsVoiceRegistry.availableVoices)
                ListTile(
                  leading: Icon(
                    voice.voiceId == _voiceId ? Icons.radio_button_checked : Icons.radio_button_unchecked,
                    color: AppColors.primary,
                  ),
                  title: Text(voice.displayName),
                  subtitle: Text(
                    [
                      voice.qualityNote,
                      voice.isImported ? _t('ar_voice_yours') : voice.licence,
                    ].where((s) => s.isNotEmpty).join(' · '),
                  ),
                  trailing: voice.isImported
                      ? IconButton(
                          icon: const Icon(Icons.delete_outline),
                          tooltip: _t('ar_voice_remove'),
                          onPressed: () async {
                            final removed = await _removeVoice(voice);
                            if (removed) setSheet(() {});
                          },
                        )
                      : null,
                  onTap: () => Navigator.of(sheetContext).pop(voice.voiceId),
                ),
              const Divider(),
              ListTile(
                leading: const Icon(Icons.add),
                title: Text(_t('ar_voice_add')),
                subtitle: Text(_t('ar_voice_add_hint')),
                onTap: () => Navigator.of(sheetContext).pop(_addVoiceChoice),
              ),
            ],
          ),
        ),
      ),
    );
    if (!mounted || picked == null) return;
    if (picked == _addVoiceChoice) {
      await _addVoiceFromFiles();
      return;
    }
    await _openWithVoice(picked);
  }

  static const _addVoiceChoice = '__add_voice__';

  /// A voice that comes as a download pack (none today besides the built-in
  /// one) is offered for download first, as [AudioReaderView.open] does.
  Future<void> _openWithVoice(String voiceId) async {
    final packId = TtsVoiceRegistry.byId(voiceId).packId;
    if (packId != null && !await ContentPackEngine.instance.isUsable(packId)) {
      final pack = (await ContentPackEngine.instance.manifest())?.byId(packId);
      if (pack != null && mounted) await showPackDownloadSheet(context, pack);
      return;
    }
    await _switchVoice(voiceId);
  }

  Future<bool> _removeVoice(TtsVoiceOption voice) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(_t('ar_voice_remove')),
        content: Text(voice.displayName),
        actions: [
          TextButton(onPressed: () => Navigator.of(dialogContext).pop(false), child: Text(_t('cancel_action'))),
          TextButton(onPressed: () => Navigator.of(dialogContext).pop(true), child: Text(_t('ar_voice_remove'))),
        ],
      ),
    );
    if (confirmed != true) return false;
    await TtsVoiceRegistry.removeImported(voice.voiceId);
    if (voice.localDir != null) await TtsVoiceImporter.discard(voice.localDir!);
    if (voice.voiceId == _voiceId) await _switchVoice(TtsVoiceRegistry.defaultVoice.voiceId);
    return true;
  }

  /// Adds a Piper voice from two files the user picks (model `.onnx` and its
  /// `.onnx.json`), tries it on a short sentence, and reads on with it. A
  /// voice that fails the try is taken off again, so the list only ever
  /// shows voices that speak.
  Future<void> _addVoiceFromFiles() async {
    final result = await FilePicker.platform.pickFiles(type: FileType.any, allowMultiple: true);
    if (result == null || !mounted) return;
    final paths = [for (final f in result.files) if (f.path != null) f.path!];
    final json = paths.where((p) => p.toLowerCase().endsWith('.json')).firstOrNull;
    final model = paths.where((p) => p.toLowerCase().endsWith('.onnx')).firstOrNull;
    final messenger = ScaffoldMessenger.of(context);
    if (json == null || model == null) {
      messenger.showSnackBar(SnackBar(content: Text(_t('ar_voice_add_hint'))));
      return;
    }
    messenger.showSnackBar(SnackBar(content: Text(_t('ar_voice_testing')), duration: const Duration(seconds: 30)));
    TtsVoiceOption? voice;
    try {
      voice = await TtsVoiceImporter.prepare(model: File(model), config: File(json));
      // The engine finds a voice by id in the registry, so register it before
      // the try, and take it off again if the try fails.
      await TtsVoiceRegistry.addImported(voice);
      await TtsEngine.instance.synthesize('بسم الله الرحمن الرحيم.', voiceId: voice.voiceId);
    } catch (e) {
      debugPrint('[AudioReader] voice import failed: $e');
      if (voice != null) {
        await TtsVoiceRegistry.removeImported(voice.voiceId);
        if (voice.localDir != null) await TtsVoiceImporter.discard(voice.localDir!);
      }
      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(_t('ar_voice_failed'))));
      return;
    }
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(_t('ar_voice_added'))));
    await _switchVoice(voice.voiceId);
  }

  /// زر "حذف التراكم" (طلب إسماعيل 2026-09-18) — يعرض حجم الكاش الصوتي
  /// الكلي (كل الأصوات/الكتب المولَّدة سابقًا) قبل المسح، ويطلب تأكيدًا
  /// صريحًا (مسح فعلي غير قابل للتراجع، وإن كان قابلًا لإعادة التوليد لاحقًا).
  Widget _buildClearCacheButton() {
    return IconButton(
      icon: const Icon(Icons.cleaning_services_outlined),
      tooltip: _t('ar_clear_cache'),
      onPressed: _showClearCacheDialog,
    );
  }

  Future<void> _showClearCacheDialog() async {
    final sizeBytes = await _controller.cacheSizeBytes();
    if (!mounted) return;
    final sizeMb = sizeBytes / (1024 * 1024);
    final sizeLabel = sizeMb < 0.1 ? _t('ar_lt_01') : sizeMb.toStringAsFixed(1);

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(_t('ar_clear_cache')),
        content: Text(
          sizeBytes == 0
              ? _t('ar_cache_empty')
              : _t('ar_cache_body').replaceAll('{mb}', sizeLabel),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.of(dialogContext).pop(false), child: Text(_t('cancel_action'))),
          if (sizeBytes > 0)
            TextButton(onPressed: () => Navigator.of(dialogContext).pop(true), child: Text(_t('ar_clear'))),
        ],
      ),
    );

    if (confirmed == true) {
      await _controller.clearCache();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(_t('ar_cache_cleared'))));
    }
  }

  Widget _buildSpeedRow() {
    // Wrap لا Row — على شاشات أضيق (هواتف حقيقية بعرض أصغر من المحاكي الذي
    // اختُبِر عليه أولًا)، Row بلا حماية فيضان ينتج شريط "overflowed by N
    // pixels" الأصفر/الأسود المألوف في وضع التصحيح. Wrap ينقل الشريحة
    // الزائدة لسطر جديد بدل تجاوز الحدود، بلا حاجة لتمرير أفقي مخفي.
    return Wrap(
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: 4,
      runSpacing: 4,
      children: [
        Text(_t('ar_speed'), style: const TextStyle(color: AppColors.textMuted)),
        for (final s in const [0.75, 1.0, 1.25, 1.5])
          ChoiceChip(
            label: Text('${s}x'),
            selected: _controller.speed == s,
            onSelected: (_) => _controller.setSpeed(s),
          ),
      ],
    );
  }

  Widget _buildControlsRow() {
    final hasError = _controller.lastError != null;
    final isPlaying = _controller.state == AudioReaderPlaybackState.playing;
    final hasPrevious = _controller.paragraphIndex > 0;
    final hasNext = _controller.paragraphIndex < _controller.paragraphCount - 1;
    return Wrap(
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: 4,
      children: [
        IconButton(
          icon: const Icon(Icons.skip_previous),
          tooltip: _t('ar_prev_para'),
          onPressed: hasPrevious ? _controller.previousParagraph : null,
        ),
        IconButton(
          icon: const Icon(Icons.replay_10),
          onPressed: () => _controller.skip(const Duration(seconds: -10)),
        ),
        IconButton(icon: const Icon(Icons.refresh), onPressed: _controller.replayParagraph),
        // بعد فشل: زر "إعادة المحاولة" الفعلي (يُولِّد من جديد) لا
        // "استئناف" (لا يوجد مصدر صالح ليستأنفه — كان يُظهِر حالة تشغيل
        // مزيَّفة بلا صوت فعلي، خلل حقيقي وُجِد اليوم على جهاز حقيقي).
        if (hasError)
          IconButton(
            iconSize: 48,
            color: AppColors.primary,
            icon: const Icon(Icons.refresh_rounded),
            tooltip: _t('feedback_retry'),
            onPressed: _controller.retry,
          )
        else
          // ▶ → ◌ while the voice is synthesised → ⏸ (feedback §7).
          TalibPlayButton(
            key: const ValueKey('ar_play'),
            size: 48,
            state: switch (_controller.state) {
              AudioReaderPlaybackState.loading => TalibPlayState.loading,
              AudioReaderPlaybackState.playing => TalibPlayState.playing,
              _ => TalibPlayState.idle,
            },
            onPressed: isPlaying ? _controller.pause : _controller.resume,
          ),
        IconButton(
          icon: const Icon(Icons.forward_10),
          onPressed: () => _controller.skip(const Duration(seconds: 10)),
        ),
        IconButton(
          icon: const Icon(Icons.skip_next),
          tooltip: _t('ar_next_para'),
          onPressed: hasNext ? _controller.nextParagraph : null,
        ),
      ],
    );
  }
}
