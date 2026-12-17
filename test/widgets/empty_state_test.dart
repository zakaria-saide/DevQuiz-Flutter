// Widget tests for EmptyState (T-10, owner: M1).
// Run with: flutter test test/widgets/empty_state_test.dart

import 'package:devquiz/widgets/empty_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('EmptyState', () {
    testWidgets('shows the icon and the message, without a button', (
      tester,
    ) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: EmptyState(message: 'Rien à afficher.', icon: Icons.history),
          ),
        ),
      );

      expect(find.byIcon(Icons.history), findsOneWidget);
      expect(find.text('Rien à afficher.'), findsOneWidget);
      // No action provided -> no button at all.
      expect(find.byType(ElevatedButton), findsNothing);
    });

    testWidgets('shows a button and calls onAction when tapped', (
      tester,
    ) async {
      var tapped = false;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: EmptyState(
              message: 'Liste vide.',
              icon: Icons.inbox,
              actionLabel: 'Effacer le filtre',
              onAction: () => tapped = true,
            ),
          ),
        ),
      );

      await tester.tap(find.text('Effacer le filtre'));
      await tester.pump();

      expect(tapped, isTrue);
    });
  });
}
