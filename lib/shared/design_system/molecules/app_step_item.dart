import 'package:flutter_starter_kit/shared/design_system/atoms/app_icon.dart';
import 'package:flutter_starter_kit/shared/design_system/atoms/app_text.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/app_colors.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/app_typography.dart';
import 'package:material_ui/material_ui.dart';

enum AppStepState { inactive, active, completed, error }

/// One step of a vertical progress list. Stack several in a [Column].
class AppStepItem extends StatelessWidget {
  final String title;
  final String? subtitle;
  final AppStepState state;
  final VoidCallback? onTap;
  final bool isFirst;
  final bool isLast;

  const AppStepItem({
    super.key,
    required this.title,
    this.subtitle,
    this.state = AppStepState.inactive,
    this.onTap,
    this.isFirst = false,
    this.isLast = false,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final color = switch (state) {
      AppStepState.inactive => colors.outline,
      AppStepState.active => colors.primary,
      AppStepState.completed => context.statusColors.success,
      AppStepState.error => colors.error,
    };
    final icon = switch (state) {
      AppStepState.completed => AppIcons.check,
      AppStepState.error => AppIcons.close,
      AppStepState.inactive || AppStepState.active => null,
    };

    return InkWell(
      onTap: onTap,
      child: Row(
        children: [
          Column(
            children: [
              _Connector(color: isFirst ? Colors.transparent : color),
              Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: icon == null ? null : color,
                  border: Border.all(color: color, width: 2),
                ),
                child: icon == null
                    ? null
                    : Icon(icon, size: 14, color: colors.surface),
              ),
              _Connector(color: isLast ? Colors.transparent : color),
            ],
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText(
                  title,
                  fontWeight: FontWeight.w600,
                  color: state == AppStepState.inactive
                      ? colors.onSurfaceVariant
                      : null,
                ),
                if (subtitle != null) ...[
                  const SizedBox(height: 4),
                  Text(subtitle!, style: context.text.bodySmall),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Connector extends StatelessWidget {
  final Color color;

  const _Connector({required this.color});

  @override
  Widget build(BuildContext context) =>
      Container(width: 2, height: 20, color: color);
}
