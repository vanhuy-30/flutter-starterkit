import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/app_colors.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/app_typography.dart';
import 'package:material_ui/material_ui.dart';

/// Round avatar. Shows the first letter of [name] while there is no image.
class AppCircularAvatar extends StatelessWidget {
  final String name;
  final String? networkImageUrl;
  final String? assetImagePath;
  final double size;
  final VoidCallback? onEditPressed;

  const AppCircularAvatar({
    super.key,
    required this.name,
    this.networkImageUrl,
    this.assetImagePath,
    this.size = 48,
    this.onEditPressed,
  });

  ImageProvider? get _image {
    if (networkImageUrl != null && networkImageUrl!.isNotEmpty) {
      return CachedNetworkImageProvider(networkImageUrl!);
    }
    return assetImagePath == null ? null : AssetImage(assetImagePath!);
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final image = _image;
    final initial = Center(
      child: Text(
        name.isEmpty ? '?' : name.characters.first.toUpperCase(),
        textScaler: TextScaler.noScaling,
        style: context.text.titleMedium
            .tint(colors.onPrimaryContainer)
            .copyWith(fontSize: size * 0.4, height: 1),
      ),
    );

    return SizedBox.square(
      dimension: size,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned.fill(
            child: ClipOval(
              child: ColoredBox(
                color: colors.primaryContainer,
                child: image == null
                    ? initial
                    : Image(
                        image: image,
                        fit: BoxFit.cover,
                        semanticLabel: name,
                        errorBuilder: (_, _, _) => initial,
                      ),
              ),
            ),
          ),
          if (onEditPressed != null)
            // The button is larger than the circle to be easy to tap.
            Positioned(
              right: -12,
              bottom: -12,
              child: IconButton(
                onPressed: onEditPressed,
                tooltip: context.tr('edit_avatar'),
                icon: Container(
                  width: 30,
                  height: 30,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: colors.primary,
                    border: Border.all(color: colors.surface, width: 3),
                  ),
                  child: Icon(
                    Icons.edit_rounded,
                    size: 14,
                    color: colors.onPrimary,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
