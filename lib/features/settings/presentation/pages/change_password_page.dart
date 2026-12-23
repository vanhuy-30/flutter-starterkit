import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_starter_kit/core/error/error_handler.dart';
import 'package:flutter_starter_kit/core/utils/extensions.dart';
import 'package:flutter_starter_kit/core/utils/validators.dart';
import 'package:flutter_starter_kit/features/auth/presentation/state/auth_providers.dart';
import 'package:flutter_starter_kit/shared/design_system/molecules/app_form_field.dart';
import 'package:flutter_starter_kit/shared/design_system/organisms/app_form.dart';
import 'package:flutter_starter_kit/shared/design_system/organisms/app_page_body.dart';
import 'package:material_ui/material_ui.dart';

class ChangePasswordPage extends ConsumerStatefulWidget {
  const ChangePasswordPage({super.key});

  @override
  ConsumerState<ChangePasswordPage> createState() => _ChangePasswordPageState();
}

class _ChangePasswordPageState extends ConsumerState<ChangePasswordPage> {
  final _currentController = TextEditingController();
  final _newController = TextEditingController();
  final _confirmController = TextEditingController();
  String? _error;

  @override
  void dispose() {
    _currentController.dispose();
    _newController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  Future<void> _save(Map<String, String> data) async {
    setState(() => _error = null);
    try {
      await ref
          .read(authRepositoryProvider)
          .changePassword(
            currentPassword: data['current']!,
            newPassword: data['new']!,
          );
    } catch (e) {
      if (mounted) {
        setState(() => _error = ErrorHandler.getMessageFromError(e));
      }
      return;
    }
    if (!mounted) return;
    context.showSnackBar(context.tr('password_updated'));
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(context.tr('change_password'))),
      body: AppPageBody(
        children: [
          AppForm(
            fields: {'current': _currentController, 'new': _newController},
            submitButtonText: context.tr('change_password'),
            onSubmit: _save,
            errorMessage: _error,
            children: [
              AppPasswordField(
                label: context.tr('current_password'),
                controller: _currentController,
                textInputAction: TextInputAction.next,
              ),
              AppPasswordField(
                label: context.tr('new_password'),
                hintText: context.tr('enter_new_password'),
                controller: _newController,
                textInputAction: TextInputAction.next,
                autofillHint: AutofillHints.newPassword,
              ),
              AppPasswordField(
                label: context.tr('confirm_password'),
                hintText: context.tr('enter_confirm_password'),
                controller: _confirmController,
                autofillHint: AutofillHints.newPassword,
                validator: (value) => Validators.validateConfirmPassword(
                  value,
                  password: _newController.text,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
