import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../data/quran_surahs.dart';
import '../l10n/basic_translations.dart';
import '../models/asma_husna.dart';
import '../models/ruqya.dart' show arabicDigits;
import '../services/language_preference_service.dart';
import '../theme/app_theme.dart';
import '../widgets/loading_view.dart';

String _t(String key) => basicText(key, LanguagePreferenceService.currentLanguage);

final _surahNames = {for (final s in quranSurahs) s.number: s.name};
String _surah(int n) => _surahNames[n] ?? '$n';

/// «أسماء الله الحسنى» as Ibn Uthaymeen gathered them in «القواعد المثلى»
/// (Ismail 2026-12-16: «من القران وابن عثيمين»). Each Quran name opens to an
/// ayah from the app's mushaf; each Sunnah name shows the source he gives.
/// Data: assets/asma/asma_husna.json (tool/asma/build_asma.py). Same screen
/// on Android and on the Windows app.
class AsmaHusnaScreen extends StatefulWidget {
  const AsmaHusnaScreen({super.key});

  @override
  State<AsmaHusnaScreen> createState() => _AsmaHusnaScreenState();
}

class _AsmaHusnaScreenState extends State<AsmaHusnaScreen> {
  AsmaHusnaData? _data;
  Object? _error;

  @override
  void initState() {
    super.initState();
    AsmaHusnaData.load().then((d) {
      if (mounted) setState(() => _data = d);
    }, onError: (Object e) {
      if (mounted) setState(() => _error = e);
    });
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<String>(
      valueListenable: LanguagePreferenceService.languageNotifier,
      builder: (context, _, _) {
        final data = _data;
        return Scaffold(
          appBar: AppBar(title: Text(_t('feat_asma_husna'))),
          body: _error != null
              ? Center(child: Padding(padding: const EdgeInsets.all(24), child: Text(_t('asma_load_error'), textAlign: TextAlign.center)))
              : data == null
                  ? AppLoadingView(icon: Icons.auto_awesome_outlined, message: _t('asma_loading'))
                  : Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 920),
                        child: ListView(
                          padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
                          children: [
                            _IntroCard(data: data),
                            _Group(
                              id: 'quran',
                              title: _t('asma_from_quran').replaceAll('{n}', '${data.fromQuran.length}'),
                              names: data.fromQuran,
                              data: data,
                            ),
                            _Group(
                              id: 'sunnah',
                              title: _t('asma_from_sunnah').replaceAll('{n}', '${data.fromSunnah.length}'),
                              names: data.fromSunnah,
                              data: data,
                            ),
                          ],
                        ),
                      ),
                    ),
        );
      },
    );
  }
}

class _IntroCard extends StatelessWidget {
  final AsmaHusnaData data;
  const _IntroCard({required this.data});

  @override
  Widget build(BuildContext context) {
    const quote = TextStyle(fontFamily: 'Amiri', fontSize: 14.5, height: 1.8);
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.primaryLight,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.primary.withValues(alpha: 0.35)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(children: [
            const Icon(Icons.verified_outlined, size: 18, color: AppColors.primaryDark),
            const SizedBox(width: 8),
            Expanded(child: Text(_t('asma_intro_title'), style: const TextStyle(fontSize: 14.5, fontWeight: FontWeight.w800))),
          ]),
          const SizedBox(height: 8),
          Text('«${data.noteWeak}»', textDirection: TextDirection.rtl, style: quote),
          const SizedBox(height: 4),
          Text('«${data.noteCount}»', textDirection: TextDirection.rtl, style: quote),
          const SizedBox(height: 6),
          Text('— ${data.sourceLine(arabicDigits)}',
              textDirection: TextDirection.rtl,
              style: const TextStyle(fontSize: 11.5, color: AppColors.textMuted, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}

class _Group extends StatelessWidget {
  final String id;
  final String title;
  final List<AsmaName> names;
  final AsmaHusnaData data;
  const _Group({required this.id, required this.title, required this.names, required this.data});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          key: PageStorageKey('asma_$id'),
          initiallyExpanded: id == 'quran',
          tilePadding: const EdgeInsets.symmetric(horizontal: 4),
          childrenPadding: EdgeInsets.zero,
          leading: Icon(id == 'quran' ? Icons.menu_book_outlined : Icons.format_quote_rounded, color: AppColors.primaryDark, size: 20),
          title: Text(title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800)),
          children: [for (final n in names) _NameTile(name: n, data: data)],
        ),
      ),
    );
  }
}

/// «حكم الألباني: صحيح (صحيح الجامع ١٨٠٠)»
String _gradeLine(AsmaGrade g) => _t('asma_albani_grade')
    .replaceAll('{grade}', g.grade)
    .replaceAll('{work}', g.work)
    .replaceAll('{n}', arabicDigits(g.number));

class _NameTile extends StatelessWidget {
  final AsmaName name;
  final AsmaHusnaData data;
  const _NameTile({required this.name, required this.data});

  String get _shareText {
    final a = name.ayah;
    final h = name.hadith;
    final where = a != null
        ? '${a.text} [${_surah(a.surah)} ${arabicDigits(a.ayah)}]'
        : h != null
            ? '«${h.text}» [${h.citation(arabicDigits)}${h.grade == null ? '' : '، ${_gradeLine(h.grade!)}'}]'
            : '${name.source}';
    return '${name.name}\n$where\n— ${data.sourceLine(arabicDigits)}';
  }

  @override
  Widget build(BuildContext context) {
    final a = name.ayah;
    // A Material, not a coloured Container: a ListTile (inside the
    // ExpansionTile) under a painted box loses its ink splash, and Flutter
    // asserts on it in debug.
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Material(
      color: AppColors.surface,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: const BorderSide(color: AppColors.divider),
      ),
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          tilePadding: const EdgeInsets.symmetric(horizontal: 12),
          childrenPadding: const EdgeInsets.fromLTRB(14, 0, 14, 12),
          leading: CircleAvatar(
            radius: 14,
            backgroundColor: AppColors.primaryLight,
            child: Text(arabicDigits(name.number), style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700, color: AppColors.primaryDark)),
          ),
          title: Text(name.name,
              textDirection: TextDirection.rtl,
              style: const TextStyle(fontFamily: 'Amiri', fontSize: 21, fontWeight: FontWeight.w700, color: AppColors.primaryDark)),
          trailing: IconButton(
            tooltip: _t('ruqya_copy'),
            visualDensity: VisualDensity.compact,
            icon: const Icon(Icons.copy_rounded, size: 18, color: AppColors.textMuted),
            onPressed: () {
              Clipboard.setData(ClipboardData(text: _shareText));
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(_t('ruqya_copied')), duration: const Duration(seconds: 2)));
            },
          ),
          children: [
            if (a != null) ...[
              Text('${a.text} ﴿${arabicDigits(a.ayah)}﴾',
                  textDirection: TextDirection.rtl,
                  textAlign: TextAlign.justify,
                  style: const TextStyle(fontFamily: 'AmiriQuran', fontSize: 20, height: 2.1)),
              Text('[${_surah(a.surah)} ${arabicDigits(a.ayah)}]',
                  textDirection: TextDirection.rtl,
                  style: const TextStyle(fontSize: 11.5, color: AppColors.textMuted, fontWeight: FontWeight.w600)),
            ] else ...[
              if (name.hadith != null) ...[
                Text('«${name.hadith!.text}»',
                    textDirection: TextDirection.rtl,
                    textAlign: TextAlign.justify,
                    style: const TextStyle(fontFamily: 'Amiri', fontSize: 17.5, height: 1.9)),
                Text(
                    '[${name.hadith!.citation(arabicDigits)}]'
                    '${name.hadith!.grade == null ? '' : ' · ${_gradeLine(name.hadith!.grade!)}'}',
                    textDirection: TextDirection.rtl,
                    style: const TextStyle(fontSize: 11.5, color: AppColors.textMuted, fontWeight: FontWeight.w600)),
                const SizedBox(height: 8),
              ],
              Text('${_t('asma_source_label')}: ${name.source}',
                  textDirection: TextDirection.rtl,
                  style: const TextStyle(fontSize: 13, height: 1.6)),
            ],
          ],
        ),
      ),
      ),
    );
  }
}
