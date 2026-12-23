import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_starter_kit/core/error/error_handler.dart';
import 'package:flutter_starter_kit/core/utils/extensions.dart';
import 'package:flutter_starter_kit/features/auth/presentation/state/auth_providers.dart';
import 'package:flutter_starter_kit/shared/design_system/atoms/app_checkbox.dart';
import 'package:flutter_starter_kit/shared/design_system/atoms/buttons/app_button.dart';
import 'package:flutter_starter_kit/shared/design_system/molecules/app_card.dart';
import 'package:flutter_starter_kit/shared/design_system/molecules/app_list_tile.dart';
import 'package:flutter_starter_kit/shared/design_system/organisms/app_page_body.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/app_colors.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/app_typography.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/sizes.dart';
import 'package:flutter_starter_kit/shared/design_system/widgets/common_widgets.dart';
import 'package:material_ui/material_ui.dart';

/// Says what is lost, and deletes the account once the user agrees.
class DeleteAccountPage extends ConsumerStatefulWidget {
  const DeleteAccountPage({super.key});

  @override
  ConsumerState<DeleteAccountPage> createState() => _DeleteAccountPageState();
}

class _DeleteAccountPageState extends ConsumerState<DeleteAccountPage> {
  bool _agreed = false;
  bool _isDeleting = false;
  String? _error;

  Future<void> _delete() async {
    final messenger = ScaffoldMessenger.of(context);
    final message = context.tr('account_deleted');
    setState(() {
      _isDeleting = true;
      _error = null;
    });
    try {
      // The router then opens the login page.
      await ref.read(authNotifierProvider.notifier).deleteAccount();
      messenger.showMessage(message);
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _isDeleting = false;
        _error = ErrorHandler.getMessageFromError(e);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(context.tr('delete_account'))),
      body: AppPageBody(
        children: [
          Text(
            context.tr('delete_account_title'),
            style: context.text.headlineMedium,
          ),
          const SizedBox(height: AppSizes.sm),
          Text(
            context.tr('delete_account_description'),
            style: context.text.bodyLarge.tint(context.colors.onSurfaceVariant),
          ),
          const SizedBox(height: AppSizes.lg),
          AppCard.list(
            children: [
              for (final (icon, title) in const [
                (Icons.person_outline_rounded, 'delete_account_profile'),
                (Icons.checklist_rounded, 'delete_account_tasks'),
                (
                  Icons.notifications_none_rounded,
                  'delete_account_notifications',
                ),
              ])
                AppListTile(
                  leading: AppIconBox(icon: icon, isDestructive: true),
                  title: context.tr(title),
                ),
            ],
          ),
          const SizedBox(height: AppSizes.md),
          AppCheckbox(
            value: _agreed,
            label: context.tr('delete_account_agree'),
            onChanged: _isDeleting
                ? null
                : (value) => setState(() => _agreed = value ?? false),
          ),
          const SizedBox(height: AppSizes.md),
          if (_error case final error?) ...[
            AppErrorMessage(message: error),
            const SizedBox(height: AppSizes.md),
          ],
          AppButton(
            text: context.tr('delete_account'),
            variant: AppButtonVariant.destructive,
            isDisabled: !_agreed,
            isLoading: _isDeleting,
            onPressed: _delete,
          ),
        ],
      ),
    );
  }
}
