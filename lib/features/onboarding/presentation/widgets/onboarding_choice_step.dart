import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_starter_kit/features/onboarding/presentation/widgets/interest_selection_card.dart';
import 'package:flutter_starter_kit/features/onboarding/presentation/widgets/onboarding_progress_widgets.dart';
import 'package:flutter_starter_kit/shared/design_system/atoms/buttons/app_button.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/app_colors.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/text_styles.dart';
import 'package:material_ui/material_ui.dart';

/// Onboarding step where the user picks one or more [options].
///
/// The options are translation keys, so the saved choice does not depend on
/// the language of the app.
class OnboardingChoiceStep extends StatelessWidget {
  static const totalSteps = 2;

  /// Position of this step, starting at 1.
  final int step;
  final String titleKey;
  final String descriptionKey;
  final List<String> options;
  final Set<String> selected;
  final ValueChanged<String> onToggle;
  final String buttonTextKey;
  final VoidCallback onContinue;

  const OnboardingChoiceStep({
    super.key,
    required this.step,
    required this.titleKey,
    required this.descriptionKey,
    required this.options,
    required this.selected,
    required this.onToggle,
    required this.buttonTextKey,
    required this.onContinue,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              OnboardingProgressIndicator(
                completedSteps: selected.isEmpty ? step - 1 : step,
                totalSteps: totalSteps,
              ),
              const SizedBox(height: 20),
              Text(
                context.tr(titleKey),
                style: AppTextStyles.bold(fontSize: 24),
              ),
              const SizedBox(height: 8),
              Text(
                context.tr(descriptionKey),
                style: AppTextStyles.normal(
                  color: context.colors.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 20),
              Expanded(
                child: ListView(
                  children: [
                    for (final option in options)
                      InterestSelectionCard(
                        title: context.tr(option),
                        isSelected: selected.contains(option),
                        onTap: () => onToggle(option),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              AppButton(
                text: context.tr(buttonTextKey),
                isDisabled: selected.isEmpty,
                onPressed: onContinue,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
