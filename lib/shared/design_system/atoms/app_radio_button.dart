import 'package:material_ui/material_ui.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/app_colors.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/text_styles.dart';

class AppRadioButton<T> extends StatelessWidget {
  final T value;
  final T? groupValue;
  final ValueChanged<T?>? onChanged;
  final Color? activeColor;
  final String? label;
  final TextStyle? labelStyle;

  const AppRadioButton({
    super.key,
    required this.value,
    required this.groupValue,
    required this.onChanged,
    this.activeColor,
    this.label,
    this.labelStyle,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => onChanged?.call(value),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          RadioGroup<T>(
            groupValue: groupValue,
            onChanged: (value) => onChanged?.call(value),
            child: Radio<T>(
              value: value,
              enabled: onChanged != null,
              activeColor: activeColor ?? AppColors.primaryColor,
            ),
          ),
          if (label != null)
            Text(label!, style: labelStyle ?? AppTextStyles.normal())
          else
            const SizedBox.shrink(),
        ],
      ),
    );
  }
}
