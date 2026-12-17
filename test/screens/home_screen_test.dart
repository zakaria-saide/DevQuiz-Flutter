// Widget tests for the real HomeScreen (T-11, owner: M1).
// Run with: flutter test test/screens/home_screen_test.dart
//
// The tests use the REAL DevQuizApp (routes included) with a
// QuestionProvider filled with test questions. The other screens
// are still Phase 0 placeholders, but the routes must open.

import 'package:devquiz/data/sample_questions.dart';
import 'package:devquiz/main.dart';
import 'package:devquiz/models/level.dart';
import 'package:devquiz/models/question.dart';
import 'package:devquiz/providers/question_provider.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

/// Builds a minimal valid question for the tests.
Question buildQuestion(String id, String language) {
  return Question(
    id: id,
    statement: 'Question $id',
    options: const ['A', 'B', 'C', 'D'],
    correctIndex: 0,
    explanation: 'Explanation $id',
    language: language,
    level: Level.beginner,
  );
}

/// Pumps the real app with a catalog pre-filled with [seed].
Future<void> pumpHome(
  WidgetTester tester, {
  required List<Question> seed,
}) async {
  await tester.pumpWidget(
    ChangeNotifierProvider(
      create: (_) => QuestionProvider(seed: seed),
      child: const DevQuizApp(),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  group('HomeScreen', () {
    testWidgets('shows one card per language with its question count', (
      tester,
    ) async {
      // Seed in mixed order on purpose: the grid must show the
      // languages sorted A to Z, with the right count on each card.
      await pumpHome(
        tester,
        seed: [
          buildQuestion('p1', 'Python'),
          buildQuestion('d1', 'Dart'),
          buildQuestion('d2', 'Dart'),
        ],
      );

      expect(find.text('Choisissez un langage'), findsOneWidget);
      expect(find.text('Dart'), findsOneWidget);
      expect(find.text('2 question(s)'), findsOneWidget);
      expect(find.text('Python'), findsOneWidget);
      expect(find.text('1 question(s)'), findsOneWidget);
    });

    testWidgets('shows the 6 seed Dart questions by default', (tester) async {
      await pumpHome(tester, seed: sampleQuestions);

      expect(find.text('Dart'), findsOneWidget);
      expect(find.text('6 question(s)'), findsOneWidget);
    });

    testWidgets('tapping a language card opens the level screen', (
      tester,
    ) async {
      await pumpHome(tester, seed: sampleQuestions);

      await tester.tap(find.text('Dart'));
      await tester.pumpAndSettle();

      // Placeholder level screen of Phase 0 (real version: M3, T-31).
      expect(find.text('Choisir un niveau'), findsOneWidget);
    });

    testWidgets('the Historique button opens the history screen', (
      tester,
    ) async {
      await pumpHome(tester, seed: sampleQuestions);

      await tester.tap(find.text('Historique'));
      await tester.pumpAndSettle();

      expect(
        find.text('Historique — placeholder Phase 0 (M4, T-43)'),
        findsOneWidget,
      );
    });

    testWidgets('empty catalog shows the empty state with an action', (
      tester,
    ) async {
      await pumpHome(tester, seed: const []);

      // BR-11 / BR-15: no language card, but a clear message.
      expect(find.text('Dart'), findsNothing);
      expect(
        find.text(
          'Aucune question pour le moment. '
          'Ajoutez-en via la gestion des questions.',
        ),
        findsOneWidget,
      );
      expect(find.text('Ajouter ma première question'), findsOneWidget);

      // The action opens question management (placeholder for now).
      await tester.tap(find.text('Ajouter ma première question'));
      await tester.pumpAndSettle();

      expect(
        find.text('Gestion des questions — placeholder Phase 0 (M5, T-51)'),
        findsOneWidget,
      );
    });
  });
}
