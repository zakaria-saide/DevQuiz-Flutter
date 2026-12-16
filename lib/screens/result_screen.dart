// Result screen: score (x/5), percentage and disclaimer (BR-12).
//
// PHASE 0 PLACEHOLDER (owner: M4, real version in task T-41).
// Route argument: String attemptId (read later, in Phase 1).

import 'package:flutter/material.dart';

/// Placeholder result screen of the Phase 0 skeleton.
class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Résultat')),
      body: const Center(
        child: Text(
          'Résultat — placeholder Phase 0 (M4, T-41)',
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}
