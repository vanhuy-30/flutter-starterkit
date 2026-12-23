import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_starter_kit/core/error/error_handler.dart';
import 'package:flutter_starter_kit/core/utils/extensions.dart';
import 'package:flutter_starter_kit/features/auth/presentation/state/auth_providers.dart';
import 'package:flutter_starter_kit/shared/design_system/atoms/avatar_images/app_circular_avatar.dart';
import 'package:flutter_starter_kit/shared/design_system/molecules/app_form_field.dart';
import 'package:flutter_starter_kit/shared/design_system/organisms/app_form.dart';
import 'package:flutter_starter_kit/shared/design_system/organisms/app_page_body.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/sizes.dart';
import 'package:material_ui/material_ui.dart';

class EditProfilePage extends ConsumerStatefulWidget {
  const EditProfilePage({super.key});

  @override
  ConsumerState<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends ConsumerState<EditProfilePage> {
  late final _user = ref.read(currentUserProvider);
  late final _nameController = TextEditingController(text: _user?.name);
  late final _emailController = TextEditingController(text: _user?.email);
  String? _error;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _save(Map<String, String> data) async {
    final user = _user;
    if (user == null) return;

    setState(() => _error = null);
    try {
      await ref
          .read(authNotifierProvider.notifier)
          .updateProfile(
            user.copyWith(name: data['name']!.trim(), email: data['email']),
          );
    } catch (e) {
      if (mounted) {
        setState(() => _error = ErrorHandler.getMessageFromError(e));
      }
      return;
    }
    if (!mounted) return;
    context.showSnackBar(context.tr('profile_saved'));
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(context.tr('edit_profile'))),
      body: AppPageBody(
        children: [
          const SizedBox(height: AppSizes.md),
          Center(
            child: AppCircularAvatar(
              name: _user?.name ?? '',
              networkImageUrl: _user?.avatarUrl,
              size: 104,
              // Connect an image picker and your upload here.
              onEditPressed: () =>
                  context.showSnackBar(context.tr('feature_coming_soon')),
            ),
          ),
          const SizedBox(height: AppSizes.xl),
          AppForm(
            fields: {'name': _nameController, 'email': _emailController},
            submitButtonText: context.tr('save_changes'),
            onSubmit: _save,
            errorMessage: _error,
            children: [
              AppNameField(
                label: context.tr('full_name'),
                controller: _nameController,
              ),
              AppEmailField(
                label: context.tr('email'),
                controller: _emailController,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
