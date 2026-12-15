import 'package:flutter/material.dart';

import '../l10n/basic_translations.dart';
import '../models/tashjeer.dart';
import '../repositories/hadith_repository.dart';
import '../repositories/tashjeer_repository.dart';
import '../repositories/milestone_repository.dart';
import '../services/language_preference_service.dart';
import '../theme/app_theme.dart';
import '../widgets/celebration_overlay.dart';
import 'hadith_quiz_screen.dart';
import 'knowledge/mizan_screen.dart';
import 'knowledge/tashjeer_screen.dart';
import '../widgets/loading_view.dart';

/// This screen's strings — `basicText` in the current app language.
String _t(String key) => basicText(key, LanguagePreferenceService.currentLanguage);


/// "الأربعين النووية" — Phase 5أ of QURAN_COMPANION_ROADMAP.md. Browse all
/// 42 hadith with their commentary, mark memorized, and a quick-access
/// button to the recall quiz.
class HadithScreen extends StatefulWidget {
  const HadithScreen({super.key});

  @override
  State<HadithScreen> createState() => _HadithScreenState();
}

class _HadithScreenState extends State<HadithScreen> {
  final _repo = HadithRepository();
  final _milestoneRepo = MilestoneRepository();
  List<NawawiHadith> _hadiths = [];

  /// «شجرة الحديث» (جوامع الكلم) by hadith number — only those built.
  Map<int, TashjeerIndexEntry> _trees = const {};
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => _loading = true);
    final hadiths = await _repo.all();
    Map<int, TashjeerIndexEntry> trees = const {};
    try {
      trees = {for (final e in await TashjeerRepository().index()) if (e.hadith != null) e.hadith!: e};
    } catch (_) {}
    if (!mounted) return;
    setState(() {
      _hadiths = hadiths;
      _trees = trees;
      _loading = false;
    });
  }

  Future<void> _markMemorized(NawawiHadith h) async {
    await _repo.markMemorized(h.id);
    _load();
    final newlyEarned = await _milestoneRepo.checkHadithMilestones();
    for (final milestone in newlyEarned) {
      if (!mounted) return;
      await showCelebration(context, milestone);
    }
  }

  @override
  Widget build(BuildContext context) {
    final memorizedCount = _hadiths.where((h) => h.memorized).length;
    return Scaffold(
      appBar: AppBar(
        title: const Text('الأربعين النووية'),
        actions: [
          IconButton(
            tooltip: _t('mq_title'),
            icon: const Icon(Icons.quiz_outlined),
            onPressed: () async {
              await Navigator.push(context, MaterialPageRoute(builder: (_) => const HadithQuizScreen()));
              _load();
            },
          ),
        ],
      ),
      body: _loading
          ? AppLoadingView(icon: Icons.hourglass_empty_rounded, message: basicText('loading_book', LanguagePreferenceService.currentLanguage))
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(_t('x_hadith_count').replaceAll('{n}', '$memorizedCount').replaceAll('{total}', '${_hadiths.length}'), style: const TextStyle(fontSize: 12.5, color: AppColors.textMuted)),
                ),
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: _hadiths.length,
                    itemBuilder: (context, i) {
                      final h = _hadiths[i];
                      return Card(
                        margin: const EdgeInsets.only(bottom: 8),
                        child: Theme(
                          data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
                          child: ExpansionTile(
                            leading: Icon(
                              h.memorized ? Icons.check_circle : Icons.circle_outlined,
                              color: h.memorized ? AppColors.primary : AppColors.textMuted,
                              size: 20,
                            ),
                            title: Text(_t('qz_hadith_n').replaceAll('{n}', '${h.id}'), style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700)),
                            children: [
                              Padding(
                                padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.stretch,
                                  children: [
                                    Text(h.text, textAlign: TextAlign.right, style: const TextStyle(fontSize: 15, height: 1.8)),
                                    const SizedBox(height: 12),
                                    if (_trees[h.id] != null) ...[
                                      OutlinedButton.icon(
                                        key: ValueKey('hadith_tree_${h.id}'),
                                        onPressed: () => Navigator.push(
                                          context,
                                          MaterialPageRoute(builder: (_) => TashjeerScreen(asset: _trees[h.id]!.asset)),
                                        ),
                                        icon: const Icon(Icons.account_tree_outlined, size: 18),
                                        label: Text(_t('tsj_hadith_tree')),
                                      ),
                                      const SizedBox(height: 8),
                                      OutlinedButton.icon(
                                        key: ValueKey('hadith_mizan_${h.id}'),
                                        onPressed: () => Navigator.push(
                                          context,
                                          MaterialPageRoute(builder: (_) => MizanScreen(pinnedHadith: h.id)),
                                        ),
                                        icon: const Icon(Icons.balance_rounded, size: 18),
                                        label: Text(_t('mzn_weigh_this')),
                                      ),
                                      const SizedBox(height: 8),
                                    ],
                                    if (!h.memorized)
                                      OutlinedButton(onPressed: () => _markMemorized(h), child: Text(_t('x_memorized_it'), style: TextStyle(fontSize: 12))),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
    );
  }
}
