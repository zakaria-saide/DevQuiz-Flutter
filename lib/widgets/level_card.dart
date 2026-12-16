// Card of one difficulty level, on the level-select screen.
//
// PHASE 0 STUB (owner: M3, real version in task T-31).
// Presentational widget: it only displays data and calls onTap.

import 'package:flutter/material.dart';

import '../models/level.dart';

/// Tappable card showing a level and how many questions are available.
class LevelCard extends StatelessWidget {
  const LevelCard({
    super.key,
    required this.level,
    required this.availableCount,
    required this.onTap,
  });

  final Level level;

  /// Number of questions available for this level.
  /// The screen disables the tap when there are fewer than 5 (BR-04).
  final int availableCount;

  /// Called when the student taps the card.
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                level.label,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text('$availableCount question(s) disponible(s)'),
            ],
          ),
        ),
      ),
    );
  }
}
