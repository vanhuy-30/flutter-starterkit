import 'package:flutter_starter_kit/shared/design_system/theme/app_motion.dart';
import 'package:material_ui/material_ui.dart';

/// Progress bar with one segment per step, so the user can count what is left.
class AppSegmentedProgress extends StatelessWidget {
  final int total;
  final int completed;
  final Color color;
  final Color trackColor;
  final double height;

  const AppSegmentedProgress({
    super.key,
    required this.total,
    required this.completed,
    required this.color,
    required this.trackColor,
    this.height = 10,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: total > 12 ? 2 : 5,
      children: [
        for (var index = 0; index < total; index++)
          Expanded(
            child: AnimatedContainer(
              duration: AppMotion.of(context, AppMotion.medium),
              curve: AppMotion.curve,
              height: height,
              decoration: ShapeDecoration(
                color: index < completed ? color : trackColor,
                shape: const StadiumBorder(),
              ),
            ),
          ),
      ],
    );
  }
}
