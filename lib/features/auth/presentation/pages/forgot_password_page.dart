import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_starter_kit/core/error/error_handler.dart';
import 'package:flutter_starter_kit/core/utils/extensions.dart';
import 'package:flutter_starter_kit/features/auth/presentation/state/auth_providers.dart';
import 'package:flutter_starter_kit/features/auth/presentation/widgets/auth_header.dart';
import 'package:flutter_starter_kit/shared/design_system/atoms/buttons/app_text_button.dart';
import 'package:flutter_starter_kit/shared/design_system/atoms/otp_input_widget.dart';
import 'package:flutter_starter_kit/shared/design_system/molecules/app_form_field.dart';
import 'package:flutter_starter_kit/shared/design_system/organisms/app_form.dart';
import 'package:flutter_starter_kit/shared/design_system/organisms/app_page_body.dart';
import 'package:material_ui/material_ui.dart';

/// Sends a code to the user's email, then asks for it and a new password.
class ForgotPasswordPage extends ConsumerStatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  ConsumerState<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends ConsumerState<ForgotPasswordPage> {
  static const _codeLength = 6;

  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  String _code = '';
  bool _codeSent = false;
  String? _error;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  /// Returns whether [request] succeeded. If not, the page shows why.
  Future<bool> _run(Future<void> Function() request) async {
    setState(() => _error = null);
    try {
      await request();
      return true;
    } catch (e) {
      if (mounted) {
        setState(() => _error = ErrorHandler.getMessageFromError(e));
      }
      return false;
    }
  }

  Future<void> _sendCode() async {
    final sent = await _run(
      () => ref
          .read(authRepositoryProvider)
          .requestPasswordReset(_emailController.text),
    );
    if (!sent || !mounted) return;
    if (_codeSent) context.showSnackBar(context.tr('code_sent_again'));
    setState(() => _codeSent = true);
  }

  Future<void> _resetPassword() async {
    final changed = await _run(
      () => ref
          .read(authRepositoryProvider)
          .resetPassword(
            email: _emailController.text,
            code: _code,
            newPassword: _passwordController.text,
          ),
    );
    if (!changed || !mounted) return;
    context.showSnackBar(context.tr('password_changed'));
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: AppPageBody(
        children: _codeSent ? _buildResetStep() : _buildEmailStep(),
      ),
    );
  }

  List<Widget> _buildEmailStep() => [
    AuthHeader(
      title: context.tr('forgot_password'),
      description: context.tr('forgot_password_description'),
    ),
    AppForm(
      key: const ValueKey('email'),
      fields: {'email': _emailController},
      submitButtonText: context.tr('send_code'),
      onSubmit: (_) => _sendCode(),
      errorMessage: _error,
      children: [
        AppEmailField(label: context.tr('email'), controller: _emailController),
      ],
    ),
  ];

  List<Widget> _buildResetStep() => [
    AuthHeader(
      title: context.tr('enter_code'),
      description: context.tr(
        'enter_code_description',
        args: [_emailController.text],
      ),
    ),
    AppForm(
      key: const ValueKey('reset'),
      fields: {'password': _passwordController},
      submitButtonText: context.tr('change_password'),
      onSubmit: (_) => _resetPassword(),
      errorMessage: _error,
      extraWidgets: [
        AppTextButton(label: context.tr('resend_code'), onPressed: _sendCode),
      ],
      children: [
        OTPInputWidget(
          length: _codeLength,
          onChanged: (code) => _code = code,
          validator: (code) => code?.length == _codeLength
              ? null
              : context.tr('code_required', args: ['$_codeLength']),
        ),
        AppPasswordField(
          label: context.tr('new_password'),
          controller: _passwordController,
          autofillHint: AutofillHints.newPassword,
        ),
      ],
    ),
  ];
}
