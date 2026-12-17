// Validation of a question draft (pure Dart, no UI).
//
// PHASE 0 STUB (owner: M2, real version in task T-21).
// Stub policy: return an empty map, which means "no error" (valid).
// M2 will implement the real constraints in Phase 1 (BR-01, BR-02):
// non-empty fields, maximum lengths, exactly 4 different options,
// correctIndex between 0 and 3.

import '../models/question_draft.dart';

/// Checks user input before it becomes a real Question.
abstract final class QuestionValidator {
  /// Returns a map field -> error message (in French for the UI).
  /// An empty map means the draft is valid.
  static Map<QuestionField, String> validate(QuestionDraft draft) {
    // TODO Phase 1 (M2, T-21): check every field constraint of BR-02.
    return const {};
  }
}
