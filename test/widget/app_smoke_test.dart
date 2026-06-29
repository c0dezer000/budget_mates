import 'package:budget_mates/app/app.dart';
import 'package:budget_mates/app/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('BudgetMatesApp foundation', () {
    testWidgets('builds and renders the token-backed home', (tester) async {
      await tester.pumpWidget(const BudgetMatesApp());

      expect(find.text('Budget Mates'), findsOneWidget);
      expect(find.text('Finances are better shared'), findsOneWidget);
    });

    testWidgets('attaches AppColors theme extension (tokens available)', (
      tester,
    ) async {
      await tester.pumpWidget(const BudgetMatesApp());

      final BuildContext context = tester.element(find.text('Budget Mates'));
      final AppColors? colors = Theme.of(context).extension<AppColors>();

      expect(colors, isNotNull);
      // Light theme is the default in the test environment.
      expect(colors!.canvas, const Color(0xFFFBF8F3));
    });
  });
}
