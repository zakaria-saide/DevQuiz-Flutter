// DevQuiz - entry point of the app (Phase 0 skeleton, owner: M1).
//
// This file has ONE job: create the app and register the 3 providers
// once, at the top of the widget tree. Screens then read them with
// context.watch (in build) or context.read (in callbacks).
//
// Providers (see docs/CONTRACTS.md section 3):
// - QuestionProvider  (M2): the catalog of questions, seeded at startup.
// - QuizSessionProvider (M3): the quiz currently being played.
// - HistoryProvider   (M4): finished attempts, shown in the history.

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/app_routes.dart';
import 'core/app_theme.dart';
import 'data/sample_questions.dart';
import 'providers/history_provider.dart';
import 'providers/question_provider.dart';
import 'providers/quiz_session_provider.dart';

void main() {
  runApp(
    // MultiProvider registers several providers at once.
    MultiProvider(
      providers: [
        // The catalog starts with the demo seed questions.
        // Restarting the app reloads the seed (BR-13: in-memory only).
        ChangeNotifierProvider(
          create: (_) => QuestionProvider(seed: sampleQuestions),
        ),
        ChangeNotifierProvider(create: (_) => QuizSessionProvider()),
        ChangeNotifierProvider(create: (_) => HistoryProvider()),
      ],
      child: const DevQuizApp(),
    ),
  );
}

/// The root widget of the app: MaterialApp + theme + routes.
class DevQuizApp extends StatelessWidget {
  const DevQuizApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'DevQuiz',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      // Every navigation goes through AppRoutes (named routes).
      onGenerateRoute: AppRoutes.onGenerateRoute,
      initialRoute: AppRoutes.home,
    );
  }
}
