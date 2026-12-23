import 'package:flutter_starter_kit/shared/design_system/art/block_art.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/app_colors.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/app_typography.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/sizes.dart';
import 'package:material_ui/material_ui.dart';

/// Logo, title and a line of help above a sign-in form.
class AuthHeader extends StatelessWidget {
  final String title;
  final String description;
  final bool showLogo;

  const AuthHeader({
    super.key,
    required this.title,
    required this.description,
    this.showLogo = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (showLogo) ...[
          const AppLogo(size: 56),
          const SizedBox(height: AppSizes.lg),
        ],
        Text(title, style: context.text.headlineLarge),
        const SizedBox(height: AppSizes.sm),
        Text(
          description,
          style: context.text.bodyLarge.tint(context.colors.onSurfaceVariant),
        ),
        const SizedBox(height: AppSizes.lg),
      ],
    );
  }
}
