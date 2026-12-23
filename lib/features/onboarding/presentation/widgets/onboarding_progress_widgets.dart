import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/app_colors.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/text_styles.dart';
import 'package:material_ui/material_ui.dart';

class OnboardingProgressIndicator extends StatelessWidget {
  final int completedSteps;
  final int totalSteps;

  const OnboardingProgressIndicator({
    super.key,
    required this.completedSteps,
    required this.totalSteps,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TweenAnimationBuilder<double>(
          tween: Tween(begin: 0, end: completedSteps / totalSteps),
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeInOut,
          builder: (context, value, _) => LinearProgressIndicator(
            value: value,
            minHeight: 8,
            borderRadius: BorderRadius.circular(4),
            color: context.colors.primary,
            backgroundColor: context.colors.surfaceContainerHighest,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          context.tr(
            'steps_completed',
            args: ['$completedSteps', '$totalSteps'],
          ),
          style: AppTextStyles.normal(),
        ),
      ],
    );
  }
}
