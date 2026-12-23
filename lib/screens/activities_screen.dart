import 'package:flutter/material.dart';
import '../l10n/basic_translations.dart';
import '../models/activity_entry.dart';
import '../repositories/activity_repository.dart';
import '../services/language_preference_service.dart';
import '../theme/app_theme.dart';
import '../utils/month.dart';
import '../widgets/category_pill.dart';
import '../widgets/delete_confirm.dart';
import 'add_activity_screen.dart';
import '../widgets/loading_view.dart';
import '../widgets/feedback/empty_state.dart';

class ActivitiesScreen extends StatefulWidget {
  const ActivitiesScreen({super.key});

  @override
  State<ActivitiesScreen> createState() => _ActivitiesScreenState();
}

class _ActivitiesScreenState extends State<ActivitiesScreen> {
  final _repo = ActivityRepository();
  List<ActivityEntry> _entries = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => _loading = true);
    final entries = await _repo.forMonth(currentMonth());
    if (!mounted) return;
    setState(() {
      _entries = entries;
      _loading = false;
    });
  }

  /// The swipe hides the row at once; it is deleted only if «تراجع» isn't
  /// pressed (FIX_PLAN STR-P6: one stray swipe, or a touch-pad drag on
  /// Windows, used to lose the activity for good).
  Future<void> _delete(ActivityEntry entry) async {
    setState(() => _entries = _entries.where((x) => x.id != entry.id).toList());
    final lang = LanguagePreferenceService.currentLanguage;
    final delete = await showUndoSnackBar(context, message: basicText('activity_deleted_undo', lang));
    if (delete) await _repo.delete(entry.id!);
    if (mounted) _load();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<String>(
      valueListenable: LanguagePreferenceService.languageNotifier,
      builder: (context, lang, _) => Scaffold(
      appBar: AppBar(title: Text('${basicText('activities_title_word', lang)} ${monthLabel(currentMonth())}')),
      body: _loading
          ? AppLoadingView(icon: Icons.hourglass_empty_rounded, message: basicText('loading_progress', lang))
          : _entries.isEmpty
              ? EmptyState(
                  icon: Icons.checklist_rounded,
                  message: basicText('no_activities_yet', lang),
                  actionLabel: basicText('add_activity_title', lang),
                  onAction: () async {
                    final added = await Navigator.push<bool>(context, MaterialPageRoute(builder: (_) => const AddActivityScreen()));
                    if (added == true) _load();
                  },
                )
              : ListView.builder(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 90),
                  itemCount: _entries.length,
                  itemBuilder: (context, i) {
                    final e = _entries[i];
                    return Dismissible(
                      key: ValueKey(e.id),
                      direction: DismissDirection.endToStart,
                      background: Container(
                        margin: const EdgeInsets.only(bottom: 10),
                        decoration: BoxDecoration(color: Colors.red.shade400, borderRadius: BorderRadius.circular(18)),
                        alignment: Alignment.centerLeft,
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: const Icon(Icons.delete, color: Colors.white),
                      ),
                      onDismissed: (_) => _delete(e),
                      child: Card(
                        margin: const EdgeInsets.only(bottom: 10),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(18),
                          onTap: () async {
                            final changed = await Navigator.push<bool>(context,
                                MaterialPageRoute(builder: (_) => AddActivityScreen(existing: e)));
                            if (changed == true) _load();
                          },
                          child: Padding(
                            padding: const EdgeInsets.all(14),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(e.title,
                                          maxLines: 1, overflow: TextOverflow.ellipsis,
                                          style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.textDark)),
                                      const SizedBox(height: 4),
                                      Text(
                                        '${e.date}${e.beneficiaries != null ? ' · ${basicText('beneficiaries_label', lang)}: ${e.beneficiaries}' : ''}',
                                        style: const TextStyle(fontSize: 12, color: AppColors.textMuted),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 8),
                                CategoryPill(category: e.category),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          final added = await Navigator.push<bool>(
              context, MaterialPageRoute(builder: (_) => const AddActivityScreen()));
          if (added == true) _load();
        },
        icon: const Icon(Icons.add),
        label: Text(basicText('add_activity_title', lang)),
      ),
      ),
    );
  }
}
