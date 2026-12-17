// Progress header of the quiz screen: "Question n/5" + progress bar.
//
// PHASE 0 STUB (owner: M3, real version in task T-32).
// Presentational widget: it only displays the given numbers.

import 'package:flutter/material.dart';

/// Displays the current question number and the advancement bar.
class QuizProgressBar extends StatelessWidget {
  const QuizProgressBar({
    super.key,
    required this.current,
    required this.total,
    required this.answered,
  });

  /// Current question number, starting at 1.
  final int current;

  /// Total number of questions (normally 5).
  final int total;

  /// Number of already answered questions.
  final int answered;

  @override
  Widget build(BuildContext context) {
    // LinearProgressIndicator expects a value between 0 and 1.
    // Guard against total == 0 to avoid a division by zero.
    final value = total == 0 ? 0.0 : answered / total;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Question $current/$total'),
        const SizedBox(height: 8),
        LinearProgressIndicator(value: value),
      ],
    );
  }
}
