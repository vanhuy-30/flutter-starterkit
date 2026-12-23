import 'package:flutter_starter_kit/shared/design_system/theme/app_colors.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/sizes.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/text_styles.dart';
import 'package:material_ui/material_ui.dart';

class InterestSelectionCard extends StatelessWidget {
  final String title;
  final bool isSelected;
  final VoidCallback onTap;

  const InterestSelectionCard({
    super.key,
    required this.title,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Material(
        color: isSelected
            ? colors.primary.withValues(alpha: 0.15)
            : colors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: AppSizes.radiusMd,
          side: BorderSide(
            color: isSelected ? colors.primary : colors.outlineVariant,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Semantics(
            selected: isSelected,
            button: true,
            child: Padding(
              padding: AppSizes.paddingMd,
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      title,
                      style: AppTextStyles.normal().copyWith(
                        fontWeight: isSelected ? FontWeight.w600 : null,
                      ),
                    ),
                  ),
                  if (isSelected)
                    Icon(Icons.check, color: colors.primary, size: 20),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
