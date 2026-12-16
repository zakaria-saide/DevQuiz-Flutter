// One finished attempt in the history list.
//
// PHASE 0 STUB (owner: M4, real version in task T-43).
// Presentational widget: displays the attempt and calls onTap.

import 'package:flutter/material.dart';

import '../models/level.dart';
import '../models/quiz_attempt.dart';

/// Tappable row showing language, level, date and score of an attempt.
class AttemptTile extends StatelessWidget {
  const AttemptTile({super.key, required this.attempt, required this.onTap});

  final QuizAttempt attempt;

  /// Called when the student taps the row (opens the correction).
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        onTap: onTap,
        title: Text('${attempt.language} — ${attempt.level.label}'),
        subtitle: Text(
          '${attempt.score}/${attempt.total} • ${attempt.percent.round()} % • '
          '${attempt.date.day}/${attempt.date.month}/${attempt.date.year}',
        ),
        trailing: const Icon(Icons.chevron_right),
      ),
    );
  }
}
