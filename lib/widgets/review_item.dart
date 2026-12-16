// One corrected question on the review screen.
//
// PHASE 0 STUB (owner: M4, real version in task T-42).
// Presentational widget: it compares the chosen answer with the
// correct one and displays both, plus the explanation.

import 'package:flutter/material.dart';

import '../models/question.dart';

/// Shows one question, the student's answer, the correct answer
/// and the explanation.
class ReviewItem extends StatelessWidget {
  const ReviewItem({
    super.key,
    required this.question,
    required this.answer,
    required this.number,
  });

  /// The snapshot question (from the attempt, never the catalog).
  final Question question;

  /// The answers index chosen by the student (null = no answer).
  final int? answer;

  /// Question number starting at 1, for display ("Question 3").
  final int number;

  @override
  Widget build(BuildContext context) {
    final correctText = question.options[question.correctIndex];

    // The chosen text, or a dash when there is no valid answer.
    final String chosenText;
    if (answer != null && answer! >= 0 && answer! < question.options.length) {
      chosenText = question.options[answer!];
    } else {
      chosenText = '—';
    }

    final isCorrect = answer == question.correctIndex;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Question $number',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(question.statement),
            const SizedBox(height: 8),
            Text('Votre réponse : $chosenText'),
            Text('Bonne réponse : $correctText'),
            const SizedBox(height: 8),
            Text(isCorrect ? 'Correct ✓' : 'Incorrect ✗'),
            const SizedBox(height: 8),
            Text(question.explanation),
          ],
        ),
      ),
    );
  }
}
