import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_starter_kit/app/routes/route_paths.dart';
import 'package:flutter_starter_kit/features/auth/presentation/state/auth_providers.dart';
import 'package:flutter_starter_kit/features/auth/presentation/state/login_notifier.dart';
import 'package:flutter_starter_kit/features/auth/presentation/widgets/auth_header.dart';
import 'package:flutter_starter_kit/features/auth/presentation/widgets/login_form.dart';
import 'package:flutter_starter_kit/shared/design_system/organisms/app_page_body.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/sizes.dart';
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
      body: AppPageBody(
        padding: const EdgeInsets.fromLTRB(
          AppSizes.page,
          48,
          AppSizes.page,
          AppSizes.lg,
        ),
        children: [
          AuthHeader(
            showLogo: true,
            title: context.tr('login_title'),
            description: context.tr('login_description'),
          ),
          LoginForm(
            emailController: state.usernameController,
            passwordController: state.passwordController,
            onSubmit: notifier.login,
            onForgotPassword: () => context.push(Routes.forgotPassword),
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
    );
  }
}
