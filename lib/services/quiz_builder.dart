// Picks the questions of a quiz (pure Dart, no UI).
//
// PHASE 0 STUB (owner: M2, real version in task T-22).
// Stub policy: return a safe value and never crash.
// M2 will implement the real selection in Phase 1 (BR-03, BR-04):
// - random sample of [size] questions without duplicates,
// - null when the pool has fewer than [size] questions,
// - a seeded Random in tests, so results are reproducible.

import 'dart:math';

import '../models/question.dart';

/// Builds the list of questions for one quiz.
abstract final class QuizBuilder {
  /// A quiz always has 5 questions (BR-03).
  static const int quizSize = 5;

  /// Randomly picks [size] different questions from [pool].
  /// Returns null when [pool] is too small.
  static List<Question>? build(
    List<Question> pool, {
    int size = quizSize,
    Random? random,
  }) {
    // Keep the "pool too small" rule already now: it is one simple test.
    if (pool.length < size) return null;

    // TODO Phase 1 (M2, T-22): shuffle a copy and take the first [size].
    return const [];
  }
}
