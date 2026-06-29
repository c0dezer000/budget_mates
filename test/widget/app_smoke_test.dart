import 'package:budget_mates/app/app.dart';
import 'package:budget_mates/app/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

Widget _app() => const ProviderScope(child: BudgetMatesApp());

void main() {
  group('BudgetMatesApp foundation', () {
    testWidgets('boots into the Home shell', (tester) async {
      await tester.pumpWidget(_app());
      await tester.pumpAndSettle();

      // Home AppBar title.
      expect(find.widgetWithText(AppBar, 'Home'), findsOneWidget);
    });

    testWidgets('attaches AppColors theme extension (tokens available)', (
      tester,
    ) async {
      await tester.pumpWidget(_app());
      await tester.pumpAndSettle();

      final BuildContext context = tester.element(
        find.widgetWithText(AppBar, 'Home'),
      );
      final AppColors? colors = Theme.of(context).extension<AppColors>();

      expect(colors, isNotNull);
      expect(colors!.canvas, const Color(0xFFFBF8F3));
    });
  });
}
