import 'package:flutter/material.dart';

import '../../l10n/basic_translations.dart';
import '../../models/tashjeer.dart';
import '../../repositories/tashjeer_repository.dart';
import '../../services/knowledge/tashjeer_recall.dart';
import '../../services/language_preference_service.dart';
import '../../theme/app_theme.dart';
import '../../widgets/knowledge_tree_3d.dart';
import '../../widgets/loading_view.dart';
import '../turath_reader_screen.dart';
import '../usul/usul_rebuild_screen.dart';

const _page = KnowledgeTreePalette.page;
const _ink = KnowledgeTreePalette.ink;
const _gold = KnowledgeTreePalette.gold;

/// One mushajjar on the shared 3D map (TASHJEER_LIBRARY.md T1): the matn's
/// own divisions, three levels at a time — a deeper branch opens on its own
/// screen, so the words stay readable on a phone. Tapping a node opens a
/// quick card: the matn's words verbatim, the book and the page.
class TashjeerScreen extends StatefulWidget {
  const TashjeerScreen({super.key, required this.asset, this.focusId, this.tree});

  final String asset;

  /// The branch drawn as the trunk; null = the whole matn.
  final String? focusId;

  /// For tests.
  final TashjeerTree? tree;

  @override
  State<TashjeerScreen> createState() => _TashjeerScreenState();
}

class _TashjeerScreenState extends State<TashjeerScreen> {
  TashjeerTree? _tree;
  Object? _error;

  String get _lang => LanguagePreferenceService.currentLanguage;
  String _t(String k) => basicText(k, _lang);

  @override
  void initState() {
    super.initState();
    if (widget.tree != null) {
      _tree = widget.tree;
    } else {
      TashjeerRepository().tree(widget.asset).then(
        (t) => mounted ? setState(() => _tree = t) : null,
        onError: (Object e) => mounted ? setState(() => _error = e) : null,
      );
    }
  }

  TashjeerNode get _focus {
    final t = _tree!;
    return (widget.focusId == null ? null : t.byId[widget.focusId]) ?? t.root;
  }

  @override
  Widget build(BuildContext context) {
    final t = _tree;
    final path = t == null ? const <TashjeerNode>[] : t.pathTo(_focus.id);
    return Scaffold(
      backgroundColor: _page,
      appBar: AppBar(
        backgroundColor: _page,
        actions: [
          if (t != null && _focus.children.isNotEmpty && !_isBook)
            IconButton(
              key: const ValueKey('tsj_rebuild'),
              tooltip: _t('usul_rebuild_title'),
              icon: const Icon(Icons.extension_outlined),
              // «أعد بناء الشجرة» for this branch (or the whole matn).
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => TreeRebuildScreen(
                    reviewType: tashjeerReviewType,
                    subtitle: t.title,
                    load: () async => tashjeerRecallGroups(t, from: _focus),
                  ),
                ),
              ),
            ),
        ],
        title: Column(
          children: [
            Text(
              t == null ? _t('tsj_title') : _focus.title,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            if (path.length > 1)
              Text(
                path.take(path.length - 1).map((n) => n.title).join(' › '),
                style: const TextStyle(fontSize: 12, color: AppColors.textMuted),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              )
            else if (t != null)
              Text(
                t.sources.values.first.author,
                style: const TextStyle(fontSize: 12, color: AppColors.textMuted),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
          ],
        ),
      ),
      body: _error != null
          ? Center(child: Text(_t('tsj_load_error')))
          : t == null
          ? AppLoadingView(icon: Icons.account_tree_outlined, message: _t('tsj_loading'))
          : KnowledgeTree3D(
              key: ValueKey(_focus.id),
              root: TashjeerView.of(_focus, levels: TashjeerView.levelsFor(_focus)),
              look: (n) {
                final v = n as TashjeerView;
                return KnowledgeNodeLook(
                  // A branch with more inside: the «more» mark says so.
                  icon: v.hidden > 0 ? Icons.add_circle_outline_rounded : null,
                  iconColor: _gold,
                  forceIcon: v.hidden > 0,
                  highlighted: true,
                );
              },
              onTap: (n) => _tap((n as TashjeerView).node),
            ),
    );
  }

  /// D3: a book's table of contents (BookTree) — a heading with nothing
  /// under it is a place in the book, so it opens there at once.
  bool get _isBook => _tree?.science == 'book';

  void _tap(TashjeerNode n) {
    if (_isBook && n.children.isEmpty && n.pg != null) {
      _read(n);
    } else {
      _open(n);
    }
  }

  /// D3: the node's own page in the Turath reader (the offline pack when the
  /// book has one, else turath.io).
  void _read(TashjeerNode n) {
    final t = _tree!;
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => TurathReaderScreen(
          bookId: t.turathBookId!,
          bookName: t.sources[n.sourceRefId]?.name ?? t.title,
          pageNumber: n.pg!,
        ),
      ),
    );
  }

  Future<void> _open(TashjeerNode n) async {
    final t = _tree!;
    final canRead = n.pg != null && t.turathBookId != null;
    final src = t.sources[n.sourceRefId];
    final parent = n.parentId == null ? null : t.byId[n.parentId];
    final canFocus = n.children.isNotEmpty && n.id != _focus.id;
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      backgroundColor: AppColors.surface,
      builder: (ctx) => DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.55,
        maxChildSize: 0.92,
        builder: (ctx, scroll) => ListView(
          controller: scroll,
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
          children: [
            Text(n.title, style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w800, color: _ink)),
            if (parent != null && n.rel != null) ...[
              const SizedBox(height: 4),
              Text(
                // «من أقسام: المقبول والمردود» — the science's own word for
                // the edge, without its pronoun (أقسامه → أقسام). The matn
                // and its vocabulary are Arabic in every UI language.
                'من ${n.rel!.endsWith('ه') ? n.rel!.substring(0, n.rel!.length - 1) : n.rel}: ${parent.title}',
                style: const TextStyle(fontSize: 13.5, color: AppColors.textMuted),
              ),
            ],
            if (n.isHeading && n.locator.isNotEmpty) ...[
              const SizedBox(height: 4),
              Text(n.locator, style: const TextStyle(fontSize: 13, color: AppColors.textMuted)),
            ],
            if (canRead) ...[
              const SizedBox(height: 12),
              FilledButton.tonalIcon(
                key: const ValueKey('tsj_read_in_book'),
                onPressed: () {
                  Navigator.pop(ctx);
                  _read(n);
                },
                icon: const Icon(Icons.menu_book_rounded),
                label: Text(_t('tsj_read_in_book')),
              ),
            ],
            if (canFocus) ...[
              const SizedBox(height: 12),
              FilledButton.icon(
                key: const ValueKey('tsj_open_branch'),
                onPressed: () {
                  Navigator.pop(ctx);
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => TashjeerScreen(asset: widget.asset, focusId: n.id, tree: _tree)),
                  );
                },
                icon: const Icon(Icons.account_tree_outlined),
                label: Text(_t('tsj_open_branch')),
              ),
            ],
            if (n.kind != null) ...[
              const SizedBox(height: 8),
              Align(alignment: AlignmentDirectional.centerStart, child: _KindChip(kind: n.kind!, lang: _lang)),
            ],
            if (!n.isHeading) ...[
            const SizedBox(height: 14),
            Container(
              key: const ValueKey('tsj_quote'),
              padding: const EdgeInsets.fromLTRB(14, 12, 14, 10),
              decoration: BoxDecoration(
                color: _page,
                borderRadius: BorderRadius.circular(AppRadius.md),
                border: const BorderDirectional(start: BorderSide(color: _gold, width: 3)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _t(t.science == 'jawami' ? 'tsj_from_sharh' : 'tsj_from_matn'),
                    style: const TextStyle(fontSize: 11.5, color: AppColors.textMuted, fontWeight: FontWeight.w700),
                  ),
                  Text('«${n.quote}»', textDirection: TextDirection.rtl, style: const TextStyle(fontSize: 16, height: 1.85)),
                  const SizedBox(height: 4),
                  Text(
                    [if (src != null) '${src.name} — ${src.author}', n.locator].join('، '),
                    style: const TextStyle(fontSize: 12, color: AppColors.textMuted),
                  ),
                ],
              ),
            ),
            ],
            if (n.opens.isNotEmpty) ...[
              const SizedBox(height: 14),
              Text(_t('tsj_open_hadith_tree'), style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w800)),
              const SizedBox(height: 6),
              FutureBuilder<List<TashjeerIndexEntry>>(
                future: TashjeerRepository().index(),
                builder: (_, snap) {
                  final byId = {for (final e in snap.data ?? const <TashjeerIndexEntry>[]) e.id: e};
                  return Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: [
                      for (final id in n.opens)
                        if (byId[id] != null)
                          ActionChip(
                            key: ValueKey('tsj_opens_$id'),
                            avatar: const Icon(Icons.account_tree_outlined, size: 18),
                            label: Text(byId[id]!.title),
                            onPressed: () {
                              Navigator.pop(ctx);
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (_) => TashjeerScreen(asset: byId[id]!.asset)),
                              );
                            },
                          ),
                    ],
                  );
                },
              ),
            ],
            if (n.children.isNotEmpty) ...[
              const SizedBox(height: 16),
              Text(
                '${n.children.first.rel ?? ''} (${n.children.length})',
                style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 6),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: [for (final c in n.children) Chip(label: Text(c.title), visualDensity: VisualDensity.compact)],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// What kind of node this is, in the student's words (JAWAMI_AL_KALIM_DESIGN
/// §3): a division the scholar states, a view he reports (attributed), the
/// hadith's standing, or its isnad.
class _KindChip extends StatelessWidget {
  const _KindChip({required this.kind, required this.lang});
  final String kind;
  final String lang;

  @override
  Widget build(BuildContext context) {
    final (icon, color) = switch (kind) {
      'qawl' => (Icons.format_quote_rounded, const Color(0xFF8A5A00)),
      'manzila' => (Icons.star_outline_rounded, _gold),
      'isnad' => (Icons.link_rounded, AppColors.textMuted),
      _ => (Icons.call_split_rounded, _ink),
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withValues(alpha: 0.4)),
      ),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        Icon(icon, size: 15, color: color),
        const SizedBox(width: 5),
        Text(basicText('tsj_kind_$kind', lang), style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: color)),
      ]),
    );
  }
}
