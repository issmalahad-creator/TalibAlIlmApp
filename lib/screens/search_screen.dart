import 'dart:async';

import 'package:flutter/material.dart';

import '../l10n/basic_translations.dart';
import '../search/search_engine.dart';
import '../search/search_index_sync.dart';
import '../search/search_kind.dart';
import '../search/search_types.dart';
import '../services/language_preference_service.dart';
import 'ayah_study_screen.dart';
import 'hadith_screen.dart';
import 'knowledge_review_screen.dart';
import 'quran_learning/topic_index_screen.dart';
import 'search_hit_detail_screen.dart';
import 'turath_reader_screen.dart';

/// The unified offline search surface (`docs/search/S1_BUILD_PLAN.md` §4).
/// One field over the whole app's own knowledge — Quran, tafsir, hadith,
/// Quranic sciences, your notes — grouped, ranked, cited. It routes to the
/// existing reader screens; it never synthesises an answer (ADR-0001).
class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key, this.engine, this.initialScope = SearchScope.all});

  final SearchEngine? engine;
  final SearchScope initialScope;

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  late final SearchEngine _engine = widget.engine ?? SearchEngine();
  final _controller = TextEditingController();
  Timer? _debounce;

  SearchScope _scope = SearchScope.all;
  SearchResults? _results;
  bool _loading = false;
  List<String> _recent = const [];

  @override
  void initState() {
    super.initState();
    _scope = widget.initialScope;
    _engine.recentQueries().then((r) {
      if (mounted) setState(() => _recent = r);
    });
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _onChanged(String _) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 280), _run);
  }

  Future<void> _run() async {
    final q = _controller.text.trim();
    if (q.isEmpty) {
      setState(() {
        _results = null;
        _loading = false;
      });
      return;
    }
    setState(() => _loading = true);
    final res = await _engine.search(SearchQuery(q, kinds: _scope.kinds));
    if (!mounted || q != _controller.text.trim()) return;
    setState(() {
      _results = res;
      _loading = false;
    });
    _engine.recentQueries().then((r) {
      if (mounted) setState(() => _recent = r);
    });
  }

  void _setScope(SearchScope s) {
    setState(() => _scope = s);
    if (_controller.text.trim().isNotEmpty) _run();
  }

  Future<void> _open(SearchHit hit) async {
    final route = _routeFor(hit) ??
        SearchHitDetailScreen(title: hit.title, docKey: hit.docKey, engine: _engine);
    await Navigator.of(context).push(MaterialPageRoute(builder: (_) => route));
  }

  /// Map a hit to an existing reader screen; null → the in-place detail view.
  Widget? _routeFor(SearchHit hit) {
    final ref = hit.ref;
    final s = ref['s'] as int?;
    final a = ref['a'] as int?;
    switch (hit.kind) {
      case SearchKind.ayah:
      case SearchKind.tafsir:
      case SearchKind.asbab:
      case SearchKind.irab:
      case SearchKind.benefit:
      case SearchKind.saying:
      case SearchKind.wordMeaning:
      case SearchKind.similar:
      case SearchKind.nasekh:
      case SearchKind.ayahStudy:
        if (s != null && a != null) return AyahStudyScreen(surah: s, ayah: a);
      case SearchKind.userNote:
      case SearchKind.turathNote:
      case SearchKind.turathQuote:
      case SearchKind.turathBenefit:
        final bid = ref['book_id'] as int?;
        final pg = ref['page'] as int?;
        if (bid != null && pg != null) {
          return TurathReaderScreen(
              bookId: bid, bookName: hit.title, pageNumber: pg);
        }
      case SearchKind.topic:
        final id = ref['id'];
        if (id is int) return TopicIndexScreen(topicId: id, title: hit.title);
      case SearchKind.hadith:
        return const HadithScreen();
      case SearchKind.concept:
        return const KnowledgeReviewScreen();
      case SearchKind.fatwa:
        break;
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<String>(
      valueListenable: LanguagePreferenceService.languageNotifier,
      builder: (context, lang, _) => Directionality(
        textDirection: TextDirection.rtl,
        child: Scaffold(
          appBar: AppBar(
            title: TextField(
              controller: _controller,
              autofocus: true,
              textInputAction: TextInputAction.search,
              onChanged: _onChanged,
              onSubmitted: (_) => _run(),
              decoration: InputDecoration(
                hintText: basicText('search_hint', lang),
                border: InputBorder.none,
                isDense: true,
              ),
            ),
            actions: [
              if (_controller.text.isNotEmpty)
                IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () {
                    _controller.clear();
                    _run();
                    setState(() {});
                  },
                ),
            ],
          ),
          body: Column(
            children: [
              _ScopeBar(scope: _scope, lang: lang, onPick: _setScope),
              StreamBuilder<IndexStatus>(
                stream: _engine.indexStatus(),
                initialData: _engine.currentIndexStatus,
                builder: (context, snap) =>
                    snap.data?.phase == IndexPhase.building
                        ? _BuildingBanner(lang: lang)
                        : const SizedBox.shrink(),
              ),
              Expanded(child: _body(lang)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _body(String lang) {
    if (_loading && _results == null) {
      return const Center(child: CircularProgressIndicator());
    }
    final res = _results;
    if (res == null) {
      return _EmptyState(
        lang: lang,
        recent: _recent,
        onPick: (q) {
          _controller.text = q;
          _run();
        },
        onClear: () async {
          await _engine.clearHistory();
          if (mounted) setState(() => _recent = const []);
        },
      );
    }
    if (res.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(basicText('search_no_results', lang),
              style: const TextStyle(color: Colors.black54)),
        ),
      );
    }
    return ListView.builder(
      padding: const EdgeInsets.only(bottom: 24),
      itemCount: res.groups.length,
      itemBuilder: (context, i) => _Group(
        group: res.groups[i],
        lang: lang,
        onTapHit: _open,
      ),
    );
  }
}

// ---------------------------------------------------------------------------

class _ScopeBar extends StatelessWidget {
  const _ScopeBar(
      {required this.scope, required this.lang, required this.onPick});
  final SearchScope scope;
  final String lang;
  final ValueChanged<SearchScope> onPick;

  static const _order = [
    SearchScope.all,
    SearchScope.quran,
    SearchScope.tafsir,
    SearchScope.hadith,
    SearchScope.corpus,
    SearchScope.fatwa,
    SearchScope.myNotes,
  ];

  static const _key = {
    SearchScope.all: 'search_scope_all',
    SearchScope.quran: 'search_scope_quran',
    SearchScope.tafsir: 'search_scope_tafsir',
    SearchScope.hadith: 'search_scope_hadith',
    SearchScope.corpus: 'search_scope_corpus',
    SearchScope.fatwa: 'search_scope_fatwa',
    SearchScope.myNotes: 'search_scope_notes',
  };

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 46,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        children: [
          for (final s in _order)
            Padding(
              padding: const EdgeInsets.only(left: 6),
              child: ChoiceChip(
                label: Text(basicText(_key[s]!, lang)),
                selected: s == scope,
                onSelected: (_) => onPick(s),
              ),
            ),
        ],
      ),
    );
  }
}

class _BuildingBanner extends StatelessWidget {
  const _BuildingBanner({required this.lang});
  final String lang;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: const Color(0xFFFFF3E0),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          const SizedBox(
              width: 14,
              height: 14,
              child: CircularProgressIndicator(strokeWidth: 2)),
          const SizedBox(width: 10),
          Expanded(
            child: Text(basicText('search_building', lang),
                style: const TextStyle(fontSize: 12)),
          ),
        ],
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState(
      {required this.lang,
      required this.recent,
      required this.onPick,
      required this.onClear});
  final String lang;
  final List<String> recent;
  final ValueChanged<String> onPick;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(basicText('search_empty_hint', lang),
            style: const TextStyle(color: Colors.black54)),
        if (recent.isNotEmpty) ...[
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: Text(basicText('search_recent', lang),
                    style: const TextStyle(
                        fontWeight: FontWeight.w600, fontSize: 13)),
              ),
              TextButton(
                  onPressed: onClear,
                  child: Text(basicText('search_clear', lang))),
            ],
          ),
          for (final q in recent)
            ListTile(
              dense: true,
              leading: const Icon(Icons.history, size: 18),
              title: Text(q),
              onTap: () => onPick(q),
            ),
        ],
      ],
    );
  }
}

class _Group extends StatelessWidget {
  const _Group(
      {required this.group, required this.lang, required this.onTapHit});
  final SearchResultGroup group;
  final String lang;
  final ValueChanged<SearchHit> onTapHit;

  static const _headerKey = {
    SearchKind.ayah: 'search_group_ayah',
    SearchKind.tafsir: 'search_group_tafsir',
    SearchKind.hadith: 'search_group_hadith',
    SearchKind.fatwa: 'search_group_fatwa',
    SearchKind.topic: 'search_group_topic',
    SearchKind.concept: 'search_group_concept',
  };

  String _header() {
    final direct = _headerKey[group.kind];
    if (direct != null) return basicText(direct, lang);
    if (group.kind.isUserContent) return basicText('search_group_notes', lang);
    return basicText('search_group_corpus', lang);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 6),
          child: Text('${_header()} · ${group.total}',
              style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 13,
                  color: Colors.black87)),
        ),
        for (final hit in group.hits)
          _HitTile(hit: hit, lang: lang, onTap: () => onTapHit(hit)),
      ],
    );
  }
}

class _HitTile extends StatelessWidget {
  const _HitTile(
      {required this.hit, required this.lang, required this.onTap});
  final SearchHit hit;
  final String lang;
  final VoidCallback onTap;

  String _reasonText() {
    final key = switch (hit.reason) {
      MatchReason.direct => 'search_reason_direct',
      MatchReason.phrase => 'search_reason_phrase',
      MatchReason.fuzzy => 'search_reason_fuzzy',
      MatchReason.strong => 'search_reason_strong',
      MatchReason.inSource => 'search_reason_source',
    };
    return basicText(key, lang);
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(hit.title,
                style: const TextStyle(
                    fontWeight: FontWeight.w600, fontSize: 13)),
            const SizedBox(height: 3),
            HighlightedText(
              text: hit.snippet,
              spans: hit.spans,
              style: const TextStyle(fontSize: 14, height: 1.5),
            ),
            const SizedBox(height: 3),
            Text(_reasonText(),
                style: const TextStyle(fontSize: 11, color: Colors.black45)),
          ],
        ),
      ),
    );
  }
}

/// Renders [text] with the [spans] ranges emphasised — the match highlight.
class HighlightedText extends StatelessWidget {
  const HighlightedText(
      {super.key, required this.text, required this.spans, this.style});
  final String text;
  final List<SearchSpan> spans;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    if (spans.isEmpty) {
      return Text(text, style: style, maxLines: 4, overflow: TextOverflow.ellipsis);
    }
    final hi = (style ?? const TextStyle()).copyWith(
      fontWeight: FontWeight.w700,
      backgroundColor: const Color(0x33FFB300),
    );
    final parts = <TextSpan>[];
    var cursor = 0;
    for (final s in spans) {
      final start = s.start.clamp(0, text.length);
      final end = s.end.clamp(start, text.length);
      if (start > cursor) {
        parts.add(TextSpan(text: text.substring(cursor, start)));
      }
      parts.add(TextSpan(text: text.substring(start, end), style: hi));
      cursor = end;
    }
    if (cursor < text.length) parts.add(TextSpan(text: text.substring(cursor)));
    return RichText(
      maxLines: 4,
      overflow: TextOverflow.ellipsis,
      textDirection: TextDirection.rtl,
      text: TextSpan(style: style, children: parts),
    );
  }
}

/// The home-screen entry point — a tap-to-search pill.
class SearchEntryBar extends StatelessWidget {
  const SearchEntryBar({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<String>(
      valueListenable: LanguagePreferenceService.languageNotifier,
      builder: (context, lang, _) => Material(
        color: const Color(0xFFF0EBE0),
        borderRadius: BorderRadius.circular(14),
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const SearchScreen())),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            child: Row(
              children: [
                const Icon(Icons.search, size: 20, color: Colors.black54),
                const SizedBox(width: 10),
                Text(basicText('search_entry_cta', lang),
                    style: const TextStyle(color: Colors.black54)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
