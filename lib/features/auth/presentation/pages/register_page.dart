import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_starter_kit/core/utils/extensions.dart';
import 'package:flutter_starter_kit/features/auth/domain/models/register_request.dart';
import 'package:flutter_starter_kit/features/auth/presentation/state/auth_providers.dart';
import 'package:flutter_starter_kit/features/auth/presentation/widgets/register_form.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/text_styles.dart';
import 'package:material_ui/material_ui.dart';

/// The router opens the home page once the user is signed in.
class RegisterPage extends ConsumerWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final error = ref.watch(authNotifierProvider.select((auth) => auth.error));

    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(24, 4, 24, 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.tr('register'),
              style: AppTextStyles.bold(
                fontSize: context.responsiveFontSize(24),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              context.tr('register_description'),
              style: AppTextStyles.secondary(
                context,
                fontSize: context.responsiveFontSize(14),
              ),
            ),
            const SizedBox(height: 16),
            RegisterForm(
              onSubmit: (data) => ref
                  .read(authNotifierProvider.notifier)
                  .register(
                    RegisterRequest(
                      name: data['name']!,
                      email: data['email']!,
                      password: data['password']!,
                      confirmPassword: data['confirmPassword']!,
                    ),
                  ),
              errorMessage: error,
            ),
          ],
        ),
      ),
    );
  }
}
