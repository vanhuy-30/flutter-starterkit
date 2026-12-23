import 'package:flutter_starter_kit/shared/assets/images.dart';
import 'package:flutter_starter_kit/shared/design_system/atoms/app_text.dart';
import 'package:flutter_starter_kit/shared/design_system/atoms/avatar_images/app_circular_avatar.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/app_colors.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/text_styles.dart';
import 'package:material_ui/material_ui.dart';

/// Picture, name and email of the user.
class SettingsAvatar extends StatelessWidget {
  final String name;
  final String email;
  final String? avatarUrl;
  final VoidCallback? onEditPressed;

  const SettingsAvatar({
    super.key,
    required this.name,
    required this.email,
    this.avatarUrl,
    this.onEditPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AppCircularAvatar(
          assetImagePath: avatarImg,
          networkImageUrl: avatarUrl,
          name: name,
          size: 120,
          onEditPressed: onEditPressed,
        ),
        const SizedBox(height: 12),
        AppText(name, style: AppTextStyles.bold()),
        const SizedBox(height: 4),
        AppText(
          email,
          style: AppTextStyles.normal(color: context.colors.onSurfaceVariant),
        ),
      ],
    );
  }
}
