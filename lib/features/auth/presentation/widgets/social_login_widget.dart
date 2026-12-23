import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_starter_kit/core/utils/extensions.dart';
import 'package:flutter_starter_kit/shared/assets/icons.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/app_colors.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/text_styles.dart';
import 'package:material_ui/material_ui.dart';

/// Google, Apple and Facebook buttons, in the colors of those brands.
class SocialLoginWidget extends StatelessWidget {
  final VoidCallback onGoogleSignIn;
  final VoidCallback onAppleSignIn;
  final VoidCallback onFacebookSignIn;
  final bool isLoading;

  const SocialLoginWidget({
    super.key,
    required this.onGoogleSignIn,
    required this.onAppleSignIn,
    required this.onFacebookSignIn,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    // Apple asks for a white button on dark backgrounds.
    final isDark = context.isDarkMode;

    return Column(
      children: [
        Row(
          spacing: 16,
          children: [
            const Expanded(child: Divider()),
            Text(
              context.tr('or_continue_with'),
              style: AppTextStyles.secondary(context, fontSize: 14),
            ),
            const Expanded(child: Divider()),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _SocialButton(
              label: 'Google',
              icon: googleIcon,
              backgroundColor: Colors.white,
              borderColor: context.colors.outlineVariant,
              onTap: isLoading ? null : onGoogleSignIn,
            ),
            _SocialButton(
              label: 'Apple',
              icon: appleIcon,
              iconColor: isDark ? Colors.black : Colors.white,
              backgroundColor: isDark ? Colors.white : Colors.black,
              onTap: isLoading ? null : onAppleSignIn,
            ),
            _SocialButton(
              label: 'Facebook',
              icon: facebookIcon,
              iconColor: Colors.white,
              backgroundColor: const Color(0xFF1877F2),
              onTap: isLoading ? null : onFacebookSignIn,
            ),
          ],
        ),
      ],
    );
  }
}

class _SocialButton extends StatelessWidget {
  final String label;
  final String icon;
  final Color? iconColor;
  final Color backgroundColor;
  final Color? borderColor;
  final VoidCallback? onTap;

  const _SocialButton({
    required this.label,
    required this.icon,
    this.iconColor,
    required this.backgroundColor,
    this.borderColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onTap,
      tooltip: label,
      iconSize: 36,
      padding: const EdgeInsets.all(6),
      icon: Container(
        width: 36,
        height: 36,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: backgroundColor,
          shape: BoxShape.circle,
          border: borderColor == null ? null : Border.all(color: borderColor!),
        ),
        child: Image.asset(icon, width: 14, height: 14, color: iconColor),
      ),
    );
  }
}
