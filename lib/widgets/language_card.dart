// Card of one programming language on the home screen.
//
// Owner: M1 (task T-10). Presentational widget: it only displays
// [language] and [questionCount], and reports taps through [onTap].
// It never reads a provider (see AGENTS.md).

import 'package:flutter/material.dart';

/// Tappable card showing a language and its number of questions.
class LanguageCard extends StatelessWidget {
  const LanguageCard({
    super.key,
    required this.language,
    required this.questionCount,
    required this.onTap,
  });

  /// Programming language name, for example "Dart".
  final String language;

  /// Number of questions available in this language.
  final int questionCount;

  /// Called when the student taps the card.
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      // InkWell inside the Card gives the tap feedback ripple effect.
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.code,
                size: 28,
                color: Theme.of(context).colorScheme.primary,
              ),
              const SizedBox(height: 8),
              Text(
                language,
                // One line only: a very long name is cut with "...".
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 4),
              // "(s)" avoids writing two different labels for 0/1/N.
              Text(
                '$questionCount question(s)',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
