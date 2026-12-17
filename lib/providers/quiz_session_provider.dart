// State of the quiz currently being played (owner: M3).
//
// PHASE 0 STUB (real version in task T-30, Phase 1).
// The getters already describe the "no quiz" state correctly:
// empty lists, progress 0, canSubmit false. All mutating methods
// are no-ops for now, except submit() which keeps its contract:
// it throws a StateError while the quiz cannot be submitted (BR-06).

import 'package:flutter/foundation.dart';

import '../models/level.dart';
import '../models/question.dart';
import '../models/quiz_attempt.dart';

/// Holds the in-progress quiz: its questions and the student's answers.
class QuizSessionProvider extends ChangeNotifier {
  String? _language;
  Level? _level;
  List<Question> _questions = const [];
  List<int?> _answers = const [];
  int _currentIndex = 0;
  bool _isActive = false;

  String? get language => _language;
  Level? get level => _level;

  /// Snapshot of the quiz questions (empty when no quiz is running).
  List<Question> get questions => List.unmodifiable(_questions);

  /// One answer per question; null means "not answered yet".
  List<int?> get answers => List.unmodifiable(_answers);

  int get currentIndex => _currentIndex;
  bool get isActive => _isActive;

  /// How many questions have an answer.
  int get answeredCount => _answers.where((a) => a != null).length;

  /// Progress between 0 and 1 (0 when there is no quiz).
  double get progress {
    if (_questions.isEmpty) return 0;
    return answeredCount / _questions.length;
  }

  /// Numbers (1-based) of the questions still without an answer.
  List<int> get unansweredNumbers => [
    for (var i = 0; i < _answers.length; i++)
      if (_answers[i] == null) i + 1,
  ];

  /// True only when every question has an answer (BR-06).
  bool get canSubmit =>
      _isActive && _questions.isNotEmpty && unansweredNumbers.isEmpty;

  /// Starts a quiz from [pool]. Returns false when the pool is too
  /// small (fewer than 5 questions, BR-04).
  bool start({
    required String language,
    required Level level,
    required List<Question> pool,
  }) {
    // TODO Phase 1 (M3, T-30): use QuizBuilder, keep a snapshot,
    // fill _answers with nulls, set _isActive, call notifyListeners().
    return false;
  }

  /// Chooses [optionIndex] for the current question (replaces the old one).
  void answer(int optionIndex) {
    // TODO Phase 1 (M3, T-30).
  }

  /// Jumps to question [index] (0-based).
  void goTo(int index) {
    // TODO Phase 1 (M3, T-30).
  }

  /// Moves to the next question, if there is one.
  void next() {
    // TODO Phase 1 (M3, T-30).
  }

  /// Moves back to the previous question, if there is one.
  void previous() {
    // TODO Phase 1 (M3, T-30).
  }

  /// Finishes the quiz and returns the attempt to save in the history.
  /// Throws a StateError when [canSubmit] is false.
  QuizAttempt submit() {
    if (!canSubmit) {
      throw StateError('Cannot submit: some questions are unanswered.');
    }
    // TODO Phase 1 (M3, T-30): score with ScoringService, build the
    // QuizAttempt snapshot, and return it. The session is kept.
    throw StateError('Phase 0 stub: submit() is implemented in Phase 1.');
  }

  /// Clears the current quiz (used when the student leaves mid-quiz).
  void reset() {
    _language = null;
    _level = null;
    _questions = const [];
    _answers = const [];
    _currentIndex = 0;
    _isActive = false;
    notifyListeners();
  }
}
