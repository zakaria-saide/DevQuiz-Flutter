// Question form screen: add a question, or edit an existing one.
//
// PHASE 0 PLACEHOLDER (owner: M5, real version in task T-52).
// Route argument: String? questionId (null = add mode, read in Phase 1).

import 'package:flutter/material.dart';

/// Placeholder question-form screen of the Phase 0 skeleton.
class QuestionFormScreen extends StatelessWidget {
  const QuestionFormScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Question (ajout / édition)')),
      body: const Center(
        child: Text(
          'Formulaire question — placeholder Phase 0 (M5, T-52)',
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}
