// Integrity test of the Phase 0 seed questions.
//
// Even in Phase 0, the demo data must be valid (BR-01, BR-02, BR-14):
// exactly 6 Dart/beginner questions, unique ids, 4 options each,
// and a correctIndex inside the options list.
// M2 will extend this idea in Phase 1 (T-25) with the validator.

import 'package:devquiz/data/sample_questions.dart';
import 'package:devquiz/models/level.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('sampleQuestions (Phase 0 seed)', () {
    test('contains exactly 6 Dart beginner questions', () {
      expect(sampleQuestions.length, 6);
      for (final q in sampleQuestions) {
        expect(q.language, 'Dart');
        expect(q.level, Level.beginner);
      }
    });

    test('every question has 4 options and a valid correctIndex', () {
      for (final q in sampleQuestions) {
        expect(q.options.length, 4, reason: q.id);
        expect(q.correctIndex, inInclusiveRange(0, 3), reason: q.id);
        expect(
          q.options.toSet().length,
          4,
          reason: 'duplicate option in ${q.id}',
        );
        expect(q.statement.trim(), isNotEmpty, reason: q.id);
        expect(q.explanation.trim(), isNotEmpty, reason: q.id);
      }
    });

    test('question ids are unique', () {
      final ids = [for (final q in sampleQuestions) q.id];
      expect(ids.toSet().length, ids.length);
    });
  });
}
