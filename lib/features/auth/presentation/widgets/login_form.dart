import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_starter_kit/features/auth/presentation/widgets/social_login_widget.dart';
import 'package:flutter_starter_kit/shared/design_system/atoms/buttons/app_text_button.dart';
import 'package:flutter_starter_kit/shared/design_system/molecules/app_form_field.dart';
import 'package:flutter_starter_kit/shared/design_system/organisms/app_form.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/app_colors.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/app_typography.dart';
import 'package:material_ui/material_ui.dart';

class LoginForm extends StatelessWidget {
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final Future<void> Function() onSubmit;
  final VoidCallback onForgotPassword;
  final VoidCallback onSignUp;
  final VoidCallback onGoogleSignIn;
  final VoidCallback onFacebookSignIn;
  final VoidCallback onAppleSignIn;
  final bool isLoading;
  final String? errorMessage;

  const LoginForm({
    super.key,
    required this.emailController,
    required this.passwordController,
    required this.onSubmit,
    required this.onForgotPassword,
    required this.onSignUp,
    required this.onGoogleSignIn,
    required this.onFacebookSignIn,
    required this.onAppleSignIn,
    this.isLoading = false,
    this.errorMessage,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AppForm(
          fields: {'email': emailController, 'password': passwordController},
          submitButtonText: context.tr('login'),
          onSubmit: (_) => onSubmit(),
          errorMessage: errorMessage,
          extraWidgets: [
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: AppTextButton(
                label: context.tr('forgot_password'),
                onPressed: onForgotPassword,
              ),
            ),
          ],
          children: [
            AppEmailField(
              label: context.tr('email'),
              controller: emailController,
            ),
            AppPasswordField(
              label: context.tr('password'),
              controller: passwordController,
            ),
          ],
        ),
        const SizedBox(height: 24),
        SocialLoginWidget(
          onGoogleSignIn: onGoogleSignIn,
          onAppleSignIn: onAppleSignIn,
          onFacebookSignIn: onFacebookSignIn,
          isLoading: isLoading,
        ),
        const SizedBox(height: 16),
        Wrap(
          alignment: WrapAlignment.center,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(
              context.tr('no_account'),
              style: context.text.bodyMedium.tint(
                context.colors.onSurfaceVariant,
              ),
            ),
            AppTextButton(
              label: context.tr('register_now'),
              onPressed: onSignUp,
            ),
          ],
        ),
      ],
    );
  }
}
