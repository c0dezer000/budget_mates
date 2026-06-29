import 'package:budget_mates/app/theme/app_radii.dart';
import 'package:budget_mates/app/theme/app_spacing.dart';
import 'package:budget_mates/app/theme/app_typography.dart';
import 'package:budget_mates/core/extensions/context_extensions.dart';
import 'package:budget_mates/shared/widgets/app_bottom_sheet.dart';
import 'package:flutter/material.dart';

/// The center "Add" action's menu (guard 04: one Add affordance, bottom sheet).
///
/// Phase 1 shell only — the options are present but not yet wired to feature
/// flows (income/expense in Phase 3, receipts in Phase 4, debt in Phase 5,
/// savings in Phase 6). Copy is household-first ("Add to household").
abstract final class AddMenuSheet {
  const AddMenuSheet._();

  static Future<void> show(BuildContext context) {
    return AppBottomSheet.show<void>(
      context: context,
      builder: (sheetContext) => const _AddMenu(),
    );
  }
}

class _AddMenu extends StatelessWidget {
  const _AddMenu();

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.only(bottom: AppSpacing.sm),
          child: Text(
            'Add to household',
            style: AppTypography.body.copyWith(
              color: colors.textPrimary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        // Highlighted entry — matches the design reference's emphasised
        // "Scan receipt" affordance.
        const _AddOption(
          icon: Icons.document_scanner_outlined,
          label: 'Scan receipt',
          highlighted: true,
        ),
        const _AddOption(icon: Icons.south_west, label: 'Add income'),
        const _AddOption(icon: Icons.north_east, label: 'Add expense'),
        const _AddOption(icon: Icons.credit_card_outlined, label: 'Add debt'),
        const _AddOption(
          icon: Icons.savings_outlined,
          label: 'Add savings goal',
        ),
      ],
    );
  }
}

class _AddOption extends StatelessWidget {
  const _AddOption({
    required this.icon,
    required this.label,
    this.highlighted = false,
  });

  final IconData icon;
  final String label;
  final bool highlighted;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final Color foreground = highlighted ? colors.primary : colors.textPrimary;
    return Material(
      color: highlighted ? colors.primaryTint : Colors.transparent,
      borderRadius: AppRadii.card,
      child: InkWell(
        borderRadius: AppRadii.card,
        // Not yet wired to feature flows (Phase 3+); closes the sheet for now.
        onTap: () => Navigator.of(context).pop(),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: AppSpacing.md,
          ),
          child: Row(
            children: <Widget>[
              Icon(icon, color: foreground, size: 22),
              const SizedBox(width: AppSpacing.md),
              Text(
                label,
                style: AppTypography.body.copyWith(color: foreground),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
