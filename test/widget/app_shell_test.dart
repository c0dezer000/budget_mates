import 'package:budget_mates/app/app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

Widget _app() => const ProviderScope(child: BudgetMatesApp());

void main() {
  group('App shell navigation', () {
    testWidgets('switches branches via the bottom navigation', (tester) async {
      await tester.pumpWidget(_app());
      await tester.pumpAndSettle();

      expect(find.widgetWithText(AppBar, 'Home'), findsOneWidget);

      // Tap the "Money" bottom-nav item (label appears in the BottomAppBar).
      await tester.tap(find.text('Money'));
      await tester.pumpAndSettle();
      expect(find.widgetWithText(AppBar, 'Money'), findsOneWidget);

      await tester.tap(find.text('Savings'));
      await tester.pumpAndSettle();
      expect(find.widgetWithText(AppBar, 'Savings'), findsOneWidget);
    });

    testWidgets('center Add opens the Add-to-household sheet', (tester) async {
      await tester.pumpWidget(_app());
      await tester.pumpAndSettle();

      await tester.tap(find.byType(FloatingActionButton));
      await tester.pumpAndSettle();

      expect(find.text('Add to household'), findsOneWidget);
      expect(find.text('Scan receipt'), findsOneWidget);
    });

    testWidgets('opens Settings and exposes theme-mode options', (
      tester,
    ) async {
      await tester.pumpWidget(_app());
      await tester.pumpAndSettle();

      await tester.tap(find.byIcon(Icons.settings_outlined));
      await tester.pumpAndSettle();

      expect(find.widgetWithText(AppBar, 'Settings'), findsOneWidget);
      expect(find.text('Follow system'), findsOneWidget);
      expect(find.text('Dark'), findsOneWidget);
    });
  });
}
