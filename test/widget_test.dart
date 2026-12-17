// Smoke test of the Phase 0 skeleton.
//
// The goal is small on purpose: prove that the app starts and that
// a named route opens its placeholder screen without crashing.
// Owners add their own widget tests in Phase 1 (see docs/TESTING.md).

import 'package:devquiz/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('app starts on the placeholder home screen', (tester) async {
    await tester.pumpWidget(const DevQuizApp());
    await tester.pumpAndSettle();

    expect(find.text('DevQuiz'), findsOneWidget);
    expect(find.text('Accueil — placeholder Phase 0'), findsOneWidget);
  });

  testWidgets('the /history route opens its placeholder screen', (
    tester,
  ) async {
    await tester.pumpWidget(const DevQuizApp());
    await tester.pumpAndSettle();

    // Tap the history test button of the placeholder home screen.
    await tester.tap(find.text('Historique (test route)'));
    await tester.pumpAndSettle();

    expect(find.text('Historique'), findsOneWidget);
    expect(
      find.text('Historique — placeholder Phase 0 (M4, T-43)'),
      findsOneWidget,
    );
  });
}
