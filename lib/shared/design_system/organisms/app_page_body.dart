import 'package:flutter_starter_kit/shared/design_system/theme/sizes.dart';
import 'package:material_ui/material_ui.dart';

/// Scrolling page content. On a wide screen it stays in the middle.
class AppPageBody extends StatelessWidget {
  final List<Widget> children;
  final EdgeInsets padding;

  const AppPageBody({
    super.key,
    required this.children,
    this.padding = const EdgeInsets.fromLTRB(
      AppSizes.page,
      AppSizes.sm,
      AppSizes.page,
      AppSizes.xl,
    ),
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: padding,
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        child: AppContentWidth(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: children,
          ),
        ),
      ),
    );
  }
}

class AppContentWidth extends StatelessWidget {
  final Widget child;

  const AppContentWidth({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      heightFactor: 1,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: AppSizes.maxContentWidth),
        child: child,
      ),
    );
  }
}
