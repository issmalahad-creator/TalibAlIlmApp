import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../data/quran_surahs.dart';
import '../l10n/basic_translations.dart';
import '../services/language_preference_service.dart';
import '../services/quran_audio/quran_audio_provider_registry.dart';
import '../services/quran_audio_download_service.dart';
import '../theme/app_theme.dart';

/// «تحميل التلاوات» (READER_WORK_MAP R5c, reference §4): download the
/// recitation of a range of surahs, for one reciter, to listen offline.
/// The same per-ayah files the reader already caches while it plays
/// (`QuranAudioDownloadService`) — this only fetches them ahead of time.
/// Runs while the screen is open; stopping keeps what was downloaded.
class RecitationDownloadsScreen extends StatefulWidget {
  const RecitationDownloadsScreen({super.key, this.service});

  /// For tests.
  final QuranAudioDownloadService? service;

  /// The reader's saved reciter — the same key, so both agree.
  static const reciterPrefKey = 'quran_reading_reciter';

  @override
  State<RecitationDownloadsScreen> createState() => _RecitationDownloadsScreenState();
}

class _RecitationDownloadsScreenState extends State<RecitationDownloadsScreen> {
  late final QuranAudioDownloadService _svc = widget.service ?? QuranAudioDownloadService();
  String _reciterId = QuranAudioProviderRegistry.reciters().first.id;
  int _from = 1;
  int _to = 1;
  Map<int, (int, int)> _have = const {};
  bool _loading = true;

  bool _running = false;
  bool _cancel = false;
  int _done = 0;
  int _total = 0;
  String? _result;

  String get _lang => LanguagePreferenceService.currentLanguage;
  String _t(String k) => basicText(k, _lang);

  @override
  void initState() {
    super.initState();
    SharedPreferences.getInstance().then((p) {
      final saved = p.getString(RecitationDownloadsScreen.reciterPrefKey);
      if (saved != null && QuranAudioProviderRegistry.reciters().any((r) => r.id == saved)) {
        _reciterId = saved;
      }
      _refresh();
    });
  }

  @override
  void dispose() {
    _cancel = true;
    super.dispose();
  }

  Future<void> _refresh() async {
    Map<int, (int, int)> have;
    try {
      have = await _svc.downloadedBySurah(_reciterId);
    } catch (_) {
      have = const {};
    }
    if (mounted) {
      setState(() {
        _have = have;
        _loading = false;
      });
    }
  }

  int get _rangeAyat {
    var n = 0;
    for (final s in quranSurahs) {
      if (s.number >= _from && s.number <= _to) n += s.ayahCount;
    }
    return n;
  }

  int get _rangeHave {
    var n = 0;
    for (var s = _from; s <= _to; s++) {
      n += _have[s]?.$1 ?? 0;
    }
    return n;
  }

  Future<void> _download() async {
    setState(() {
      _running = true;
      _cancel = false;
      _done = 0;
      _total = _rangeAyat;
      _result = null;
    });
    final last = quranSurahs.firstWhere((s) => s.number == _to).ayahCount;
    final failed = await _svc.downloadRange(
      reciterId: _reciterId,
      surahFrom: _from,
      ayahFrom: 1,
      surahTo: _to,
      ayahTo: last,
      cancelled: () => _cancel,
      onProgress: (d, n) {
        if (mounted) setState(() => _done = d);
      },
    );
    if (!mounted) return;
    final stopped = _cancel;
    setState(() {
      _running = false;
      _result = stopped
          ? _t('rdl_stopped')
          : failed == 0
              ? _t('rdl_done')
              : _t('rdl_failed').replaceAll('{n}', '$failed');
    });
    _refresh();
  }

  Future<void> _deleteSurah(int surah) async {
    await _svc.deleteSurah(_reciterId, surah);
    _refresh();
  }

  static String _size(int bytes) {
    final mb = bytes / (1024 * 1024);
    // Left-to-right marks on both sides: the number then joins «MB» in one
    // LTR run, so «12.2 MB» never reads «MB 12.2» in Arabic text. (An
    // LRI/PDI isolate did not do it on the device.)
    final v = mb >= 1 ? '${mb.toStringAsFixed(1)} MB' : '${(bytes / 1024).ceil()} KB';
    final lrm = String.fromCharCode(0x200E);
    return '$lrm$v$lrm';
  }

  String _surahLabel(QuranSurah s) => '${s.number}. ${s.name}';

  @override
  Widget build(BuildContext context) {
    final reciters = QuranAudioProviderRegistry.reciters();
    final totalBytes = _have.values.fold<int>(0, (a, b) => a + b.$2);
    final surahsHad = quranSurahs.where((s) => (_have[s.number]?.$1 ?? 0) > 0).toList();
    return Scaffold(
      appBar: AppBar(title: Text(_t('rdl_title'))),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(_t('rdl_intro'), style: const TextStyle(fontSize: 13.5, height: 1.7, color: AppColors.textMuted)),
          const SizedBox(height: 14),
          _label(_t('rdl_reciter')),
          DropdownButton<String>(
            key: const ValueKey('rdl_reciter'),
            isExpanded: true,
            value: _reciterId,
            items: [
              for (final r in reciters)
                DropdownMenuItem(value: r.id, child: Text(r.nameAr, overflow: TextOverflow.ellipsis)),
            ],
            onChanged: _running
                ? null
                : (v) {
                    if (v == null) return;
                    setState(() {
                      _reciterId = v;
                      _loading = true;
                      _result = null;
                    });
                    _refresh();
                  },
          ),
          const SizedBox(height: 8),
          Row(children: [
            Expanded(child: _surahPicker(_t('rdl_from'), _from, (v) => setState(() {
                  _from = v;
                  if (_to < v) _to = v;
                  _result = null;
                }))),
            const SizedBox(width: 12),
            Expanded(child: _surahPicker(_t('rdl_to'), _to, (v) => setState(() {
                  _to = v;
                  if (_from > v) _from = v;
                  _result = null;
                }))),
          ]),
          const SizedBox(height: 10),
          if (!_loading)
            Text(
              _t('rdl_summary').replaceAll('{n}', '$_rangeAyat').replaceAll('{d}', '$_rangeHave'),
              style: const TextStyle(fontSize: 13, color: AppColors.textDark),
            ),
          const SizedBox(height: 12),
          if (_running) ...[
            LinearProgressIndicator(value: _total == 0 ? null : _done / _total),
            const SizedBox(height: 6),
            Text(_t('rdl_progress').replaceAll('{d}', '$_done').replaceAll('{n}', '$_total'),
                style: const TextStyle(fontSize: 12.5, color: AppColors.textMuted)),
            Text(_t('rdl_stays_open'), style: const TextStyle(fontSize: 12, color: AppColors.textMuted)),
            const SizedBox(height: 8),
            OutlinedButton.icon(
              onPressed: _cancel ? null : () => setState(() => _cancel = true),
              icon: const Icon(Icons.stop_rounded),
              label: Text(_t('rdl_stop')),
            ),
          ] else
            FilledButton.icon(
              key: const ValueKey('rdl_download'),
              onPressed: _loading || _rangeHave >= _rangeAyat ? null : _download,
              icon: const Icon(Icons.cloud_download_outlined),
              label: Text(_t('rdl_download')),
            ),
          if (_result != null) ...[
            const SizedBox(height: 8),
            Text(_result!, style: const TextStyle(fontSize: 13, color: AppColors.primary, fontWeight: FontWeight.w700)),
          ],
          const Divider(height: 32),
          Row(children: [
            Expanded(child: _label(_t('rdl_downloaded_title'))),
            if (totalBytes > 0)
              Text(_t('rdl_total').replaceAll('{size}', _size(totalBytes)),
                  style: const TextStyle(fontSize: 12.5, color: AppColors.textMuted)),
          ]),
          if (_loading)
            const Padding(padding: EdgeInsets.all(16), child: Center(child: CircularProgressIndicator()))
          else if (surahsHad.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Text(_t('rdl_none'), style: const TextStyle(color: AppColors.textMuted)),
            )
          else
            for (final s in surahsHad)
              ListTile(
                contentPadding: EdgeInsets.zero,
                dense: true,
                leading: Icon(
                  _have[s.number]!.$1 >= s.ayahCount ? Icons.offline_pin_rounded : Icons.downloading_rounded,
                  color: _have[s.number]!.$1 >= s.ayahCount ? AppColors.primary : AppColors.textMuted,
                ),
                title: Text(_surahLabel(s)),
                subtitle: Text(_t('rdl_surah_row')
                    .replaceAll('{d}', '${_have[s.number]!.$1}')
                    .replaceAll('{n}', '${s.ayahCount}')
                    .replaceAll('{size}', _size(_have[s.number]!.$2))),
                trailing: IconButton(
                  tooltip: _t('rdl_delete'),
                  icon: const Icon(Icons.delete_outline_rounded),
                  onPressed: _running ? null : () => _deleteSurah(s.number),
                ),
              ),
        ],
      ),
    );
  }

  Widget _label(String s) =>
      Text(s, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w800, color: AppColors.textDark));

  Widget _surahPicker(String label, int value, ValueChanged<int> onChanged) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _label(label),
          DropdownButton<int>(
            isExpanded: true,
            value: value,
            items: [
              for (final s in quranSurahs)
                DropdownMenuItem(value: s.number, child: Text(_surahLabel(s), overflow: TextOverflow.ellipsis)),
            ],
            onChanged: _running ? null : (v) => v == null ? null : onChanged(v),
          ),
        ],
      );
}
