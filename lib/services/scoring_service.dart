// Scoring rules (pure Dart, no UI).
//
// PHASE 0 STUB (owner: M2, real version in task T-20).
// Stub policy: return a safe value (here 0 / false) and never crash.
// M2 will implement the real rules in Phase 1:
// - 1 point per correct answer, 0 otherwise (BR-07),
// - percent = score / total * 100, and 0 when total is 0.

import '../models/question.dart';

/// Computes scores. All methods are static: no object needed.
abstract final class ScoringService {
  /// True when [answer] is the correct answer of [question].
  static bool isCorrect(Question question, int? answer) {
    // TODO Phase 1 (M2, T-20): compare answer with question.correctIndex.
    return false;
  }

  /// Total points for a list of questions and the student's answers.
  /// A null answer (unanswered) gives 0 point.
  static int score(List<Question> questions, List<int?> answers) {
    // TODO Phase 1 (M2, T-20): count the correct answers.
    return 0;
  }

  /// Converts a score to a percentage (0 when total is 0).
  static double percent(int score, int total) {
    // TODO Phase 1 (M2, T-20): return score / total * 100.
    return 0;
  }
}
