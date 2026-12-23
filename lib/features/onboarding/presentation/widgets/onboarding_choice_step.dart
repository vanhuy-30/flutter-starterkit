import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_starter_kit/shared/design_system/atoms/buttons/app_button.dart';
import 'package:flutter_starter_kit/shared/design_system/molecules/app_segmented_progress.dart';
import 'package:flutter_starter_kit/shared/design_system/organisms/app_page_body.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/app_colors.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/app_typography.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/sizes.dart';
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
  final Map<String, IconData> options;
  final Set<String> selected;
  final ValueChanged<String> onToggle;
  final String buttonTextKey;
  final bool isLoading;
  final VoidCallback onContinue;

  /// Returns to the step before this one.
  final VoidCallback onBack;

  const OnboardingChoiceStep({
    super.key,
    required this.step,
    required this.titleKey,
    required this.descriptionKey,
    required this.options,
    required this.selected,
    required this.onToggle,
    required this.buttonTextKey,
    this.isLoading = false,
    required this.onContinue,
    required this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: BackButton(onPressed: onBack),
        title: Semantics(
          label: context.tr('step_of', args: ['$step', '$totalSteps']),
          child: SizedBox(
            width: 120,
            child: AppSegmentedProgress(
              total: totalSteps,
              completed: step,
              height: 6,
              color: context.colors.primary,
              trackColor: context.colors.outlineVariant,
            ),
          ),
        ),
      ),
      body: AppPageBody(
        children: [
          Text(context.tr(titleKey), style: context.text.headlineLarge),
          const SizedBox(height: AppSizes.sm),
          Text(
            context.tr(descriptionKey),
            style: context.text.bodyLarge.tint(context.colors.onSurfaceVariant),
          ),
          const SizedBox(height: AppSizes.lg),
          for (final MapEntry(key: option, value: icon) in options.entries)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: _Option(
                label: context.tr(option),
                icon: icon,
                isSelected: selected.contains(option),
                onTap: () => onToggle(option),
              ),
            ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.all(AppSizes.page),
        child: AppContentWidth(
          child: AppButton(
            text: context.tr(buttonTextKey),
            isDisabled: selected.isEmpty,
            isLoading: isLoading,
            onPressed: onContinue,
          ),
        ),
      ),
    );
  }
}

class _Option extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  const _Option({
    required this.label,
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final foreground = isSelected ? colors.onPrimaryContainer : null;

    return MergeSemantics(
      child: Semantics(
        button: true,
        selected: isSelected,
        child: Material(
          color: isSelected ? colors.primaryContainer : colors.surface,
          shape: RoundedRectangleBorder(
            borderRadius: AppSizes.radiusMd,
            side: BorderSide(
              color: isSelected ? colors.primary : Colors.transparent,
              width: 2,
            ),
          ),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.all(AppSizes.md),
              child: Row(
                spacing: 14,
                children: [
                  Icon(icon, color: foreground ?? colors.onSurfaceVariant),
                  Expanded(
                    child: Text(
                      label,
                      style: context.text.bodyLarge
                          .weight(FontWeight.w500)
                          .copyWith(color: foreground),
                    ),
                  ),
                  Icon(
                    isSelected
                        ? Icons.check_circle_rounded
                        : Icons.circle_outlined,
                    color: isSelected ? colors.primary : colors.outline,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
