import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/app_colors.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/sizes.dart';
import 'package:flutter_starter_kit/shared/design_system/widgets/common_widgets.dart';
import 'package:material_ui/material_ui.dart';

/// Like `AppCard.list`, for a list of any length inside `AppSliverPageBody`.
/// Builds only the rows on screen.
class AppSliverCardList extends StatelessWidget {
  final int itemCount;
  final IndexedWidgetBuilder itemBuilder;

  const AppSliverCardList({
    super.key,
    required this.itemCount,
    required this.itemBuilder,
  });

  @override
  Widget build(BuildContext context) {
    final corner = AppSizes.radiusLg.topLeft;

    return DecoratedSliver(
      decoration: BoxDecoration(
        color: context.colors.surface,
        borderRadius: AppSizes.radiusLg,
      ),
      sliver: SliverList.builder(
        itemCount: itemCount,
        itemBuilder: (context, index) => Material(
          type: MaterialType.transparency,
          // Keeps the ripple inside the round corners.
          clipBehavior: Clip.antiAlias,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(
              top: index == 0 ? corner : Radius.zero,
              bottom: index == itemCount - 1 ? corner : Radius.zero,
            ),
          ),
          child: Column(
            children: [
              if (index > 0) const Divider(indent: AppSizes.md),
              itemBuilder(context, index),
            ],
          ),
        ),
      ),
    );
  }
}

/// Goes below a list that loads page by page, and calls [onLoad] when the user
/// scrolls near it.
class AppSliverLoadMore extends StatelessWidget {
  /// Number of rows loaded so far.
  final int loadedCount;
  final VoidCallback onLoad;

  /// Shown with a retry button, instead of loading on its own.
  final String? errorMessage;

  const AppSliverLoadMore({
    super.key,
    required this.loadedCount,
    required this.onLoad,
    this.errorMessage,
  });

  @override
  Widget build(BuildContext context) {
    return SliverLayoutBuilder(
      builder: (context, constraints) => SliverToBoxAdapter(
        // Slivers are built even when they are far below the screen.
        child: constraints.remainingCacheExtent == 0
            ? const SizedBox(height: _Loader.height)
            : errorMessage == null
            // The new key loads again if this is still on screen afterwards.
            ? _Loader(key: ValueKey(loadedCount), onLoad: onLoad)
            : Padding(
                padding: const EdgeInsets.only(top: AppSizes.md),
                child: AppErrorMessage(message: errorMessage!, onRetry: onLoad),
              ),
      ),
    );
  }
}

class _Loader extends StatefulWidget {
  static const double height = 72;

  final VoidCallback onLoad;

  const _Loader({super.key, required this.onLoad});

  @override
  State<_Loader> createState() => _LoaderState();
}

class _LoaderState extends State<_Loader> {
  @override
  void initState() {
    super.initState();
    // Providers cannot change while widgets are being built.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) widget.onLoad();
    });
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: _Loader.height,
      child: Center(
        child: SizedBox.square(
          dimension: AppSizes.iconLg,
          child: CircularProgressIndicator(
            strokeWidth: 3,
            semanticsLabel: context.tr('loading'),
          ),
        ),
      ),
    );
  }
}
