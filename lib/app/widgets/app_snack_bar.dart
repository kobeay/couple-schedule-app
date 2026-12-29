import 'package:couple_schedule_app/app/theme/app_colors.dart';
import 'package:flutter/material.dart';

enum SnackBarType { success, error, info }

abstract final class AppSnackBar {
  static void success(BuildContext context, String message) {
    _show(context, message, SnackBarType.success);
  }

  static void error(BuildContext context, String message) {
    _show(context, message, SnackBarType.error);
  }

  static void info(
    BuildContext context,
    String message, {
    SnackBarAction? action,
  }) {
    _show(context, message, SnackBarType.info, action: action);
  }

  static void _show(
    BuildContext context,
    String message,
    SnackBarType type, {
    SnackBarAction? action,
  }) {
    final messenger = ScaffoldMessenger.of(context);

    final Color backgroundColor;
    final Color borderColor;
    final Color iconColor;
    final IconData icon;
    final Duration duration;

    switch (type) {
      case SnackBarType.success:
        backgroundColor = AppColors.primaryContainer;
        borderColor = AppColors.primaryContainerOutline;
        iconColor = AppColors.primary;
        icon = Icons.check_circle_outline_rounded;
        duration = const Duration(seconds: 3);

      case SnackBarType.error:
        backgroundColor = AppColors.destructiveContainer;
        borderColor = AppColors.destructiveOutline;
        iconColor = AppColors.destructive;
        icon = Icons.cancel_outlined;
        duration = const Duration(seconds: 3);

      case SnackBarType.info:
        backgroundColor = AppColors.infoContainer;
        borderColor = AppColors.infoOutline;
        iconColor = AppColors.info;
        icon = Icons.info_outline_rounded;
        duration = const Duration(seconds: 3);
    }

    messenger.clearSnackBars();

    messenger.showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: backgroundColor.withValues(alpha: 0.90),
        duration: duration,
        elevation: 0,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        margin: const EdgeInsets.fromLTRB(20, 0, 20, 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(color: borderColor, width: 1),
        ),
        action: action,
        content: Row(
          children: [
            Icon(icon, color: iconColor, size: 22),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                message,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
