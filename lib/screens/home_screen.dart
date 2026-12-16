// Home screen: the first screen of the app.
//
// PHASE 0 PLACEHOLDER (owner: M1, real version in task T-11).
// The buttons below only prove that the routes open without crashing.
// Phase 1 will replace this body with the language grid (with counts).

import 'package:flutter/material.dart';

import '../core/app_routes.dart';

/// Placeholder home screen of the Phase 0 skeleton.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('DevQuiz')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Accueil — placeholder Phase 0',
              style: TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              // For now, "Dart" is hard-coded just to open the route.
              onPressed:
                  () => Navigator.pushNamed(
                    context,
                    AppRoutes.levels,
                    arguments: 'Dart',
                  ),
              child: const Text('Choisir un langage (test route)'),
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, AppRoutes.history),
              child: const Text('Historique (test route)'),
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed:
                  () => Navigator.pushNamed(context, AppRoutes.questions),
              child: const Text('Gérer les questions (test route)'),
            ),
          ],
        ),
      ),
    );
  }
}
