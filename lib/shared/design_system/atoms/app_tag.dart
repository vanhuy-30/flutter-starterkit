import 'package:flutter_starter_kit/shared/design_system/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// Short label, filled or with [outlined] only the border.
class AppTag extends StatelessWidget {
  final String text;
  final bool outlined;
  final Color? color;

  const AppTag({
    super.key,
    required this.text,
    this.outlined = false,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final tagColor = color ?? context.colors.primary;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: outlined ? null : tagColor.withValues(alpha: 0.15),
        border: outlined ? Border.all(color: tagColor) : null,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: context.colors.onSurface,
          fontWeight: FontWeight.w500,
          fontSize: 12,
        ),
      ),
    );
  }
}
