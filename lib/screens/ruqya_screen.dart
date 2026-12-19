import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../data/quran_surahs.dart';
import '../l10n/basic_translations.dart';
import '../models/ruqya.dart';
import '../services/language_preference_service.dart';
import '../theme/app_theme.dart';
import '../widgets/loading_view.dart';

String _t(String key) => basicText(key, LanguagePreferenceService.currentLanguage);

final _surahNames = {for (final s in quranSurahs) s.number: s.name};
String _surah(int n) => _surahNames[n] ?? '$n';

/// «الرقية الشرعية» — its own section (Ismail 2026-12-14): the Quran and the
/// duas of authentic hadith the Prophet ﷺ and his Companions used for
/// ruqya, each with its source; then, in their own labelled group, the verses
/// scholars recommend (with the scholar's own words and page). Data:
/// assets/ruqya/ruqya.json, built and verified by tool/ruqya/build_ruqya.py.
/// Same screen on Android and on the Windows app (shared Dart, one change
/// serves both). Each hadith item also opens its whole hadith (the story)
/// and the commentators' explanation of how it is done.
class RuqyaScreen extends StatefulWidget {
  const RuqyaScreen({super.key});

  @override
  State<RuqyaScreen> createState() => _RuqyaScreenState();
}

class _RuqyaScreenState extends State<RuqyaScreen> {
  RuqyaData? _data;
  Object? _error;

  @override
  void initState() {
    super.initState();
    RuqyaData.load().then((d) {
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
          appBar: AppBar(title: Text(_t('feat_ruqya'))),
          body: _error != null
              ? Center(child: Padding(padding: const EdgeInsets.all(24), child: Text(_t('ruqya_load_error'), textAlign: TextAlign.center)))
              : data == null
                  ? AppLoadingView(icon: Icons.healing_outlined, message: _t('ruqya_loading'))
                  // A wide desktop window keeps lines readable (same 920 px as the reader).
                  : Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 920),
                        child: ListView(
                          padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
                          children: [
                            _IntroCard(itemCount: data.itemCount),
                            for (final s in data.sections) _SectionBlock(section: s),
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
  final int itemCount;
  const _IntroCard({required this.itemCount});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.primaryLight,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.primary.withValues(alpha: 0.35)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            const Icon(Icons.verified_outlined, size: 18, color: AppColors.primaryDark),
            const SizedBox(width: 8),
            Expanded(child: Text(_t('ruqya_intro_title'), style: const TextStyle(fontSize: 14.5, fontWeight: FontWeight.w800))),
          ]),
          const SizedBox(height: 8),
          Text(_t('ruqya_intro_body'), style: const TextStyle(fontSize: 12.5, height: 1.6)),
          const SizedBox(height: 6),
          Text(_t('ruqya_count').replaceAll('{n}', '$itemCount'),
              style: const TextStyle(fontSize: 11.5, color: AppColors.textMuted)),
        ],
      ),
    );
  }
}

class _SectionBlock extends StatelessWidget {
  final RuqyaSection section;
  const _SectionBlock({required this.section});

  @override
  Widget build(BuildContext context) {
    final scholars = section.id == 'ulama';
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          key: PageStorageKey('ruqya_${section.id}'),
          initiallyExpanded: section.id == 'quran',
          tilePadding: const EdgeInsets.symmetric(horizontal: 4),
          childrenPadding: EdgeInsets.zero,
          leading: Icon(scholars ? Icons.school_outlined : Icons.healing_outlined, color: AppColors.primaryDark, size: 20),
          title: Text(_t(section.titleKey), style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800)),
          subtitle: Text(
            scholars ? _t('ruqya_ulama_hint') : _t('ruqya_items').replaceAll('{n}', '${section.items.length}'),
            style: const TextStyle(fontSize: 11.5, color: AppColors.textMuted),
          ),
          children: [for (final item in section.items) _ItemCard(item: item)],
        ),
      ),
    );
  }
}

class _ItemCard extends StatelessWidget {
  final RuqyaItem item;
  const _ItemCard({required this.item});

  void _copy(BuildContext context) {
    Clipboard.setData(ClipboardData(text: item.shareText(_surah)));
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(_t('ruqya_copied')), duration: const Duration(seconds: 2)));
  }

  @override
  Widget build(BuildContext context) {
    // A Material, not a coloured Container: the card holds ExpansionTiles
    // (the «الحديث كاملًا» / «كيف تُفعل» folds), and a ListTile under a
    // painted box loses its ink splash (Flutter asserts on it in debug).
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Material(
      color: AppColors.surface,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: const BorderSide(color: AppColors.divider),
      ),
      child: Padding(
      padding: const EdgeInsets.fromLTRB(14, 10, 8, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(children: [
            Expanded(
              child: Text(item.title,
                  textDirection: TextDirection.rtl,
                  style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: AppColors.primaryDark)),
            ),
            IconButton(
              tooltip: _t('ruqya_copy'),
              visualDensity: VisualDensity.compact,
              icon: const Icon(Icons.copy_rounded, size: 18, color: AppColors.textMuted),
              onPressed: () => _copy(context),
            ),
          ]),
          for (final r in item.ranges) _AyatBlock(item: item, range: r),
          if (item.ayatNoteKey != null)
            Text(_t(item.ayatNoteKey!), style: const TextStyle(fontSize: 11.5, color: AppColors.textMuted)),
          if (item.text != null)
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Text('«${item.text}»',
                  textDirection: TextDirection.rtl,
                  style: const TextStyle(fontFamily: 'Amiri', fontSize: 18, height: 1.9)),
            ),
          if (item.how != null)
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(item.how!,
                  textDirection: TextDirection.rtl,
                  style: const TextStyle(fontFamily: 'Amiri', fontSize: 13.5, height: 1.7, color: AppColors.textMuted)),
            ),
          for (final q in item.quotes) _QuoteBlock(quote: q),
          if (item.refs.any((r) => r.full != null))
            _Fold(
              storageId: '${item.id}_full',
              icon: Icons.auto_stories_outlined,
              title: _t('ruqya_full_hadith'),
              children: [
                for (final r in item.refs.where((r) => r.full != null))
                  _SourcedText(text: r.full!, source: '${r.label} — ${r.edition}'),
              ],
            ),
          if (item.sharh.isNotEmpty)
            _Fold(
              storageId: '${item.id}_how',
              icon: Icons.lightbulb_outline,
              title: _t('ruqya_how_done'),
              children: [for (final x in item.sharh) _SourcedText(text: x.text, source: x.label)],
            ),
          if (item.refs.isNotEmpty || item.grade != null) ...[
            const SizedBox(height: 8),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              textDirection: TextDirection.rtl,
              children: [
                for (final r in item.refs) _Chip(label: r.label, tooltip: '${r.book} — ${r.edition}'),
                if (item.grade != null) _Chip(label: item.grade!.label, icon: Icons.verified_outlined),
              ],
            ),
          ],
        ],
      ),
      ),
      ),
    );
  }
}

class _AyatBlock extends StatelessWidget {
  final RuqyaItem item;
  final (int, int, int) range;
  const _AyatBlock({required this.item, required this.range});

  @override
  Widget build(BuildContext context) {
    final (s, from, to) = range;
    final ayat = item.ayat.where((a) => a.surah == s && a.ayah >= from && a.ayah <= to);
    final ref = '${_surah(s)} ${arabicDigits(from)}${to != from ? '–${arabicDigits(to)}' : ''}';
    return Padding(
      padding: const EdgeInsets.only(top: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            ayat.map((a) => '${a.text} ﴿${arabicDigits(a.ayah)}﴾').join(' '),
            textDirection: TextDirection.rtl,
            textAlign: TextAlign.justify,
            style: const TextStyle(fontFamily: 'AmiriQuran', fontSize: 20, height: 2.1),
          ),
          Text('[$ref]',
              textDirection: TextDirection.rtl,
              style: const TextStyle(fontSize: 11.5, color: AppColors.textMuted, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}

/// A closed-by-default panel inside a card (the whole hadith; the sharh).
class _Fold extends StatelessWidget {
  /// Unique per fold (item id + which fold). Each fold and each child gets
  /// its own PageStorageKey: without them the fold's open/closed `bool` and
  /// the SelectableText's scroll offset (a `double`) were saved under the
  /// same PageStorage slot, so opening «الحديث كاملًا» threw
  /// "type 'bool' is not a subtype of type 'double?'".
  final String storageId;
  final IconData icon;
  final String title;
  final List<Widget> children;
  const _Fold({required this.storageId, required this.icon, required this.title, required this.children});

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
      child: ExpansionTile(
        key: PageStorageKey<String>('ruqya_fold_$storageId'),
        tilePadding: const EdgeInsets.symmetric(horizontal: 2),
        childrenPadding: const EdgeInsets.only(bottom: 4),
        dense: true,
        leading: Icon(icon, size: 18, color: AppColors.primaryDark),
        title: Text(title, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.primaryDark)),
        children: [
          for (var i = 0; i < children.length; i++)
            KeyedSubtree(key: PageStorageKey<String>('ruqya_fold_${storageId}_$i'), child: children[i]),
        ],
      ),
    );
  }
}

class _SourcedText extends StatelessWidget {
  final String text;
  final String source;
  const _SourcedText({required this.text, required this.source});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 6),
      padding: const EdgeInsets.fromLTRB(10, 8, 10, 8),
      decoration: BoxDecoration(
        border: const BorderDirectional(start: BorderSide(color: AppColors.primary, width: 3)),
        color: AppColors.primaryLight.withValues(alpha: 0.35),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SelectableText(text,
              textDirection: TextDirection.rtl,
              style: const TextStyle(fontFamily: 'Amiri', fontSize: 15, height: 1.85)),
          Text('— $source',
              textDirection: TextDirection.rtl,
              style: const TextStyle(fontSize: 11.5, color: AppColors.textMuted, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}

class _QuoteBlock extends StatelessWidget {
  final RuqyaQuote quote;
  const _QuoteBlock({required this.quote});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 8),
      padding: const EdgeInsets.fromLTRB(10, 8, 10, 8),
      decoration: BoxDecoration(
        border: const BorderDirectional(start: BorderSide(color: AppColors.primary, width: 3)),
        color: AppColors.primaryLight.withValues(alpha: 0.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('«${quote.quote}»',
              textDirection: TextDirection.rtl,
              style: const TextStyle(fontFamily: 'Amiri', fontSize: 15, height: 1.8)),
          Text('— ${quote.label}',
              textDirection: TextDirection.rtl,
              style: const TextStyle(fontSize: 11.5, color: AppColors.textMuted, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  final String label;
  final String? tooltip;
  final IconData icon;
  const _Chip({required this.label, this.tooltip, this.icon = Icons.menu_book_outlined});

  @override
  Widget build(BuildContext context) {
    final chip = Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(color: AppColors.primaryLight, borderRadius: BorderRadius.circular(8)),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        Icon(icon, size: 13, color: AppColors.primaryDark),
        const SizedBox(width: 4),
        Flexible(
          child: Text(label,
              textDirection: TextDirection.rtl,
              style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700, color: AppColors.primaryDark)),
        ),
      ]),
    );
    return tooltip == null ? chip : Tooltip(message: tooltip!, child: chip);
  }
}
