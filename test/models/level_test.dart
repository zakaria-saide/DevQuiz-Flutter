// Unit tests for the Level labels (T-02).
// Run with: flutter test test/models/level_test.dart

import 'package:devquiz/models/level.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('LevelLabel', () {
    test('beginner is shown as "Débutant" in French', () {
      expect(Level.beginner.label, 'Débutant');
    });

    test('intermediate is shown as "Intermédiaire"', () {
      expect(Level.intermediate.label, 'Intermédiaire');
    });

    test('advanced is shown as "Avancé"', () {
      expect(Level.advanced.label, 'Avancé');
    });
  });
}
