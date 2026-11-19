import 'package:flutter/foundation.dart' show compute;
import 'package:flutter/material.dart';

import '../../l10n/basic_translations.dart';
import '../../models/tashjeer.dart';
import '../../repositories/quran_search_repository.dart';
import '../../repositories/tashjeer_repository.dart';
import '../../services/language_preference_service.dart';
import '../../services/mizan/mizan_corpus.dart';
import '../../services/mizan/mizan_engine.dart';
import '../../theme/app_theme.dart';
import '../ayah_study_screen.dart';
import 'tashjeer_screen.dart';

/// «ميزان الكلام» (docs/quran/MIZAN_AL_KALAM_DESIGN.md): the student pastes
/// words they heard; the app finds which of the 50 hadiths / which ayah is
/// cited and lays the scholars' own words beside it. It never judges.
class MizanScreen extends StatefulWidget {
  const MizanScreen({super.key, this.pinnedHadith, this.initialText});

  /// Opened from a hadith («زِن كلامًا عن هذا الحديث»): compare with this
  /// hadith's tree even when the pasted words don't quote it.
  final int? pinnedHadith;
  final String? initialText;

  @override
  State<MizanScreen> createState() => _MizanScreenState();
}

/// Longest paste weighed; the rest is cut with a note (design §6-5).
const int kMizanMaxChars = 5000;

const _ink = Color(0xFF1F3A44);
const _gold = Color(0xFFD9A441);
const _page = Color(0xFFFBF7EE);

/// The five conditions in Ibn Hajar's own definition of «الصحيح لذاته»
/// (نخبة الفكر ص 722: «بنقل عدل تام الضبط متصل السند غير معلل ولا شاذ»),
/// each opening the Nukhba node that explains what breaks it.
const List<(String, String)> kMizanConditions = [
  ('mzn_q_adala', 'tan'),
  ('mzn_q_dabt', 'tan'),
  ('mzn_q_ittisal', 'saqt'),
  ('mzn_q_illa', 'muallal'),
  ('mzn_q_shadh', 'mahfuz'),
];

/// Isolate entry (`compute`): plain lists in, plain records out.
List<(int, int, bool)> _detectInIsolate((String, List<(int, String, String, String)>) a) {
  final corpus = [for (final h in a.$2) MizanHadith(number: h.$1, asset: h.$2, title: h.$3, matn: h.$4)];
  return [for (final m in detectHadiths(a.$1, corpus)) (m.hadith.number, m.run, m.titleHit)];
}

class _HadithResult {
  _HadithResult(this.hadith, this.tree, this.touched, {required this.pinnedOnly});
  final MizanHadith hadith;
  final TashjeerTree tree;
  final List<MizanTouch> touched;
  final bool pinnedOnly;
}

class _MizanScreenState extends State<MizanScreen> {
  late final TextEditingController _input = TextEditingController(text: widget.initialText ?? '');
  final _repo = TashjeerRepository();

  bool _busy = false;
  bool _weighed = false;
  bool _cut = false;
  String _text = '';
  List<_HadithResult> _hadiths = const [];
  List<QuranSearchResult> _ayat = const [];
  bool _attributed = false;
  TashjeerTree? _nukhba;

  String get _lang => LanguagePreferenceService.currentLanguage;
  String _t(String k) => basicText(k, _lang);

  @override
  void dispose() {
    _input.dispose();
    super.dispose();
  }

  Future<void> _weigh() async {
    final raw = _input.text.trim();
    if (raw.isEmpty || _busy) return;
    FocusScope.of(context).unfocus();
    setState(() => _busy = true);
    final text = raw.length > kMizanMaxChars ? raw.substring(0, kMizanMaxChars) : raw;
    try {
      final corpus = await MizanCorpus(repo: _repo).hadiths();
      final hits = await compute(
        _detectInIsolate,
        (text, [for (final h in corpus) (h.number, h.asset, h.title, h.matnTokens.join(' '))]),
      );
      final byNumber = {for (final h in corpus) h.number: h};
      final numbers = [for (final h in hits.take(3)) h.$1];
      final pinned = widget.pinnedHadith;
      final pinnedOnly = pinned != null && !numbers.contains(pinned) && byNumber[pinned] != null;
      if (pinnedOnly) numbers.insert(0, pinned);
      final results = <_HadithResult>[];
      for (final n in numbers) {
        final h = byNumber[n]!;
        final tree = await _repo.tree(h.asset);
        results.add(_HadithResult(h, tree, touchedNodes(text, tree), pinnedOnly: pinnedOnly && n == pinned));
      }
      final ayat = await _findAyat(text);
      final attributed = attributesToProphet(text);
      final nukhba = attributed ? await _nukhbaTree() : null;
      if (!mounted) return;
      setState(() {
        _text = text;
        _cut = raw.length > kMizanMaxChars;
        _hadiths = results;
        _ayat = ayat;
        _attributed = attributed;
        _nukhba = nukhba;
        _weighed = true;
      });
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  /// Each candidate span looked up as whole words in the muṣḥaf; a span
  /// that matches more than 5 ayat is too common to say which one is meant.
  Future<List<QuranSearchResult>> _findAyat(String text) async {
    final out = <String, QuranSearchResult>{};
    final search = QuranSearchRepository();
    for (final span in ayahCandidateSpans(text).take(4)) {
      var words = span.split(' ');
      // Commentary may follow the ayah: shorten until the muṣḥaf agrees.
      while (words.length >= 4) {
        final r = await search.search(words.join(' '), exact: true);
        if (r.isNotEmpty) {
          if (r.length <= 5) {
            for (final a in r.take(3)) {
              out['${a.surah}:${a.ayah}'] = a;
            }
          }
          break;
        }
        words = words.sublist(0, words.length - 1);
      }
    }
    return out.values.toList();
  }

  Future<TashjeerTree?> _nukhbaTree() async {
    for (final e in await _repo.index()) {
      if (e.id == 'nukhba') return _repo.tree(e.asset);
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_t('mzn_title'))),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
        children: [
          Text(_t('mzn_intro'), style: const TextStyle(fontSize: 13.5, height: 1.7, color: AppColors.textMuted)),
          const SizedBox(height: 12),
          TextField(
            key: const ValueKey('mzn_input'),
            controller: _input,
            minLines: 4,
            maxLines: 10,
            textDirection: TextDirection.rtl,
            decoration: InputDecoration(hintText: _t('mzn_hint'), border: const OutlineInputBorder()),
          ),
          const SizedBox(height: 10),
          FilledButton.icon(
            key: const ValueKey('mzn_weigh'),
            onPressed: _busy ? null : _weigh,
            icon: _busy
                ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2))
                : const Icon(Icons.balance_rounded),
            label: Text(_t('mzn_weigh')),
          ),
          if (_weighed) ..._results(),
        ],
      ),
    );
  }

  List<Widget> _results() {
    final nothing = _hadiths.isEmpty && _ayat.isEmpty;
    return [
      const SizedBox(height: 16),
      _note(_t('mzn_no_verdict'), Icons.info_outline_rounded),
      if (_cut) _note(_t('mzn_too_long'), Icons.content_cut_rounded),
      for (final r in _hadiths) ..._hadithSection(r),
      if (_ayat.isNotEmpty) ...[
        _heading(_t('mzn_cited_ayah')),
        for (final a in _ayat)
          Card(
            key: ValueKey('mzn_ayah_${a.surah}_${a.ayah}'),
            margin: const EdgeInsets.only(bottom: 8),
            child: ListTile(
              title: Text(a.textUthmani, textDirection: TextDirection.rtl, style: const TextStyle(fontSize: 17, height: 1.9)),
              subtitle: Text('${a.surahName} : ${a.ayah}'),
              trailing: const Icon(Icons.chevron_left_rounded),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => AyahStudyScreen(surah: a.surah, ayah: a.ayah)),
              ),
            ),
          ),
      ],
      if (_attributed && _hadiths.where((h) => !h.pinnedOnly).isEmpty) _note(_t('mzn_not_in_50'), Icons.help_outline_rounded),
      if (nothing && !_attributed) _note(_t('mzn_nothing'), Icons.search_off_rounded),
      if (_attributed && _nukhba != null) ..._conditions(_nukhba!),
    ];
  }

  List<Widget> _hadithSection(_HadithResult r) => [
    _heading(r.pinnedOnly
        ? _t('mzn_compared_with').replaceAll('{n}', '${r.hadith.number}')
        : _t('mzn_cited_hadith').replaceAll('{n}', '${r.hadith.number}')),
    Card(
      key: ValueKey('mzn_hadith_${r.hadith.number}'),
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: const Icon(Icons.account_tree_rounded, color: AppColors.primary),
        title: Text(r.hadith.title, style: const TextStyle(fontWeight: FontWeight.w800)),
        subtitle: Text(_t('tsj_hadith_tree')),
        trailing: const Icon(Icons.chevron_left_rounded),
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => TashjeerScreen(asset: r.hadith.asset, tree: r.tree)),
        ),
      ),
    ),
    if (r.touched.isEmpty)
      _note(_t('mzn_no_touch'), Icons.account_tree_outlined)
    else ...[
      Padding(
        padding: const EdgeInsets.only(top: 6, bottom: 6),
        child: Text(_t('mzn_touched'), style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: _ink)),
      ),
      for (final x in r.touched) _touchCard(r, x),
    ],
  ];

  Widget _touchCard(_HadithResult r, MizanTouch x) {
    final src = r.tree.sources[x.node.sourceRefId];
    return Card(
      key: ValueKey('mzn_touch_${r.hadith.number}_${x.node.id}'),
      margin: const EdgeInsets.only(bottom: 10),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(x.node.title, style: const TextStyle(fontSize: 15.5, fontWeight: FontWeight.w800, color: _ink)),
            const SizedBox(height: 4),
            Text(
              _t('mzn_shared').replaceAll('{w}', x.shared.join('، ')),
              style: const TextStyle(fontSize: 12.5, color: AppColors.textMuted),
            ),
            const SizedBox(height: 10),
            _quoteBox(_t('mzn_speaker_said'), _excerpt(_text), null, muted: true),
            const SizedBox(height: 8),
            _quoteBox(
              _t('tsj_from_sharh'),
              x.node.quote,
              [if (src != null) '${src.name} — ${src.author}', x.node.locator].join('، '),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _conditions(TashjeerTree nukhba) {
    final sahih = nukhba.byId['sahih'];
    return [
      _heading(_t('mzn_nukhba_title')),
      Text(_t('mzn_nukhba_intro'), style: const TextStyle(fontSize: 13, height: 1.7, color: AppColors.textMuted)),
      const SizedBox(height: 8),
      if (sahih != null)
        _quoteBox(_t('tsj_from_matn'), sahih.quote, _locator(nukhba, sahih)),
      const SizedBox(height: 8),
      for (final (key, nodeId) in kMizanConditions)
        if (nukhba.byId[nodeId] case final node?)
          Card(
            key: ValueKey('mzn_cond_$key'),
            margin: const EdgeInsets.only(bottom: 8),
            child: ExpansionTile(
              title: Text(_t(key), style: const TextStyle(fontWeight: FontWeight.w700)),
              subtitle: Text(node.title, style: const TextStyle(fontSize: 12.5)),
              childrenPadding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
              children: [_quoteBox(_t('tsj_from_matn'), node.quote, _locator(nukhba, node))],
            ),
          ),
    ];
  }

  String _locator(TashjeerTree t, TashjeerNode n) {
    final src = t.sources[n.sourceRefId];
    return [if (src != null) '${src.name} — ${src.author}', n.locator].join('، ');
  }

  static String _excerpt(String s) => s.length <= 280 ? s : '${s.substring(0, 280)}…';

  Widget _heading(String s) => Padding(
    padding: const EdgeInsets.only(top: 18, bottom: 8),
    child: Text(s, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: _ink)),
  );

  Widget _note(String s, IconData icon) => Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 18, color: AppColors.textMuted),
        const SizedBox(width: 8),
        Expanded(child: Text(s, style: const TextStyle(fontSize: 13, height: 1.6, color: AppColors.textMuted))),
      ],
    ),
  );

  Widget _quoteBox(String label, String body, String? locator, {bool muted = false}) => Container(
    padding: const EdgeInsets.fromLTRB(12, 10, 12, 8),
    decoration: BoxDecoration(
      color: muted ? AppColors.surface : _page,
      borderRadius: BorderRadius.circular(AppRadius.md),
      border: BorderDirectional(start: BorderSide(color: muted ? AppColors.textMuted : _gold, width: 3)),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 11.5, color: AppColors.textMuted, fontWeight: FontWeight.w700)),
        Text('«$body»', textDirection: TextDirection.rtl, style: const TextStyle(fontSize: 15, height: 1.8)),
        if (locator != null && locator.isNotEmpty) ...[
          const SizedBox(height: 2),
          Text(locator, style: const TextStyle(fontSize: 12, color: AppColors.textMuted)),
        ],
      ],
    ),
  );
}
