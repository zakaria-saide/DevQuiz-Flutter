// Confirmation dialog helper (delete a question, leave a quiz...).
//
// PHASE 0 SKELETON (owner: M5, polished in task T-50).
// This is a plain function, not a widget: the caller awaits the result.
// Example: `final ok = await confirmDialog(context, message: '...');`

import 'package:flutter/material.dart';

/// Shows a confirmation dialog and returns true when confirmed.
///
/// Returns false when the user cancels or closes the dialog.
Future<bool> confirmDialog(
  BuildContext context, {
  String title = 'Confirmer ?',
  String message = 'Cette action est irréversible.',
}) async {
  // showDialog returns the value passed to Navigator.pop.
  final result = await showDialog<bool>(
    context: context,
    builder:
        (dialogContext) => AlertDialog(
          title: Text(title),
          content: Text(message),
          actions: [
            TextButton(
              // Cancel: close the dialog with "false".
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text('Annuler'),
            ),
            TextButton(
              // Confirm: close the dialog with "true".
              onPressed: () => Navigator.pop(dialogContext, true),
              child: const Text('Confirmer'),
            ),
          ],
        ),
  );

  // If the dialog was dismissed without a choice, answer "false".
  return result ?? false;
}
