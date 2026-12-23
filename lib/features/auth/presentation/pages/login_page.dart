import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_starter_kit/app/routes/route_paths.dart';
import 'package:flutter_starter_kit/core/utils/extensions.dart';
import 'package:flutter_starter_kit/features/auth/presentation/state/auth_providers.dart';
import 'package:flutter_starter_kit/features/auth/presentation/state/login_notifier.dart';
import 'package:flutter_starter_kit/features/auth/presentation/widgets/login_form.dart';
import 'package:flutter_starter_kit/shared/assets/icons.dart';
import 'package:flutter_starter_kit/shared/design_system/atoms/app_icon.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/app_colors.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/text_styles.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// The router opens the home page once the user is signed in.
class LoginPage extends ConsumerWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(loginNotifierProvider);
    final notifier = ref.read(loginNotifierProvider.notifier);

    return Scaffold(
      body: Column(
        children: [
          Container(
            height: context.screenHeight * 0.35,
            width: double.infinity,
            color: context.colors.primary.withValues(alpha: 0.15),
            alignment: Alignment.center,
            child: AppIcon(
              icon: imageIcon,
              color: context.colors.onSurfaceVariant,
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 10,
                children: [
                  Text(
                    context.tr('welcome'),
                    style: AppTextStyles.bold(
                      fontSize: context.responsiveFontSize(24),
                    ),
                  ),
                  LoginForm(
                    emailController: state.usernameController,
                    passwordController: state.passwordController,
                    onSubmit: notifier.login,
                    onForgotPassword: () =>
                        context.showSnackBar(context.tr('feature_coming_soon')),
                    onGoogleSignIn: notifier.loginWithGoogle,
                    onAppleSignIn: notifier.loginWithApple,
                    onFacebookSignIn: notifier.loginWithFacebook,
                    onSignUp: () {
                      // Both pages show the shared auth error.
                      ref.read(authNotifierProvider.notifier).clearError();
                      context.push(Routes.register);
                    },
                    isLoading: state.isLoading,
                    errorMessage: state.error,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
