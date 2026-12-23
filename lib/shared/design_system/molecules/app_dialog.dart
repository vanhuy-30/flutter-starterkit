import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_starter_kit/shared/design_system/atoms/app_icon.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// Ready-made dialogs. Button texts are translated unless you pass your own.
class AppDialog {
  AppDialog._();

  /// Completes with true when the user confirms.
  static Future<bool> showConfirmation({
    required BuildContext context,
    required String title,
    required String message,
    String? confirmText,
    String? cancelText,
    bool isDestructive = false,
  }) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            style: TextButton.styleFrom(
              foregroundColor: context.colors.onSurfaceVariant,
            ),
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(cancelText ?? context.tr('cancel')),
          ),
          TextButton(
            style: isDestructive
                ? TextButton.styleFrom(foregroundColor: context.colors.error)
                : null,
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(confirmText ?? context.tr('confirm')),
          ),
        ],
      ),
    );
    return confirmed ?? false;
  }

  static Future<void> showInfo({
    required BuildContext context,
    required String title,
    required String message,
    String? buttonText,
  }) => _showMessage(
    context: context,
    icon: AppIcons.infoOutlined,
    color: context.colors.primary,
    title: title,
    message: message,
    buttonText: buttonText,
  );

  static Future<void> showSuccess({
    required BuildContext context,
    required String title,
    required String message,
    String? buttonText,
  }) => _showMessage(
    context: context,
    icon: AppIcons.successOutlined,
    color: context.statusColors.success,
    title: title,
    message: message,
    buttonText: buttonText,
  );

  static Future<void> showError({
    required BuildContext context,
    required String title,
    required String message,
    String? buttonText,
  }) => _showMessage(
    context: context,
    icon: AppIcons.errorOutlined,
    color: context.colors.error,
    title: title,
    message: message,
    buttonText: buttonText,
  );

  /// Blocks the screen until you close it with `Navigator.of(context).pop()`.
  static Future<void> showLoading({
    required BuildContext context,
    String? message,
  }) {
    return showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (context) => PopScope(
        canPop: false,
        child: AlertDialog(
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const CircularProgressIndicator(),
              const SizedBox(height: 16),
              Text(message ?? context.tr('loading')),
            ],
          ),
        ),
      ),
    );
  }

  static Future<void> _showMessage({
    required BuildContext context,
    required IconData icon,
    required Color color,
    required String title,
    required String message,
    required String? buttonText,
  }) {
    return showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: Row(
          children: [
            Icon(icon, color: color),
            const SizedBox(width: 8),
            Expanded(child: Text(title)),
          ],
        ),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(buttonText ?? context.tr('ok')),
          ),
        ],
      ),
    );
  }
}
