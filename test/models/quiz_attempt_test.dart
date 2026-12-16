// Unit tests for QuizAttempt.percent and QuizAttempt.questionIds (T-02).
// Run with: flutter test test/models/quiz_attempt_test.dart

import 'package:devquiz/models/level.dart';
import 'package:devquiz/models/question.dart';
import 'package:devquiz/models/quiz_attempt.dart';
import 'package:flutter_test/flutter_test.dart';

/// Builds a minimal valid question with the given id.
Question buildQuestion(String id) {
  return Question(
    id: id,
    statement: 'Statement $id',
    options: const ['A', 'B', 'C', 'D'],
    correctIndex: 0,
    explanation: 'Explanation $id',
    language: 'Dart',
    level: Level.beginner,
  );
}

void main() {
  group('QuizAttempt', () {
    test('4 correct answers out of 5 give 80 percent (BR-07 example)', () {
      final attempt = QuizAttempt(
        id: 'attempt-1',
        language: 'Dart',
        level: Level.beginner,
        questions: [for (var i = 1; i <= 5; i++) buildQuestion('q$i')],
        answers: const [0, 0, 0, 0, 1],
        date: DateTime(2026, 1, 1),
        score: 4,
      );

      expect(attempt.total, 5);
      expect(attempt.percent, 80.0);
    });

    test('percent is 0 when there are no questions (no division by zero)', () {
      final attempt = QuizAttempt(
        id: 'attempt-empty',
        language: 'Dart',
        level: Level.beginner,
        questions: const [],
        answers: const [],
        date: DateTime(2026, 1, 1),
        score: 0,
      );

      expect(attempt.total, 0);
      expect(attempt.percent, 0.0);
      expect(attempt.questionIds, isEmpty);
    });

    test('questionIds returns the snapshot ids in quiz order', () {
      final attempt = QuizAttempt(
        id: 'attempt-2',
        language: 'Dart',
        level: Level.beginner,
        questions: [buildQuestion('q2'), buildQuestion('q1')],
        answers: const [1, 0],
        date: DateTime(2026, 1, 1),
        score: 1,
      );

      expect(attempt.questionIds, ['q2', 'q1']);
    });

    test('the snapshot lists cannot be changed after creation', () {
      final attempt = QuizAttempt(
        id: 'attempt-3',
        language: 'Dart',
        level: Level.beginner,
        questions: [buildQuestion('q1')],
        answers: const [0],
        date: DateTime(2026, 1, 1),
        score: 1,
      );

      // BR-08: a finished attempt is frozen forever.
      expect(
        () => attempt.questions.add(buildQuestion('q2')),
        throwsUnsupportedError,
      );
      expect(() => attempt.answers.add(2), throwsUnsupportedError);
    });
  });
}
