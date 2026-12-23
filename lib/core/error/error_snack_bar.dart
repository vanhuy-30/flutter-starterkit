import 'package:flutter_starter_kit/core/error/error_handler.dart';
import 'package:flutter_starter_kit/core/utils/extensions.dart';
import 'package:material_ui/material_ui.dart';

/// Runs an action that has no page of its own to show an error on:
/// `showErrorOf(context, () => notifier.toggle(task))`.
///
/// Returns whether it succeeded. The message also shows when the user has left
/// the page in the meantime.
Future<bool> showErrorOf(
  BuildContext context,
  Future<void> Function() action,
) async {
  final messenger = ScaffoldMessenger.of(context);
  try {
    await action();
    return true;
  } catch (e) {
    if (messenger.mounted) {
      messenger.showMessage(ErrorHandler.getMessageFromError(e));
    }
    return false;
  }
}
