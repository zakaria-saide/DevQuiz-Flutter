// A draft is the raw input typed by the user in the question form.
//
// A draft is NOT a Question yet, because the user may have typed invalid
// data (empty fields, duplicate options, no correct answer selected...).
// The QuestionValidator (owner: M2) checks a draft and returns a map of
// field -> error message. Only a valid draft becomes a real Question.

import 'level.dart';
import 'question.dart';

/// Name of each form field.
///
/// The validator returns errors keyed by this enum, so the form screen
/// knows exactly which text field should show which error message.
enum QuestionField { statement, options, correctIndex, explanation, language }

/// Raw form data for creating or editing a question.
class QuestionDraft {
  final String statement;
  final List<String> options;

  /// Nullable on purpose: in the form, the user may forget to select
  /// the correct answer. The validator will report that mistake.
  final int? correctIndex;

  final String explanation;
  final String language;
  final Level level;

  const QuestionDraft({
    required this.statement,
    required this.options,
    required this.correctIndex,
    required this.explanation,
    required this.language,
    required this.level,
  });

  /// Builds a draft from an existing question.
  ///
  /// Used when the user taps "edit": the form fields are pre-filled
  /// with the current values of the question.
  factory QuestionDraft.fromQuestion(Question q) {
    return QuestionDraft(
      statement: q.statement,
      // A copy, so editing the draft list cannot change the question.
      options: List.of(q.options),
      correctIndex: q.correctIndex,
      explanation: q.explanation,
      language: q.language,
      level: q.level,
    );
  }
}
