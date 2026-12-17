// Empty state shown when a list has nothing to display (BR-11).
//
// Owner: M1 (task T-10). Presentational widget: data comes in through
// the constructor, and the optional button only calls onAction.
// This widget never reads a provider (see AGENTS.md).

import 'package:flutter/material.dart';

/// Icon + message (+ optional action button) for empty lists.
///
/// Example: on the home screen when the catalog has no question yet.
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
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 56,
              // Normal theme color, softer than the main accent color.
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
            const SizedBox(height: 16),
            Text(
              message,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            // The button appears only when BOTH values are provided.
            if (actionLabel != null && onAction != null) ...[
              const SizedBox(height: 16),
              ElevatedButton(onPressed: onAction, child: Text(actionLabel!)),
            ],
          ],
        ),
      ),
    );
  }
}
