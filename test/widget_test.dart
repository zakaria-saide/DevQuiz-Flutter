// Smoke test of the whole app.
//
// It pumps DevQuizApp with the same providers as main(), filled
// with the seed questions, and checks that the real home screen
// (Phase 1, T-11) appears with the Dart card.

import 'package:devquiz/data/sample_questions.dart';
import 'package:devquiz/main.dart';
import 'package:devquiz/providers/history_provider.dart';
import 'package:devquiz/providers/question_provider.dart';
import 'package:devquiz/providers/quiz_session_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

/// The same provider registration as in main.dart.
Widget buildApp() {
  return MultiProvider(
    providers: [
      ChangeNotifierProvider(
        create: (_) => QuestionProvider(seed: sampleQuestions),
      ),
      ChangeNotifierProvider(create: (_) => QuizSessionProvider()),
      ChangeNotifierProvider(create: (_) => HistoryProvider()),
    ],
    child: const DevQuizApp(),
  );
}

void main() {
  testWidgets('app starts on the home screen with the Dart card', (
    tester,
  ) async {
    await tester.pumpWidget(buildApp());
    await tester.pumpAndSettle();

    expect(find.text('DevQuiz'), findsOneWidget);
    expect(find.text('Choisissez un langage'), findsOneWidget);
    expect(find.text('Dart'), findsOneWidget);
    expect(find.text('6 question(s)'), findsOneWidget);
  });

  testWidgets('the /history route opens its placeholder screen', (
    tester,
  ) async {
    await tester.pumpWidget(buildApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Historique'));
    await tester.pumpAndSettle();

    // Placeholder of Phase 0; M4 implements the real screen in T-43.
    expect(
      find.text('Historique — placeholder Phase 0 (M4, T-43)'),
      findsOneWidget,
    );
  });
}
