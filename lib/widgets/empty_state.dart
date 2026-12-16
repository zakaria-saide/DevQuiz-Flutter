// Empty state shown when a list has nothing to display (BR-11).
//
// PHASE 0 SKELETON (owner: M1, polished in task T-10).
// Presentational widget: data comes in through the constructor,
// the optional button simply calls the given callback.

import 'package:flutter/material.dart';

/// Icon + message (+ optional action button) for empty lists.
class EmptyState extends StatelessWidget {
  const EmptyState({
    super.key,
    required this.message,
    required this.icon,
    this.actionLabel,
    this.onAction,
  });

  /// Text explaining why the list is empty.
  final String message;

  /// Decorative icon (for example Icons.history).
  final IconData icon;

  /// Label of the optional action button (for example "Effacer le filtre").
  final String? actionLabel;

  /// Called when the action button is tapped.
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 48, color: Theme.of(context).hintColor),
          const SizedBox(height: 12),
          Text(message, textAlign: TextAlign.center),
          // The button is shown only when both values are provided.
          if (actionLabel != null && onAction != null) ...[
            const SizedBox(height: 12),
            ElevatedButton(onPressed: onAction, child: Text(actionLabel!)),
          ],
        ],
      ),
    );
  }
}
