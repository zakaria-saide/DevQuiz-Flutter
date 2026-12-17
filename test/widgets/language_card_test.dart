// Widget tests for LanguageCard (T-10, owner: M1).
// Run with: flutter test test/widgets/language_card_test.dart

import 'package:devquiz/widgets/language_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('LanguageCard', () {
    testWidgets('shows the language name and the question count', (
      tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: LanguageCard(
              language: 'Python',
              questionCount: 12,
              onTap: () {},
            ),
          ),
        ),
      );

      expect(find.text('Python'), findsOneWidget);
      expect(find.text('12 question(s)'), findsOneWidget);
    });

    testWidgets('calls onTap when the card is tapped', (tester) async {
      var tapped = false;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: LanguageCard(
              language: 'Dart',
              questionCount: 6,
              onTap: () => tapped = true,
            ),
          ),
        ),
      );

      await tester.tap(find.text('Dart'));
      await tester.pump();

      expect(tapped, isTrue);
    });
  });
}
