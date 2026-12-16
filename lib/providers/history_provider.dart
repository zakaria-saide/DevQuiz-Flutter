// State of the finished attempts, shown in the history (owner: M4).
//
// PHASE 0 STUB (real version in task T-40, Phase 1).
// The app starts with an empty history (BR-13), and add() is a no-op
// for now, so every getter safely returns its "empty" value.

import 'package:flutter/foundation.dart';

import '../models/quiz_attempt.dart';

/// Holds the list of completed quizzes, newest first.
class HistoryProvider extends ChangeNotifier {
  final List<QuizAttempt> _attempts = [];

  /// All attempts, newest first, as an unmodifiable copy.
  List<QuizAttempt> get attempts => List.unmodifiable(_attempts);

  int get count => _attempts.length;

  /// Mean percentage over all attempts, or null when empty.
  double? get averagePercent {
    // TODO Phase 1 (M4, T-40).
    return null;
  }

  /// Best percentage over all attempts, or null when empty.
  double? get bestPercent {
    // TODO Phase 1 (M4, T-40).
    return null;
  }

  /// Saves a finished [attempt] (it becomes the newest, BR-09).
  void add(QuizAttempt attempt) {
    // TODO Phase 1 (M4, T-40): insert at the beginning, notifyListeners().
  }

  /// The attempt with this [id], or null if it does not exist.
  QuizAttempt? findById(String id) {
    for (final a in _attempts) {
      if (a.id == id) return a;
    }
    return null;
  }

  /// Attempts optionally filtered by [language].
  List<QuizAttempt> filter({String? language}) {
    if (language == null) return attempts;
    return List.unmodifiable(_attempts.where((a) => a.language == language));
  }
}
