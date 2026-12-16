// A finished quiz attempt (one line in the history).
//
// IMPORTANT design choice (decision D-03): an attempt stores a SNAPSHOT,
// i.e. a copy of the questions as they were when the quiz was played.
// If the user later edits or deletes a question in the catalog, this
// attempt must NOT change. That is why we keep the questions themselves,
// and not only their ids.

import 'level.dart';
import 'question.dart';

/// Result of one completed quiz. Immutable.
class QuizAttempt {
  final String id;
  final String language;
  final Level level;

  /// Snapshot of the 5 questions that were asked, in quiz order.
  final List<Question> questions;

  /// The student's answers: one index per question.
  /// answers[i] is the index chosen for questions[i].
  final List<int> answers;

  final DateTime date;

  /// Number of correct answers (0 to 5 for a normal quiz).
  final int score;

  QuizAttempt({
    required this.id,
    required this.language,
    required this.level,
    required List<Question> questions,
    required List<int> answers,
    required this.date,
    required this.score,
  }) : questions = List.unmodifiable(questions),
       answers = List.unmodifiable(answers);

  /// Total number of questions in this attempt.
  int get total => questions.length;

  /// Score as a percentage between 0 and 100.
  ///
  /// Example: 4 correct answers out of 5 -> 80.0.
  /// Returns 0 if there are no questions (we never divide by zero).
  double get percent {
    if (total == 0) return 0;
    return score / total * 100;
  }

  /// The ids of the snapshot questions, in quiz order.
  List<String> get questionIds => [for (final q in questions) q.id];
}
