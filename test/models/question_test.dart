// Unit tests for the immutable Question model (T-02).
// Run with: flutter test test/models/question_test.dart

import 'package:devquiz/models/level.dart';
import 'package:devquiz/models/question.dart';
import 'package:flutter_test/flutter_test.dart';

/// Small helper so every test starts from the same valid question.
Question buildQuestion() {
  return Question(
    id: 'q1',
    statement: 'What does print() do?',
    options: const [
      'Reads input',
      'Writes output',
      'Deletes a file',
      'Stops the app',
    ],
    correctIndex: 1,
    explanation: 'print writes text to the console.',
    language: 'Dart',
    level: Level.beginner,
  );
}

void main() {
  group('Question', () {
    test('options cannot be changed after creation', () {
      final question = buildQuestion();

      // The list is unmodifiable: adding an answer must throw.
      expect(
        () => question.options.add('A fifth option'),
        throwsUnsupportedError,
      );
    });

    test('copyWith replaces only the given fields', () {
      final question = buildQuestion();

      final copy = question.copyWith(statement: 'New statement');

      expect(copy.statement, 'New statement');
      // Everything else stays the same.
      expect(copy.id, question.id);
      expect(copy.options, question.options);
      expect(copy.correctIndex, question.correctIndex);
    });

    test('the original question is unchanged by copyWith', () {
      final question = buildQuestion();

      question.copyWith(statement: 'Changed copy');

      expect(question.statement, 'What does print() do?');
    });
  });
}
