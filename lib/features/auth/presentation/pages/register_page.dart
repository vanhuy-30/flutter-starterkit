import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_starter_kit/features/auth/domain/models/register_request.dart';
import 'package:flutter_starter_kit/features/auth/presentation/state/auth_providers.dart';
import 'package:flutter_starter_kit/features/auth/presentation/widgets/auth_header.dart';
import 'package:flutter_starter_kit/features/auth/presentation/widgets/register_form.dart';
import 'package:flutter_starter_kit/shared/design_system/organisms/app_page_body.dart';
import 'package:material_ui/material_ui.dart';

/// The router opens the home page once the user is signed in.
class RegisterPage extends ConsumerWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final error = ref.watch(authNotifierProvider.select((auth) => auth.error));

    return Scaffold(
      appBar: AppBar(),
      body: AppPageBody(
        children: [
          AuthHeader(
            title: context.tr('register_title'),
            description: context.tr('register_description'),
          ),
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
    );
  }
}
