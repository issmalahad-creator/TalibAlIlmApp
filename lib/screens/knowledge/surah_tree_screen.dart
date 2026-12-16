import 'package:flutter/material.dart';

import '../../data/quran_surahs.dart';
import '../../l10n/basic_translations.dart';
import '../../models/knowledge_tree_node.dart';
import '../../models/surah_tree.dart';
import '../../repositories/quran_corpus_repository.dart';
import '../../repositories/quran_reading_repository.dart';
import '../../services/language_preference_service.dart';
import '../../theme/app_theme.dart';
import '../../widgets/knowledge_tree_3d.dart';
import '../../widgets/loading_view.dart';
import '../ayah_study_screen.dart';
import '../turath_reader_screen.dart';
import '../quran_learning/topic_index_screen.dart';
import 'fiqh_chain_sheet.dart';

String _t(String key) => basicText(key, LanguagePreferenceService.currentLanguage);

String _range(int a1, int a2) => a1 == a2 ? '$a1' : '$a1–$a2';

/// «تشجير السورة» (docs/knowledge/TAFSIR_TREE_RESEARCH.md): one surah as a
/// tree — the surah the trunk, the mushaf's ruku' sections the branches,
/// the ayat al-Sa'di explains together the leaves; each labelled with its
/// ayah range and the Quranpedia topic that covers most of it. Tapping
/// opens «السلسلة»: the ayat, al-Sa'di, al-Mukhtasar, the topics, and the
/// fiqh chapters that cite them.
class SurahTreeScreen extends StatefulWidget {
  const SurahTreeScreen({super.key, this.surah = 1, this.openAyah});
  final int surah;

  /// From the mushaf: open the chain of the group this ayah is in.
  final int? openAyah;

  @override
  State<SurahTreeScreen> createState() => _SurahTreeScreenState();
}

class _SurahNode implements KnowledgeTreeNode {
  _SurahNode({required this.id, required this.title, required this.depth, this.parentId, this.span, this.ruku});

  @override
  final String id;
  @override
  final String title;
  @override
  final int depth;
  @override
  final String? parentId;
  @override
  final List<_SurahNode> children = [];

  /// null on the trunk (the surah itself).
  final SurahTreeSpan? span;
  final SurahTreeSpan? ruku;
}

class _SurahTreeScreenState extends State<SurahTreeScreen> {
  late int _surah = widget.surah.clamp(1, 114);
  SurahTree? _tree;
  _SurahNode? _root;
  SurahMaqsad? _maqsad;
  Object? _error;

  @override
  void initState() {
    super.initState();
    _load(openAyah: widget.openAyah);
  }

  Future<void> _load({int? openAyah}) async {
    try {
      final tree = await SurahTree.load(_surah);
      final root = _SurahNode(id: 's$_surah', title: surahName(_surah), depth: 0);
      for (final r in tree.rukus) {
        final rn = _SurahNode(
          id: 's$_surah:${r.a1}',
          title: [_range(r.a1, r.a2), if (r.topic != null) r.topic!.short].join(' · '),
          depth: 1,
          parentId: root.id,
          span: r,
          ruku: r,
        );
        for (final g in r.groups) {
          rn.children.add(
            _SurahNode(
              id: 's$_surah:${r.a1}:${g.a1}',
              title: [_range(g.a1, g.a2), if (g.topic != null) g.topic!.short].join(' · '),
              depth: 2,
              parentId: rn.id,
              span: g,
              ruku: r,
            ),
          );
        }
        root.children.add(rn);
      }
      SurahMaqsad? maqsad;
      try {
        maqsad = await SurahMaqsad.forSurah(_surah);
      } catch (_) {} // the tree stands without it
      if (!mounted) return;
      setState(() {
        _tree = tree;
        _root = root;
        _maqsad = maqsad;
        _error = null;
      });
      final at = openAyah == null ? null : tree.locate(openAyah);
      if (at != null) {
        WidgetsBinding.instance.addPostFrameCallback((_) => _openSpan(at.$2, at.$1));
      }
    } catch (e) {
      if (mounted) setState(() => _error = e);
    }
  }

  Future<void> _pickSurah() async {
    final s = await showModalBottomSheet<int>(
      context: context,
      isScrollControlled: true,
      backgroundColor: KnowledgeTreePalette.page,
      builder: (_) => DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.7,
        maxChildSize: 0.95,
        builder: (context, scroll) => ListView.builder(
          controller: scroll,
          itemCount: quranSurahs.length,
          itemBuilder: (context, i) => ListTile(
            leading: CircleAvatar(
              radius: 15,
              backgroundColor: i + 1 == _surah
                  ? KnowledgeTreePalette.ink
                  : KnowledgeTreePalette.gold.withValues(alpha: 0.18),
              child: Text(
                '${i + 1}',
                style: TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w800,
                  color: i + 1 == _surah ? Colors.white : KnowledgeTreePalette.ink,
                ),
              ),
            ),
            title: Text(quranSurahs[i].name, style: const TextStyle(fontWeight: FontWeight.w700)),
            onTap: () => Navigator.pop(context, i + 1),
          ),
        ),
      ),
    );
    if (s == null || s == _surah || !mounted) return;
    setState(() {
      _surah = s;
      _root = null;
    });
    _load();
  }

  KnowledgeNodeLook _look(KnowledgeTreeNode n) {
    final node = n as _SurahNode;
    final topic = node.span?.topic;
    return KnowledgeNodeLook(
      icon: node.depth == 2 && topic != null ? Icons.label_outline_rounded : null,
      iconColor: KnowledgeTreePalette.gold,
      highlighted: node.depth == 2,
    );
  }

  void _open(KnowledgeTreeNode n) {
    final node = n as _SurahNode;
    final tree = _tree;
    if (tree == null) return;
    if (node.span == null) {
      _sheet(SurahAboutSheet(tree: tree, maqsad: _maqsad));
    } else {
      _openSpan(node.span!, node.ruku!);
    }
  }

  void _openSpan(SurahTreeSpan span, SurahTreeSpan ruku) {
    final tree = _tree;
    if (tree == null) return;
    _sheet(SurahChainSheet(tree: tree, span: span, ruku: ruku));
  }

  void _sheet(Widget child) => showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => child,
  );

  @override
  Widget build(BuildContext context) {
    final lang = LanguagePreferenceService.currentLanguage;
    return Scaffold(
      backgroundColor: KnowledgeTreePalette.page,
      appBar: AppBar(
        title: Text('${_t('feat_surah_tree')} · ${surahName(_surah)}'),
        backgroundColor: KnowledgeTreePalette.page,
        actions: [
          IconButton(
            tooltip: _t('st_pick_surah'),
            icon: const Icon(Icons.format_list_numbered_rtl_rounded),
            onPressed: _pickSurah,
          ),
        ],
      ),
      body: _error != null
          ? Center(
              child: Text(_t('ft_load_error'), style: const TextStyle(color: AppColors.textMuted)),
            )
          : _root == null
          ? AppLoadingView(icon: Icons.account_tree_outlined, message: basicText('loading_lesson', lang))
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 6),
                  child: Text(
                    _t('st_sources_line'),
                    style: const TextStyle(fontSize: 11.5, color: AppColors.textMuted, height: 1.5),
                  ),
                ),
                if (_maqsad != null)
                  _MaqsadBanner(
                    maqsad: _maqsad!,
                    onTap: () => _sheet(SurahAboutSheet(tree: _tree!, maqsad: _maqsad)),
                  ),
                Expanded(
                  child: KnowledgeTree3D(
                    key: ValueKey(_root!.id),
                    root: _root!,
                    look: _look,
                    onTap: _open,
                    columnWidths: const [38.0, 150.0, 178.0],
                    walkStep: const Duration(milliseconds: 60),
                    tilt: 0,
                  ),
                ),
              ],
            ),
    );
  }
}

String _stripHtml(String html) => html
    .replaceAll(RegExp(r'<br\s*/?>|</p>', caseSensitive: false), '\n')
    .replaceAll(RegExp(r'<[^>]+>'), '')
    .replaceAll('&nbsp;', ' ')
    .replaceAll(RegExp(r'\n{3,}'), '\n\n')
    .trim();

Widget _sheetFrame({required ScrollController scroll, required List<Widget> children}) => Container(
  decoration: const BoxDecoration(
    color: KnowledgeTreePalette.page,
    borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
    border: Border(top: BorderSide(color: KnowledgeTreePalette.gold, width: 2)),
  ),
  child: ListView(
    controller: scroll,
    padding: const EdgeInsets.fromLTRB(16, 10, 16, 28),
    children: [
      Center(
        child: Container(
          width: 40,
          height: 4,
          decoration: BoxDecoration(color: AppColors.divider, borderRadius: BorderRadius.circular(2)),
        ),
      ),
      const SizedBox(height: 10),
      ...children,
    ],
  ),
);

/// al-Biqa'i's «مقصودها» in one line above the tree; the whole of it on tap.
class _MaqsadBanner extends StatelessWidget {
  const _MaqsadBanner({required this.maqsad, required this.onTap});
  final SurahMaqsad maqsad;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
    child: Material(
      color: KnowledgeTreePalette.gold.withValues(alpha: 0.10),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(color: KnowledgeTreePalette.gold.withValues(alpha: 0.55)),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.only(top: 3),
                child: Icon(Icons.flag_outlined, size: 18, color: KnowledgeTreePalette.ink),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: '${_t('st_maqsad')}: ',
                        style: const TextStyle(fontWeight: FontWeight.w800, color: KnowledgeTreePalette.ink),
                      ),
                      TextSpan(text: maqsad.lead),
                    ],
                  ),
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 13.5, height: 1.7, color: AppColors.textDark),
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

/// The trunk: the surah's purpose (al-Biqa'i), its introduction
/// (Quranpedia) and its shape.
class SurahAboutSheet extends StatefulWidget {
  const SurahAboutSheet({super.key, required this.tree, this.maqsad});
  final SurahTree tree;
  final SurahMaqsad? maqsad;

  @override
  State<SurahAboutSheet> createState() => _SurahAboutSheetState();
}

class _SurahAboutSheetState extends State<SurahAboutSheet> {
  String? _intro;
  bool _loaded = false;
  bool _fullMaqsad = false;

  @override
  void initState() {
    super.initState();
    QuranCorpusRepository()
        .surahIntro(widget.tree.surah)
        .then((h) {
          if (mounted) {
            setState(() {
              _intro = h == null ? null : _stripHtml(h);
              _loaded = true;
            });
          }
        })
        .catchError((_) {
          if (mounted) setState(() => _loaded = true);
        });
  }

  @override
  Widget build(BuildContext context) {
    final t = widget.tree;
    final groups = t.rukus.fold<int>(0, (n, r) => n + r.groups.length);
    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.6,
      minChildSize: 0.3,
      maxChildSize: 0.95,
      builder: (context, scroll) => _sheetFrame(
        scroll: scroll,
        children: [
          Text(
            surahName(t.surah),
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: KnowledgeTreePalette.ink),
          ),
          const SizedBox(height: 4),
          Text(
            _t(
              'st_counts',
            ).replaceAll('{a}', '${t.ayat}').replaceAll('{r}', '${t.rukus.length}').replaceAll('{g}', '$groups'),
            style: const TextStyle(fontSize: 12.5, color: AppColors.textMuted),
          ),
          const SizedBox(height: 12),
          if (widget.maqsad != null)
            KnowledgeChainCard(
              label: _t('st_maqsad'),
              attribution: '${SurahMaqsad.bookTitle} · ${_t('st_biqai')}',
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.maqsad!.text,
                    maxLines: _fullMaqsad ? null : 10,
                    overflow: _fullMaqsad ? TextOverflow.visible : TextOverflow.fade,
                    style: const TextStyle(fontSize: 15, height: 1.95, color: AppColors.textDark),
                  ),
                  Wrap(
                    alignment: WrapAlignment.end,
                    children: [
                      if (!_fullMaqsad && widget.maqsad!.text.length > 600)
                        TextButton(
                          onPressed: () => setState(() => _fullMaqsad = true),
                          child: Text(_t('ft_read_more')),
                        ),
                      TextButton.icon(
                        onPressed: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => TurathReaderScreen(
                              bookId: SurahMaqsad.turathId,
                              bookName: SurahMaqsad.bookTitle,
                              pageNumber: widget.maqsad!.page,
                            ),
                          ),
                        ),
                        icon: const Icon(Icons.menu_book_rounded, size: 18),
                        label: Text(_t('st_read_in_book')),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          KnowledgeChainCard(
            label: _t('st_about_surah'),
            attribution: 'Quranpedia',
            child: !_loaded
                ? const Padding(
                    padding: EdgeInsets.all(12),
                    child: Center(child: CircularProgressIndicator(strokeWidth: 2)),
                  )
                : Text(
                    _intro ?? _t('ql_no_data_element'),
                    style: TextStyle(
                      fontSize: 14.5,
                      height: 1.9,
                      color: _intro == null ? AppColors.textMuted : AppColors.textDark,
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}

/// «السلسلة» of a ruku' or of one of al-Sa'di's groups.
class SurahChainSheet extends StatefulWidget {
  const SurahChainSheet({super.key, required this.tree, required this.span, required this.ruku});
  final SurahTree tree;
  final SurahTreeSpan span;
  final SurahTreeSpan ruku;

  @override
  State<SurahChainSheet> createState() => _SurahChainSheetState();
}

class _SurahChainSheetState extends State<SurahChainSheet> {
  final _quran = QuranReadingRepository();
  final Map<int, String> _ayah = {};
  final Map<int, String> _mukhtasar = {};

  /// al-Sa'di's texts over the span, in order, each once (a ruku' holds
  /// several of his groups; a group is one text).
  final List<(int, int, String)> _saadi = [];
  List<SurahTreeTopic> _topics = const [];
  SurahMaqsad? _maqsad;
  List<NazmSection> _nazm = const [];
  final Set<int> _openNazm = {};
  bool _loaded = false;
  bool _allMukhtasar = false;
  final Set<int> _openSaadi = {};

  int get _s => widget.tree.surah;
  Iterable<int> get _ayat sync* {
    for (var a = widget.span.a1; a <= widget.span.a2; a++) {
      yield a;
    }
  }

  @override
  void initState() {
    super.initState();
    _fetch();
  }

  Future<void> _fetch() async {
    final groups = widget.span.groups.isEmpty ? [widget.span] : widget.span.groups;
    try {
      for (final a in _ayat) {
        final t = await _quran.ayahAt(_s, a);
        if (t != null) _ayah[a] = t.text;
        final m = await _quran.tafsirForAyah(_s, a, 'almukhtasar');
        if (m != null && m.trim().isNotEmpty) _mukhtasar[a] = m.trim();
      }
      for (final g in groups) {
        final t = await _quran.tafsirForAyah(_s, g.a1, 'saadi');
        if (t != null && t.trim().isNotEmpty) _saadi.add((g.a1, g.a2, t.trim()));
      }
    } catch (_) {
      // an honest empty card below, never a guess
    }
    try {
      final corpus = QuranCorpusRepository();
      final seen = <int>{};
      final topics = <SurahTreeTopic>[];
      for (final a in _ayat) {
        for (final r in await corpus.topicsForAyah(_s, a)) {
          final id = (r['id'] as num).toInt();
          final name = r['name'] as String? ?? '';
          if (name.startsWith('الآية') || !seen.add(id)) continue;
          topics.add(SurahTreeTopic(id, name));
        }
      }
      final main = widget.span.topic?.id;
      topics.sort((x, y) => (x.id == main ? 0 : 1).compareTo(y.id == main ? 0 : 1));
      _topics = topics;
    } catch (_) {}
    try {
      _maqsad = await SurahMaqsad.forSurah(_s);
    } catch (_) {}
    try {
      _nazm = await NazmSection.startingIn(_s, widget.span.a1, widget.span.a2);
    } catch (_) {}
    if (mounted) setState(() => _loaded = true);
  }

  void _openTopic(SurahTreeTopic t) => Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => TopicIndexScreen(topicId: t.id, title: t.name),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final span = widget.span;
    final topic = span.topic;
    final isRuku = identical(span, widget.ruku);
    final ayat = _ayat.toList();
    final shownMukhtasar = _allMukhtasar ? ayat : ayat.take(3).toList();
    const muted = TextStyle(fontSize: 14, color: AppColors.textMuted, height: 1.7);
    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.7,
      minChildSize: 0.35,
      maxChildSize: 0.95,
      builder: (context, scroll) => _sheetFrame(
        scroll: scroll,
        children: [
          Text(
            '${surahName(_s)} · ${_t('st_ayat')} ${_range(span.a1, span.a2)}',
            style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800, color: KnowledgeTreePalette.ink),
          ),
          if (topic != null) ...[
            const SizedBox(height: 8),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: ActionChip(
                avatar: const Icon(Icons.label_outline_rounded, size: 16, color: KnowledgeTreePalette.ink),
                label: Text('${_t('st_topic')}: ${topic.name}', style: const TextStyle(fontSize: 12.5)),
                onPressed: () => _openTopic(topic),
              ),
            ),
            Text(_t('st_topic_note'), style: const TextStyle(fontSize: 11, color: AppColors.textMuted, height: 1.5)),
          ],
          // the whole surah's purpose, so each section is read in its light
          if (_maqsad != null) ...[
            const SizedBox(height: 8),
            Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: '${_t('st_maqsad')}: ',
                    style: const TextStyle(fontWeight: FontWeight.w800, color: KnowledgeTreePalette.ink),
                  ),
                  TextSpan(text: _maqsad!.lead),
                ],
              ),
              style: const TextStyle(fontSize: 12.5, height: 1.7, color: AppColors.textMuted),
            ),
          ],
          const SizedBox(height: 12),
          if (!_loaded)
            const Padding(
              padding: EdgeInsets.all(24),
              child: Center(child: CircularProgressIndicator(strokeWidth: 2)),
            )
          else ...[
            KnowledgeChainCard(
              label: _t('st_ayat'),
              attribution: isRuku ? _t('st_ruku_note') : _t('st_group_note'),
              child: _ayah.isEmpty
                  ? Text(_t('ql_no_data_element'), style: muted)
                  : Text.rich(
                      TextSpan(
                        children: [
                          for (final a in ayat)
                            if (_ayah[a] != null) TextSpan(text: '${_ayah[a]} ﴿$a﴾ '),
                        ],
                      ),
                      textDirection: TextDirection.rtl,
                      style: const TextStyle(
                        fontFamily: 'AmiriQuran',
                        fontSize: 19,
                        height: 2.1,
                        color: AppColors.textDark,
                      ),
                    ),
            ),
            // al-Biqa'i: how each section here follows from what precedes it
            if (_nazm.isNotEmpty)
              KnowledgeChainCard(
                label: _t('st_munasaba'),
                attribution: '${NazmSection.bookTitle} · ${_t('st_biqai')}',
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (final (i, n) in _nazm.indexed) ...[
                      Text(
                        _t('st_at_ayah').replaceAll('{n}', '${n.ayah}'),
                        style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w800, color: KnowledgeTreePalette.ink),
                      ),
                      Text(
                        // his opening runs on into the ayah he quotes next
                        n.text == null ? _t('st_nazm_no_opening') : '${n.text} …',
                        maxLines: _openNazm.contains(i) ? null : 6,
                        overflow: _openNazm.contains(i) ? TextOverflow.visible : TextOverflow.fade,
                        style: n.text == null ? muted : const TextStyle(fontSize: 14.5, height: 1.9, color: AppColors.textDark),
                      ),
                      Wrap(
                        alignment: WrapAlignment.end,
                        children: [
                          if ((n.text?.length ?? 0) > 360 && !_openNazm.contains(i))
                            TextButton(
                              onPressed: () => setState(() => _openNazm.add(i)),
                              child: Text(_t('ft_read_more')),
                            ),
                          TextButton.icon(
                            onPressed: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => TurathReaderScreen(
                                  bookId: NazmSection.turathId,
                                  bookName: NazmSection.bookTitle,
                                  pageNumber: n.page,
                                ),
                              ),
                            ),
                            icon: const Icon(Icons.menu_book_rounded, size: 18),
                            label: Text(_t('st_read_in_book')),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            KnowledgeChainCard(
              label: _t('st_saadi'),
              attribution: _t('st_saadi_attr'),
              child: _saadi.isEmpty
                  ? Text(_t('ql_no_data_element'), style: muted)
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        for (final (i, (a1, a2, text)) in _saadi.indexed) ...[
                          if (_saadi.length > 1)
                            Text(
                              '${_t('st_ayat')} ${_range(a1, a2)}',
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w800,
                                color: KnowledgeTreePalette.ink,
                              ),
                            ),
                          Text(
                            text,
                            maxLines: _openSaadi.contains(i) ? null : 8,
                            overflow: _openSaadi.contains(i) ? TextOverflow.visible : TextOverflow.fade,
                            style: const TextStyle(fontSize: 14.5, height: 1.9, color: AppColors.textDark),
                          ),
                          if (text.length > 480 && !_openSaadi.contains(i))
                            Align(
                              alignment: AlignmentDirectional.centerEnd,
                              child: TextButton(
                                onPressed: () => setState(() => _openSaadi.add(i)),
                                child: Text(_t('ft_read_more')),
                              ),
                            ),
                          const SizedBox(height: 8),
                        ],
                      ],
                    ),
            ),
            KnowledgeChainCard(
              label: _t('st_mukhtasar'),
              attribution: _t('st_mukhtasar_attr'),
              child: _mukhtasar.isEmpty
                  ? Text(_t('ql_no_data_element'), style: muted)
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        for (final a in shownMukhtasar)
                          if (_mukhtasar[a] != null)
                            Padding(
                              padding: const EdgeInsets.only(bottom: 8),
                              child: Text.rich(
                                TextSpan(
                                  children: [
                                    TextSpan(
                                      text: '﴿$a﴾ ',
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w800,
                                        color: KnowledgeTreePalette.ink,
                                      ),
                                    ),
                                    TextSpan(text: _mukhtasar[a]),
                                  ],
                                ),
                                style: const TextStyle(fontSize: 14.5, height: 1.9, color: AppColors.textDark),
                              ),
                            ),
                        if (ayat.length > shownMukhtasar.length)
                          TextButton(
                            onPressed: () => setState(() => _allMukhtasar = true),
                            child: Text(_t('ft_show_all').replaceAll('{n}', '${ayat.length}')),
                          ),
                      ],
                    ),
            ),
            if (_topics.isNotEmpty)
              KnowledgeChainCard(
                label: _t('st_topics_here'),
                attribution: 'Quranpedia',
                child: Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    for (final t in _topics.take(24))
                      ActionChip(
                        label: Text(t.short, style: const TextStyle(fontSize: 12)),
                        onPressed: () => _openTopic(t),
                      ),
                  ],
                ),
              ),
            // ش4: the fiqh chapters whose explanation cites one of these ayat
            for (final a in ayat) FiqhAyahLinks(surah: _s, ayah: a),
            const SizedBox(height: 4),
            FilledButton.icon(
              style: FilledButton.styleFrom(backgroundColor: KnowledgeTreePalette.ink),
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => AyahStudyScreen(surah: _s, ayah: span.a1),
                ),
              ),
              icon: const Icon(Icons.menu_book_rounded),
              label: Text(_t('st_study_ayah')),
            ),
          ],
        ],
      ),
    );
  }
}

/// On the ayah's quick card in the mushaf: the section of the surah tree
/// this ayah sits in, one tap into it.
class SurahTreeAyahLink extends StatefulWidget {
  const SurahTreeAyahLink({super.key, required this.surah, required this.ayah});
  final int surah;
  final int ayah;

  @override
  State<SurahTreeAyahLink> createState() => _SurahTreeAyahLinkState();
}

class _SurahTreeAyahLinkState extends State<SurahTreeAyahLink> {
  SurahTreeSpan? _group;

  @override
  void initState() {
    super.initState();
    SurahTree.load(widget.surah)
        .then((t) {
          final at = t.locate(widget.ayah);
          if (mounted && at != null) setState(() => _group = at.$2);
        })
        .catchError((_) {});
  }

  @override
  Widget build(BuildContext context) {
    final g = _group;
    if (g == null) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Align(
        alignment: AlignmentDirectional.centerStart,
        child: ActionChip(
          avatar: const Icon(Icons.account_tree_outlined, size: 16, color: KnowledgeTreePalette.ink),
          label: Text(
            [_t('feat_surah_tree'), _range(g.a1, g.a2), if (g.topic != null) g.topic!.short].join(' · '),
            style: const TextStyle(fontSize: 12),
          ),
          onPressed: () => Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => SurahTreeScreen(surah: widget.surah, openAyah: widget.ayah),
            ),
          ),
        ),
      ),
    );
  }
}
