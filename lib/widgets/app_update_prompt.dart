import 'package:flutter/material.dart';

import '../config/app_version.dart';
import '../l10n/basic_translations.dart';
import '../services/app_update_service.dart';
import '../services/language_preference_service.dart';
import '../services/platform/platform_capabilities.dart';
import '../theme/app_theme.dart';
import '../utils/open_link.dart';

/// «A new version is available»: download opens the phone or Windows link in
/// the browser; later is remembered for a few days.
Future<void> showAppUpdateDialog(BuildContext context, AppUpdate update, {AppUpdateService? service}) async {
  final lang = LanguagePreferenceService.currentLanguage;
  final notes = update.notesFor(lang);
  final download = await showDialog<bool>(
    context: context,
    builder: (c) => AlertDialog(
      icon: const Icon(Icons.system_update_alt_rounded),
      title: Text(basicText('update_available', lang)),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('${basicText('update_new_version', lang)} ${update.version}'),
            Text('${basicText('update_your_version', lang)} $kAppVersion'),
            if (notes != null && notes.trim().isNotEmpty) ...[const SizedBox(height: 10), Text(notes)],
            const SizedBox(height: 10),
            Text(basicText('update_keeps_data', lang)),
          ],
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(c, false), child: Text(basicText('update_later', lang))),
        // The theme's FilledButton is full width: give it a size here.
        FilledButton(
          style: FilledButton.styleFrom(minimumSize: const Size(0, 44)),
          onPressed: () => Navigator.pop(c, true),
          child: Text(basicText('update_download', lang)),
        ),
      ],
    ),
  );
  if (download == true) {
    if (!context.mounted) return;
    await openLink(context, AppUpdateService.downloadUrl(desktop: PlatformCapabilities.current.isDesktop));
  } else {
    await (service ?? AppUpdateService()).remindLater(update);
  }
}

/// Settings row: the running version and «check for updates».
class AppUpdateTile extends StatefulWidget {
  final AppUpdateService? service;
  const AppUpdateTile({super.key, this.service});

  @override
  State<AppUpdateTile> createState() => _AppUpdateTileState();
}

class _AppUpdateTileState extends State<AppUpdateTile> {
  bool _busy = false;

  Future<void> _check() async {
    setState(() => _busy = true);
    final service = widget.service ?? AppUpdateService();
    final (status, update) = await service.check();
    if (!mounted) return;
    setState(() => _busy = false);
    if (update != null) return showAppUpdateDialog(context, update, service: service);
    final lang = LanguagePreferenceService.currentLanguage;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(basicText(status == UpdateStatus.offline ? 'update_offline' : 'update_none', lang)),
    ));
  }

  @override
  Widget build(BuildContext context) {
    final lang = LanguagePreferenceService.currentLanguage;
    return Material(
      color: AppColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: const BorderSide(color: AppColors.divider),
      ),
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        leading: const Icon(Icons.system_update_alt_rounded),
        title: Text(basicText('update_check', lang), style: const TextStyle(fontSize: 13.5)),
        subtitle: Text('${basicText('update_your_version', lang)} $kAppVersion', style: const TextStyle(fontSize: 11, color: AppColors.textMuted)),
        trailing: _busy ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2)) : null,
        onTap: _busy ? null : _check,
      ),
    );
  }
}
