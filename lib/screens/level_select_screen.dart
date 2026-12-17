// Level selection screen: choose Débutant / Intermédiaire / Avancé.
//
// PHASE 0 PLACEHOLDER (owner: M3, real version in task T-31).
// Route argument: String language (read later, in Phase 1).

import 'package:flutter/material.dart';

/// Placeholder level-select screen of the Phase 0 skeleton.
class LevelSelectScreen extends StatelessWidget {
  const LevelSelectScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Choisir un niveau')),
      body: const Center(
        child: Text(
          'Niveaux — placeholder Phase 0 (M3, T-31)',
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}
