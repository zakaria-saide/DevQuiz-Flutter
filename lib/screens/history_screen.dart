// History screen: list of finished attempts, filterable by language.
//
// PHASE 0 PLACEHOLDER (owner: M4, real version in task T-43).

import 'package:flutter/material.dart';

/// Placeholder history screen of the Phase 0 skeleton.
class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Historique')),
      body: const Center(
        child: Text(
          'Historique — placeholder Phase 0 (M4, T-43)',
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}
