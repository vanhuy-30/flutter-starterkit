import 'dart:math';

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
      // The content scrolls behind the home indicator.
      bottom: false,
      child: SingleChildScrollView(
        padding:
            padding +
            EdgeInsets.only(bottom: MediaQuery.paddingOf(context).bottom),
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

/// Like [AppPageBody], for a page with a long list. Its children are slivers,
/// such as `AppSliverCardList`, so only the part on screen is built.
class AppSliverPageBody extends StatelessWidget {
  final List<Widget> slivers;
  final EdgeInsets padding;

  const AppSliverPageBody({
    super.key,
    required this.slivers,
    this.padding = const EdgeInsets.fromLTRB(
      AppSizes.page,
      AppSizes.sm,
      AppSizes.page,
      AppSizes.xl,
    ),
  });

  @override
  Widget build(BuildContext context) {
    final bottom = MediaQuery.paddingOf(context).bottom;

    return SafeArea(
      // The content scrolls behind the home indicator.
      bottom: false,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth - padding.horizontal;
          final margin = max(0.0, (width - AppSizes.maxContentWidth) / 2);

          return CustomScrollView(
            // Lets a short page be pulled down to refresh too.
            physics: const AlwaysScrollableScrollPhysics(),
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            slivers: [
              SliverPadding(
                padding:
                    padding + EdgeInsets.fromLTRB(margin, 0, margin, bottom),
                sliver: SliverMainAxisGroup(slivers: slivers),
              ),
            ],
          );
        },
      ),
    );
  }
}

/// Keeps [child] narrow enough to read, in the middle of a wide screen.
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
