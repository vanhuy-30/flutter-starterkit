import 'package:flutter_starter_kit/shared/design_system/theme/sizes.dart';
import 'package:material_ui/material_ui.dart';

/// Surface that groups related content.
class AppCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final Color? color;
  final VoidCallback? onTap;

  const AppCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(AppSizes.md),
    this.color,
    this.onTap,
  });

  /// Rows such as `AppListTile` with a line between them.
  AppCard.list({super.key, required List<Widget> children, this.color})
    : padding = EdgeInsets.zero,
      onTap = null,
      child = Column(
        children: [
          for (final (index, child) in children.indexed) ...[
            if (index > 0) const Divider(indent: AppSizes.md),
            child,
          ],
        ],
      );

  @override
  Widget build(BuildContext context) {
    final content = Padding(padding: padding, child: child);
    return Card(
      color: color,
      child: onTap == null ? content : InkWell(onTap: onTap, child: content),
    );
  }
}
