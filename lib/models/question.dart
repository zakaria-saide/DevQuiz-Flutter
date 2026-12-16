// A single quiz question.
//
// A Question is IMMUTABLE: once created, none of its fields can change.
// This is important because a finished QuizAttempt keeps a copy (snapshot)
// of its questions. If questions could mutate, old results would change too.
//
// Business rules enforced by the validator later (BR-01, BR-02):
// - exactly 4 options,
// - exactly 1 correct answer (correctIndex between 0 and 3).

import 'level.dart';

/// One programming question with 4 possible answers.
class Question {
  /// Unique id. Seed questions use fixed ids like "seed-dart-b-01".
  /// New questions created by the user get a generated id.
  final String id;

  /// The question text shown to the student.
  final String statement;

  /// The 4 possible answers. Stored as an unmodifiable list,
  /// so nobody can add/remove an answer after creation.
  final List<String> options;

  /// Index of the correct answer inside [options] (0, 1, 2 or 3).
  final int correctIndex;

  /// Short explanation shown on the correction screen.
  final String explanation;

  /// Programming language of the question, e.g. "Dart".
  final String language;

  /// Difficulty level of the question.
  final Level level;

  Question({
    required this.id,
    required this.statement,
    required List<String> options,
    required this.correctIndex,
    required this.explanation,
    required this.language,
    required this.level,
    // List.unmodifiable makes a copy that cannot be changed afterwards.
  }) : options = List.unmodifiable(options);

  /// Returns a copy of this question with some fields replaced.
  ///
  /// Fields that are not given keep their current value.
  /// This is the standard Dart way to "change" an immutable object.
  Question copyWith({
    String? id,
    String? statement,
    List<String>? options,
    int? correctIndex,
    String? explanation,
    String? language,
    Level? level,
  }) {
    return Question(
      id: id ?? this.id,
      statement: statement ?? this.statement,
      options: options ?? this.options,
      correctIndex: correctIndex ?? this.correctIndex,
      explanation: explanation ?? this.explanation,
      language: language ?? this.language,
      level: level ?? this.level,
    );
  }
}
