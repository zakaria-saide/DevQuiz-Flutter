// Central navigation table of the app.
//
// Every screen change goes through a named route, so the flow is easy
// to read in one place (see docs/CONTRACTS.md section 4):
//
//   /                   -> HomeScreen            (no argument)
//   /levels             -> LevelSelectScreen     (argument: String language)
//   /quiz               -> QuizScreen            (reads the session provider)
//   /result             -> ResultScreen          (argument: String attemptId)
//   /review             -> ReviewScreen          (argument: String attemptId)
//   /history            -> HistoryScreen         (no argument)
//   /questions          -> QuestionManagement... (no argument)
//   /questions/form     -> QuestionFormScreen    (argument: String? questionId)
//
// In Phase 0 the screens are placeholders and ignore their arguments.
// Each owner reads the argument in Phase 1, in their own screen file.

import 'package:flutter/material.dart';

import '../screens/history_screen.dart';
import '../screens/home_screen.dart';
import '../screens/level_select_screen.dart';
import '../screens/question_form_screen.dart';
import '../screens/question_management_screen.dart';
import '../screens/quiz_screen.dart';
import '../screens/result_screen.dart';
import '../screens/review_screen.dart';

/// Route names + the route factory used by MaterialApp.
abstract final class AppRoutes {
  // Route names are constants: never type the strings by hand elsewhere,
  // otherwise a typo would break navigation silently.
  static const home = '/';
  static const levels = '/levels';
  static const quiz = '/quiz';
  static const result = '/result';
  static const review = '/review';
  static const history = '/history';
  static const questions = '/questions';
  static const questionForm = '/questions/form';

  /// Builds the screen for a route name.
  ///
  /// Passed to MaterialApp as `onGenerateRoute`. Unknown names fall back
  /// to the home screen, so a typo can never crash the app at startup.
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    Widget screen;

    switch (settings.name) {
      case levels:
        screen = const LevelSelectScreen();
      case quiz:
        screen = const QuizScreen();
      case result:
        screen = const ResultScreen();
      case review:
        screen = const ReviewScreen();
      case history:
        screen = const HistoryScreen();
      case questions:
        screen = const QuestionManagementScreen();
      case questionForm:
        screen = const QuestionFormScreen();
      case home:
      default:
        screen = const HomeScreen();
    }

    return MaterialPageRoute(builder: (_) => screen, settings: settings);
  }
}
