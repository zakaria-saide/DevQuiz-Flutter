// Review (correction) screen: chosen answer, correct answer, explanation.
//
// PHASE 0 PLACEHOLDER (owner: M4, real version in task T-42).
// Route argument: String attemptId (read later, in Phase 1).

import 'package:flutter/material.dart';

/// Placeholder review screen of the Phase 0 skeleton.
class ReviewScreen extends StatelessWidget {
  const ReviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Correction')),
      body: const Center(
        child: Text(
          'Correction — placeholder Phase 0 (M4, T-42)',
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}
