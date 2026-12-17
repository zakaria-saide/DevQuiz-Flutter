// Card of one programming language on the home screen.
//
// PHASE 0 SKELETON (owner: M1, polished in task T-10).
// Presentational widget: it only displays data and calls onTap.

import 'package:flutter/material.dart';

/// Tappable card showing a language and its number of questions.
class LanguageCard extends StatelessWidget {
  const LanguageCard({
    super.key,
    required this.language,
    required this.questionCount,
    required this.onTap,
  });

  final String language;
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
              Text(
                language,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text('$questionCount question(s)'),
            ],
          ),
        ),
      ),
    );
  }
}
