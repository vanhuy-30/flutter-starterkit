import 'package:flutter_starter_kit/shared/design_system/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// Star rating. Read-only without [onRatingChanged].
class AppRatingStars extends StatelessWidget {
  final double rating;
  final int maxRating;
  final double starSize;
  final bool allowHalfRating;
  final ValueChanged<double>? onRatingChanged;

  const AppRatingStars({
    super.key,
    required this.rating,
    this.maxRating = 5,
    this.starSize = 24,
    this.allowHalfRating = true,
    this.onRatingChanged,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: onRatingChanged == null
          ? null
          : (details) => _handleTapDown(details.localPosition.dx),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (var star = 1; star <= maxRating; star++)
            Icon(
              rating >= star
                  ? Icons.star_rounded
                  : allowHalfRating && rating >= star - 0.5
                  ? Icons.star_half_rounded
                  : Icons.star_border_rounded,
              color: context.statusColors.warning,
              size: starSize,
            ),
        ],
      ),
    );
  }

  void _handleTapDown(double x) {
    final step = allowHalfRating ? 0.5 : 1.0;
    final tapped = (x / starSize / step).ceil() * step;
    onRatingChanged!(tapped.clamp(step, maxRating.toDouble()));
  }
}
