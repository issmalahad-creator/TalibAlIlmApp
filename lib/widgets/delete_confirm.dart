import 'package:flutter/material.dart';

import '../l10n/basic_translations.dart';
import '../services/language_preference_service.dart';

/// One confirm-and-undo pattern for deletes (FIX_PLAN step 4: notebook
/// entries, students and their fields vanished on one tap or swipe, and on
/// Windows one stray mouse drag).
///
/// Small, recoverable things (a notebook entry, a field) use
/// [showUndoSnackBar]: hide the row at once, then delete only once the
/// SnackBar closes without «تراجع». Things that take other data with them
/// (a student and all their notes) use [confirmDeleteDialog] first.

/// Shows [message] with «تراجع». Completes with `true` when the SnackBar
/// closes without Undo (the caller should now really delete), `false` when
/// Undo was pressed. `persist: false` because from Flutter 3.29 a SnackBar
/// with an action stays up until dismissed, which would hold the delete
/// forever.
Future<bool> showUndoSnackBar(
  BuildContext context, {
  required String message,
  Duration duration = const Duration(seconds: 5),
}) async {
  final lang = LanguagePreferenceService.currentLanguage;
  final messenger = ScaffoldMessenger.of(context);
  // Closing an earlier undo SnackBar (reason: hide) lets its delete go ahead.
  messenger.hideCurrentSnackBar();
  final reason = await messenger
      .showSnackBar(SnackBar(
        duration: duration,
        persist: false,
        content: Text(message),
        action: SnackBarAction(label: basicText('undo_action', lang), onPressed: () {}),
      ))
      .closed;
  return reason != SnackBarClosedReason.action;
}

/// A plain «حذف / إلغاء» dialog. Completes with `true` only when the user
/// pressed Delete; dismissing the dialog counts as No.
Future<bool> confirmDeleteDialog(
  BuildContext context, {
  required String title,
  required String body,
}) async {
  final lang = LanguagePreferenceService.currentLanguage;
  final ok = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(title),
      content: Text(body),
      actions: [
        TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(basicText('cancel_action', lang))),
        FilledButton(
          style: FilledButton.styleFrom(backgroundColor: Colors.red.shade600),
          onPressed: () => Navigator.pop(ctx, true),
          child: Text(basicText('delete_action', lang)),
        ),
      ],
    ),
  );
  return ok == true;
}
