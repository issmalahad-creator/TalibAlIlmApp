import 'dart:async';

import 'package:flutter/material.dart';

import '../l10n/basic_translations.dart';
import '../services/books/offline_book_store.dart';
import '../services/language_preference_service.dart';
import '../services/packs/content_pack_engine.dart';
import '../services/packs/pack_manifest.dart';
import '../theme/app_theme.dart';
import '../widgets/books/offline_hit_list.dart';
import '../widgets/packs/pack_ui.dart';
import '../services/books/book_tree.dart';
import 'knowledge/tashjeer_screen.dart';
import 'turath_book_screen.dart';
import 'turath_reader_screen.dart';

/// «الكتب الكاملة بلا إنترنت» (Phase D2, docs/WINDOWS_DESKTOP_PLAN.md):
/// the full books shipped as packs, and one search across all of them.
///
/// A book opens in the existing Turath screens (same id, same annotations
/// and notebook). In `full` the books are bundled; in `lite` a book not yet
/// downloaded shows its pack card (size, download, progress) instead.
class OfflineBooksScreen extends StatefulWidget {
  /// Desktop shell: a new tab puts the cursor in the search box.
  final bool autofocusSearch;
  const OfflineBooksScreen({super.key, this.autofocusSearch = false});

  @override
  State<OfflineBooksScreen> createState() => _OfflineBooksScreenState();
}

enum _Search { idle, preparing, loading, done }

class _OfflineBooksScreenState extends State<OfflineBooksScreen> {
  final _store = OfflineBookStore.instance;
  final _controller = TextEditingController();
  Timer? _debounce;
  int _gen = 0;

  List<OfflineBook> _books = const [];
  Map<String, bool> _available = const {};
  Map<String, PackInfo> _packs = const {};
  _Search _search = _Search.idle;
  List<OfflineSearchHit> _hits = const [];
  bool _prefix = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _controller.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    final books = await _store.catalog();
    final avail = {for (final b in books) b.key: await _store.isAvailable(b.bookId)};
    final manifest = await ContentPackEngine.instance.manifest(refresh: false);
    final packs = <String, PackInfo>{
      for (final b in books)
        if (manifest?.byId(b.packId) != null) b.key: manifest!.byId(b.packId)!,
    };
    for (final p in packs.values) {
      ContentPackEngine.instance.stateOf(p.id).addListener(_onPackChanged);
    }
    if (!mounted) return;
    setState(() {
      _books = books;
      _available = avail;
      _packs = packs;
    });
  }

  void _onPackChanged() {
    // A download finished or a pack was deleted: re-check what is readable.
    Future.microtask(() async {
      final avail = {for (final b in _books) b.key: await _store.isAvailable(b.bookId)};
      if (mounted) setState(() => _available = avail);
    });
  }

  void _onQuery(String q) {
    _debounce?.cancel();
    _gen++;
    if (q.trim().isEmpty) {
      setState(() => _search = _Search.idle);
      return;
    }
    _debounce = Timer(const Duration(milliseconds: 350), () => _run(q.trim()));
  }

  Future<void> _run(String q) async {
    final gen = ++_gen;
    final ids = [for (final b in _books) if (_available[b.key] ?? false) b.bookId];
    // First search in `full` unpacks the bundled books once: say so.
    final firstTime = <int>[];
    for (final id in ids) {
      final b = await _store.byId(id);
      if (b != null && !await (await OfflineBookStore.fileFor(b)).exists()) firstTime.add(id);
    }
    if (!mounted || gen != _gen) return;
    setState(() => _search = firstTime.isEmpty ? _Search.loading : _Search.preparing);
    final hits = await _store.search(q, bookIds: ids, prefix: _prefix, limit: 120);
    if (!mounted || gen != _gen) return;
    setState(() {
      _hits = hits;
      _search = _Search.done;
    });
  }

  void _openHit(OfflineSearchHit h) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => TurathReaderScreen(bookId: h.book.bookId, bookName: h.book.shortTitle, pageNumber: h.pg)));
  }

  void _openBook(OfflineBook b) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => TurathBookScreen(bookId: b.bookId, bookName: b.shortTitle)));
  }

  /// D3: the book's own contents as a tree, each heading opening its page.
  Future<void> _openTree(OfflineBook b) async {
    final tree = await BookTree.load(b, store: _store);
    if (tree == null || !mounted) return;
    Navigator.push(context, MaterialPageRoute(builder: (_) => TashjeerScreen(asset: tree.id, tree: tree)));
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<String>(
      valueListenable: LanguagePreferenceService.languageNotifier,
      builder: (context, lang, _) => Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(title: Text(basicText('bk_offline_title', lang))),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 4),
              child: TextField(
                controller: _controller,
                autofocus: widget.autofocusSearch,
                textDirection: TextDirection.rtl,
                onChanged: _onQuery,
                onSubmitted: (_) {
                  if (_search == _Search.done && _hits.isNotEmpty) _openHit(_hits.first);
                },
                decoration: InputDecoration(
                  hintText: basicText('bk_search_all_hint', lang),
                  prefixIcon: const Icon(Icons.search_rounded),
                  filled: true,
                  fillColor: AppColors.surface,
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                children: [
                  FilterChip(
                    label: Text(basicText('bk_prefix_match', lang)),
                    selected: _prefix,
                    onSelected: (v) {
                      setState(() => _prefix = v);
                      if (_controller.text.trim().isNotEmpty) _run(_controller.text.trim());
                    },
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(basicText('bk_phrase_tip', lang),
                        style: const TextStyle(fontSize: 11, color: AppColors.textMuted), maxLines: 2, overflow: TextOverflow.ellipsis),
                  ),
                ],
              ),
            ),
            Expanded(child: _search == _Search.idle ? _bookList(lang) : _results(lang)),
          ],
        ),
      ),
    );
  }

  Widget _results(String lang) {
    switch (_search) {
      case _Search.preparing:
      case _Search.loading:
        return Center(
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            const CircularProgressIndicator(),
            const SizedBox(height: 12),
            Text(basicText(_search == _Search.preparing ? 'bk_preparing_books' : 'bk_searching', lang),
                style: const TextStyle(color: AppColors.textMuted)),
          ]),
        );
      case _Search.done:
        if (_hits.isEmpty) {
          return Center(child: Text(basicText('turath_no_results', lang), style: const TextStyle(color: AppColors.textMuted)));
        }
        return Column(children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 6, 16, 2),
            child: Align(
              alignment: AlignmentDirectional.centerStart,
              child: Text('${_hits.length} ${basicText('bk_results_count', lang)}',
                  style: const TextStyle(fontSize: 12, color: AppColors.textMuted)),
            ),
          ),
          Expanded(child: OfflineHitList(hits: _hits, lang: lang, onOpen: _openHit)),
        ]);
      case _Search.idle:
        return const SizedBox.shrink();
    }
  }

  Widget _bookList(String lang) {
    if (_books.isEmpty) return const Center(child: CircularProgressIndicator());
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        for (final b in _books)
          Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(b.title, textDirection: TextDirection.rtl, style: AppTextStyles.title.copyWith(fontFamily: 'Amiri', fontSize: 17)),
                  const SizedBox(height: 4),
                  Text(
                    '${b.author}${b.deathHijri == null ? '' : ' (ت ${b.deathHijri}هـ)'} · ${b.volumes} ${basicText('bk_volumes', lang)} · ${b.pages} ${basicText('bk_pages', lang)}',
                    textDirection: TextDirection.rtl,
                    style: const TextStyle(fontSize: 12, color: AppColors.textMuted),
                  ),
                  const SizedBox(height: 2),
                  Text(b.edition, textDirection: TextDirection.rtl, style: const TextStyle(fontSize: 11, color: AppColors.textMuted)),
                  const SizedBox(height: 10),
                  if (_available[b.key] ?? false)
                    Wrap(
                      alignment: WrapAlignment.end,
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        OutlinedButton.icon(
                          key: ValueKey('bk_tree_${b.key}'),
                          style: OutlinedButton.styleFrom(minimumSize: const Size(0, 44)),
                          onPressed: () => _openTree(b),
                          icon: const Icon(Icons.account_tree_outlined),
                          label: Text(basicText('bk_book_tree', lang)),
                        ),
                        FilledButton.icon(
                          style: FilledButton.styleFrom(minimumSize: const Size(0, 44)),
                          onPressed: () => _openBook(b),
                          icon: const Icon(Icons.menu_book_rounded),
                          label: Text(basicText('bk_open_book', lang)),
                        ),
                      ],
                    )
                  else if (_packs[b.key] != null)
                    PackStatusView(pack: _packs[b.key]!, compact: true)
                  else
                    Text(basicText('bk_not_available', lang), style: const TextStyle(color: AppColors.textMuted)),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
