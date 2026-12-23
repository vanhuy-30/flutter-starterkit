import 'package:material_ui/material_ui.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/app_colors.dart';

class AppIcons {
  // Navigation Icons
  static const IconData home = Icons.home_rounded;
  static const IconData homeOutlined = Icons.home_outlined;
  static const IconData profile = Icons.person_rounded;
  static const IconData profileOutlined = Icons.person_outline;
  static const IconData settings = Icons.settings_rounded;
  static const IconData settingsOutlined = Icons.settings_outlined;
  static const IconData notifications = Icons.notifications_rounded;
  static const IconData notificationsOutlined = Icons.notifications_outlined;
  static const IconData search = Icons.search_rounded;
  static const IconData searchOutlined = Icons.search_outlined;

  // Action Icons
  static const IconData add = Icons.add_rounded;
  static const IconData addCircle = Icons.add_circle_rounded;
  static const IconData edit = Icons.edit_rounded;
  static const IconData editOutlined = Icons.edit_outlined;
  static const IconData delete = Icons.delete_rounded;
  static const IconData deleteOutlined = Icons.delete_outline;
  static const IconData close = Icons.close_rounded;
  static const IconData back = Icons.arrow_back_rounded;
  static const IconData forward = Icons.arrow_forward_rounded;
  static const IconData forwardIos = Icons.arrow_forward_ios_rounded;
  static const IconData check = Icons.check_rounded;
  static const IconData checkCircle = Icons.check_circle_rounded;
  static const IconData checkCircleOutlined = Icons.check_circle_outline;
  static const IconData cancel = Icons.cancel_rounded;
  static const IconData clear = Icons.clear_rounded;

  // Status Icons
  static const IconData info = Icons.info_rounded;
  static const IconData infoOutlined = Icons.info_outline;
  static const IconData warning = Icons.warning_rounded;
  static const IconData warningOutlined = Icons.warning_amber_outlined;
  static const IconData error = Icons.error_rounded;
  static const IconData errorOutlined = Icons.error_outline;
  static const IconData success = Icons.check_circle_rounded;
  static const IconData successOutlined = Icons.check_circle_outline;

  // Communication Icons
  static const IconData email = Icons.email_rounded;
  static const IconData emailOutlined = Icons.email_outlined;
  static const IconData phone = Icons.phone_rounded;
  static const IconData phoneOutlined = Icons.phone_outlined;
  static const IconData message = Icons.message_rounded;
  static const IconData messageOutlined = Icons.message_outlined;

  // UI Icons
  static const IconData menu = Icons.menu_rounded;
  static const IconData moreVert = Icons.more_vert_rounded;
  static const IconData moreHoriz = Icons.more_horiz_rounded;
  static const IconData filter = Icons.filter_list_rounded;
  static const IconData tune = Icons.tune_rounded;
  static const IconData refresh = Icons.refresh_rounded;
  static const IconData refreshOutlined = Icons.refresh_outlined;
  static const IconData visibility = Icons.visibility_rounded;
  static const IconData visibilityOff = Icons.visibility_off_rounded;
  static const IconData lock = Icons.lock_rounded;
  static const IconData lockOutlined = Icons.lock_outline;
  static const IconData lockOpen = Icons.lock_open_rounded;
  static const IconData lockOpenOutlined = Icons.lock_open_outlined;

  // Media Icons
  static const IconData play = Icons.play_arrow_rounded;
  static const IconData pause = Icons.pause_rounded;
  static const IconData stop = Icons.stop_rounded;
  static const IconData volumeUp = Icons.volume_up_rounded;
  static const IconData volumeOff = Icons.volume_off_rounded;
  static const IconData image = Icons.image_rounded;
  static const IconData imageOutlined = Icons.image_outlined;
  static const IconData camera = Icons.camera_alt_rounded;
  static const IconData cameraOutlined = Icons.camera_alt_outlined;

  // Time Icons
  static const IconData time = Icons.access_time_rounded;
  static const IconData timeOutlined = Icons.access_time_outlined;
  static const IconData date = Icons.calendar_today_rounded;
  static const IconData dateOutlined = Icons.calendar_today_outlined;
  static const IconData history = Icons.history_rounded;

  // Other Icons
  static const IconData star = Icons.star_rounded;
  static const IconData starOutlined = Icons.star_outline;
  static const IconData starHalf = Icons.star_half_rounded;
  static const IconData favorite = Icons.favorite_rounded;
  static const IconData favoriteOutlined = Icons.favorite_outline;
  static const IconData favoriteBorder = Icons.favorite_border;
  static const IconData share = Icons.share_rounded;
  static const IconData shareOutlined = Icons.share_outlined;
  static const IconData download = Icons.download_rounded;
  static const IconData downloadOutlined = Icons.download_outlined;
  static const IconData upload = Icons.upload_rounded;
  static const IconData uploadOutlined = Icons.upload_outlined;

  // Additional Icons
  static const IconData logout = Icons.logout_rounded;
  static const IconData help = Icons.help_rounded;
  static const IconData privacy = Icons.privacy_tip_rounded;
  static const IconData security = Icons.security_rounded;

  // Social icons
  static const IconData google = Icons.g_mobiledata;
  static const IconData facebook = Icons.facebook_rounded;
  static const IconData apple = Icons.apple_rounded;
}

/// App Icon Widget
class AppIcon extends StatelessWidget {
  final dynamic icon;
  final double? size;
  final Color? color;
  final VoidCallback? onTap;
  final BoxFit? fit;
  final String? semanticLabel;
  final bool showBackground;
  final Color? backgroundColor;
  final double? backgroundRadius;
  final EdgeInsetsGeometry? padding;

  const AppIcon({
    super.key,
    required this.icon,
    this.size,
    this.color,
    this.onTap,
    this.fit = BoxFit.contain,
    this.semanticLabel,
    this.showBackground = false,
    this.backgroundColor,
    this.backgroundRadius,
    this.padding,
  });

  /// Create an icon with background
  const AppIcon.withBackground({
    super.key,
    required this.icon,
    this.size,
    this.color,
    this.onTap,
    this.fit = BoxFit.contain,
    this.semanticLabel,
    this.backgroundColor,
    this.backgroundRadius,
    this.padding,
  }) : showBackground = true;

  @override
  Widget build(BuildContext context) {
    final defaultSize = size ?? 24;
    final defaultColor = color ?? context.colors.onSurface;

    Widget iconWidget;

    if (icon is IconData) {
      // MaterialIcons
      iconWidget = Icon(
        icon,
        size: defaultSize,
        color: defaultColor,
        semanticLabel: semanticLabel,
      );
    } else if (icon is String) {
      // image asset icon
      iconWidget = Image.asset(
        icon,
        width: defaultSize,
        height: defaultSize,
        color: color,
        fit: fit,
        semanticLabel: semanticLabel,
      );
    } else {
      // Fallback
      iconWidget = const SizedBox.shrink();
    }

    // Add background if needed
    if (showBackground) {
      iconWidget = Container(
        padding: padding ?? const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: backgroundColor ?? context.colors.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(backgroundRadius ?? 8),
        ),
        child: iconWidget,
      );
    }

    // Add tap functionality
    return onTap != null
        ? GestureDetector(onTap: onTap, child: iconWidget)
        : iconWidget;
  }
}
