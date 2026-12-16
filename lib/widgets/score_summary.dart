// Score summary shown on the result screen (for example "4/5 - 80 %").
//
// PHASE 0 STUB (owner: M4, real version in task T-41).
// Presentational widget: it only displays the given numbers.

import 'package:flutter/material.dart';

/// Displays the score as "x/y" and as a rounded percentage.
class ScoreSummary extends StatelessWidget {
  const ScoreSummary({
    super.key,
    required this.score,
    required this.total,
    required this.percent,
  });

  /// Number of correct answers.
  final int score;

  /// Total number of questions.
  final int total;

  /// Percentage between 0 and 100 (displayed rounded, BR-07).
  final double percent;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(
              '$score/$total',
              style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text('${percent.round()} %'),
          ],
        ),
      ),
    );
  }
}
