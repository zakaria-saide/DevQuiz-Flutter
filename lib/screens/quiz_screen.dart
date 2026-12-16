// Quiz screen: answer the 5 questions one by one.
//
// PHASE 0 PLACEHOLDER (owner: M3, real version in task T-32).
// This screen will read the QuizSessionProvider in Phase 1.

import 'package:flutter/material.dart';

/// Placeholder quiz screen of the Phase 0 skeleton.
class QuizScreen extends StatelessWidget {
  const QuizScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Quiz')),
      body: const Center(
        child: Text(
          'Quiz — placeholder Phase 0 (M3, T-32)',
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}
