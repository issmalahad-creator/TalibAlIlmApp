import 'package:flutter/material.dart';

import '../../l10n/basic_translations.dart';
import '../../models/tashjeer.dart';
import '../../repositories/tashjeer_repository.dart';
import '../../services/language_preference_service.dart';
import '../../theme/app_theme.dart';
import '../../widgets/loading_view.dart';
import 'fiqh_tree_screen.dart';
import 'mizan_screen.dart';
import 'tashjeer_screen.dart';

/// «المشجَّرات» (TASHJEER_LIBRARY.md): the classical matns as trees, by
/// science — each built from the matn's own divisions, quoted with its page.
/// The fiqh tree of Zad al-Mustaqni' is listed here too (its own screen).
class TashjeerLibraryScreen extends StatefulWidget {
  const TashjeerLibraryScreen({super.key, this.repository});

  /// For tests.
  final TashjeerRepository? repository;

  @override
  State<TashjeerLibraryScreen> createState() => _TashjeerLibraryScreenState();
}

class _TashjeerLibraryScreenState extends State<TashjeerLibraryScreen> {
  List<TashjeerIndexEntry>? _trees;

  String get _lang => LanguagePreferenceService.currentLanguage;
  String _t(String k) => basicText(k, _lang);

  @override
  void initState() {
    super.initState();
    (widget.repository ?? TashjeerRepository()).index().then(
      (t) => mounted ? setState(() => _trees = t) : null,
      onError: (Object _) => mounted ? setState(() => _trees = const []) : null,
    );
  }

  @override
  Widget build(BuildContext context) {
    final trees = _trees;
    return Scaffold(
      appBar: AppBar(title: Text(_t('tsj_library_title'))),
      body: trees == null
          ? AppLoadingView(icon: Icons.account_tree_outlined, message: _t('tsj_loading'))
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Text(_t('tsj_intro'), style: const TextStyle(fontSize: 13.5, height: 1.7, color: AppColors.textMuted)),
                const SizedBox(height: 12),
                Card(
                  key: const ValueKey('tsj_mizan'),
                  margin: const EdgeInsets.only(bottom: 14),
                  color: AppColors.primary.withValues(alpha: 0.08),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                    leading: const Icon(Icons.balance_rounded, color: AppColors.primary),
                    title: Text(_t('mzn_title'), style: const TextStyle(fontWeight: FontWeight.w800)),
                    subtitle: Text(_t('mzn_card_subtitle'), style: const TextStyle(height: 1.5)),
                    trailing: const Icon(Icons.chevron_left_rounded),
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const MizanScreen())),
                  ),
                ),
                for (final e in trees)
                  _card(
                    key: ValueKey('tsj_tree_${e.id}'),
                    science: _t('tsj_science_${e.science}'),
                    title: e.title,
                    subtitle: '${e.author}\n${_t('tsj_nodes').replaceAll('{n}', '${e.nodes}')}',
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => TashjeerScreen(asset: e.asset))),
                  ),
                _card(
                  science: _t('tsj_science_fiqh'),
                  title: _t('feat_fiqh_tree'),
                  subtitle: _t('tsj_fiqh_subtitle'),
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const FiqhTreeScreen())),
                ),
              ],
            ),
    );
  }

  Widget _card({Key? key, required String science, required String title, required String subtitle, required VoidCallback onTap}) => Card(
    key: key,
    margin: const EdgeInsets.only(bottom: 10),
    child: ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      leading: const Icon(Icons.account_tree_rounded, color: AppColors.primary),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w800)),
      subtitle: Text('$science · $subtitle', style: const TextStyle(height: 1.5)),
      trailing: const Icon(Icons.chevron_left_rounded),
      onTap: onTap,
    ),
  );
}
