import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/app_colors.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/app_motion.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/app_typography.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/sizes.dart';
import 'package:material_ui/material_ui.dart';

/// The days around today, one of which is selected.
class WeekStrip extends StatelessWidget {
  final DateTime selected;
  final ValueChanged<DateTime> onSelected;

  const WeekStrip({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final today = DateUtils.dateOnly(DateTime.now());

    return Row(
      spacing: 6,
      children: [
        for (var offset = -1; offset < 6; offset++)
          Expanded(
            child: _Day(
              day: DateUtils.addDaysToDate(today, offset),
              isToday: offset == 0,
              isSelected: DateUtils.isSameDay(
                DateUtils.addDaysToDate(today, offset),
                selected,
              ),
              onSelected: onSelected,
            ),
          ),
      ],
    );
  }
}

class _Day extends StatelessWidget {
  final DateTime day;
  final bool isToday;
  final bool isSelected;
  final ValueChanged<DateTime> onSelected;

  const _Day({
    required this.day,
    required this.isToday,
    required this.isSelected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final locale = context.locale.toString();
    final foreground = isSelected ? colors.onPrimary : colors.onSurface;

    return Semantics(
      button: true,
      selected: isSelected,
      label: DateFormat.MMMMEEEEd(locale).format(day),
      excludeSemantics: true,
      onTap: () => onSelected(day),
      child: AnimatedContainer(
        duration: AppMotion.of(context, AppMotion.fast),
        decoration: BoxDecoration(
          color: isSelected ? colors.primary : colors.surface,
          borderRadius: AppSizes.radiusMd,
        ),
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            borderRadius: AppSizes.radiusMd,
            onTap: () => onSelected(day),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Column(
                children: [
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      DateFormat.E(locale).format(day),
                      maxLines: 1,
                      style: context.text.labelSmall.tint(
                        isSelected ? foreground : colors.onSurfaceVariant,
                      ),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${day.day}',
                    style: context.text.titleMedium.tint(foreground),
                  ),
                  const SizedBox(height: 4),
                  CircleAvatar(
                    radius: 2.5,
                    backgroundColor: isToday
                        ? (isSelected ? colors.onPrimary : colors.primary)
                        : Colors.transparent,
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
