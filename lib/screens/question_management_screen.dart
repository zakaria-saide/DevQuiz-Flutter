// Question management screen: list, filter, edit and delete questions.
//
// PHASE 0 PLACEHOLDER (owner: M5, real version in task T-51).

import 'package:flutter/material.dart';

/// Placeholder question-management screen of the Phase 0 skeleton.
class QuestionManagementScreen extends StatelessWidget {
  const QuestionManagementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Gérer les questions')),
      body: const Center(
        child: Text(
          'Gestion des questions — placeholder Phase 0 (M5, T-51)',
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}
