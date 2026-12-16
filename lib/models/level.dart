// The three difficulty levels of a quiz.
//
// This file is pure Dart: it must never import Flutter UI (see AGENTS.md).

/// Difficulty level of a question or of a quiz.
enum Level { beginner, intermediate, advanced }

/// French label shown in the UI for each level.
///
/// Example: `Level.beginner.label` -> "Débutant".
///
/// Code stays in English, but the user interface is in French (decision D-08).
extension LevelLabel on Level {
  String get label {
    switch (this) {
      case Level.beginner:
        return 'Débutant';
      case Level.intermediate:
        return 'Intermédiaire';
      case Level.advanced:
        return 'Avancé';
    }
  }
}
