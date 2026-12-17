// State of the question catalog (owner: M2).
//
// A ChangeNotifier holds shared state. Screens listen to it:
// when notifyListeners() is called, every screen using this
// provider rebuilds automatically.
//
// PHASE 0 SKELETON:
// - reading the seed questions already works (simple loops),
// - add / update / remove are stubs (task T-23, Phase 1),
//   so nobody can break the app while the skeleton is merged.

import 'package:flutter/foundation.dart';

import '../models/level.dart';
import '../models/question.dart';
import '../models/question_draft.dart';

/// Holds all questions known by the app.
class QuestionProvider extends ChangeNotifier {
  /// Creates the provider, optionally pre-filled with [seed] questions.
  QuestionProvider({List<Question> seed = const []})
    : _questions = List.of(seed);

  // Private list: only this class can change it.
  final List<Question> _questions;

  /// All questions, as an unmodifiable copy.
  List<Question> get questions => List.unmodifiable(_questions);

  /// Distinct languages present in the catalog, sorted A to Z (BR-15).
  List<String> get languages {
    // A Set removes duplicates automatically.
    final distinct = {for (final q in _questions) q.language}.toList();
    distinct.sort();
    return List.unmodifiable(distinct);
  }

  /// Questions matching the optional language and level filters.
  List<Question> filter({String? language, Level? level}) {
    return List.unmodifiable(
      _questions.where((q) {
        // A null filter means "do not filter on this field".
        final matchesLanguage = language == null || q.language == language;
        final matchesLevel = level == null || q.level == level;
        return matchesLanguage && matchesLevel;
      }),
    );
  }

  /// The question with this [id], or null if it does not exist.
  Question? findById(String id) {
    for (final q in _questions) {
      if (q.id == id) return q;
    }
    return null;
  }

  /// Adds a question built from [draft].
  /// Returns an empty map on success, or field errors (Phase 1).
  Map<QuestionField, String> add(QuestionDraft draft) {
    // TODO Phase 1 (M2, T-23): validate, trim, create the Question,
    // add it to _questions, then call notifyListeners().
    return const {};
  }

  /// Replaces the question [id] with the content of [draft].
  /// Throws a StateError when [id] is unknown (contract rule).
  Map<QuestionField, String> update(String id, QuestionDraft draft) {
    if (findById(id) == null) {
      throw StateError('Unknown question id: $id');
    }
    // TODO Phase 1 (M2, T-23): validate, replace, notifyListeners().
    return const {};
  }

  /// Deletes the question [id]. Returns true when it existed.
  bool remove(String id) {
    // TODO Phase 1 (M2, T-23): remove from _questions, notifyListeners().
    return false;
  }
}
