import 'package:budget_mates/app/theme/app_radii.dart';
import 'package:budget_mates/app/theme/app_spacing.dart';
import 'package:budget_mates/core/extensions/context_extensions.dart';
import 'package:flutter/material.dart';

/// The single owner of modal bottom sheets (guard 18). Add flows use bottom
/// sheets (guard 04). Token-styled: sheet-top radius, surface fill, drag handle,
/// SafeArea + keyboard-safe padding. The sheet transition uses Flutter's native
/// modal animation, which respects reduced motion.
abstract final class AppBottomSheet {
  const AppBottomSheet._();

  static Future<T?> show<T>({
    required BuildContext context,
    required WidgetBuilder builder,
    bool isScrollControlled = true,
  }) {
    final colors = context.colors;
    return showModalBottomSheet<T>(
      context: context,
      isScrollControlled: isScrollControlled,
      backgroundColor: colors.surface,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(borderRadius: AppRadii.sheetTop),
      builder: (sheetContext) {
        final viewInsets = MediaQuery.viewInsetsOf(sheetContext).bottom;
        return SafeArea(
          child: Padding(
            padding: EdgeInsets.only(
              left: AppSpacing.lg,
              right: AppSpacing.lg,
              bottom: AppSpacing.lg + viewInsets,
            ),
            child: builder(sheetContext),
          ),
        );
      },
    );
  }
}
