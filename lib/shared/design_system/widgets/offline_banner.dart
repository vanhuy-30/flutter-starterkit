import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_starter_kit/core/di/di_providers.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/app_colors.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/app_motion.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/app_typography.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/sizes.dart';
import 'package:material_ui/material_ui.dart';

/// Shows a message below the whole app while the device has no network.
class OfflineBanner extends ConsumerWidget {
  final Widget child;

  const OfflineBanner({super.key, required this.child});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Hidden behind the keyboard, where it would only push the page up.
    final isTyping = MediaQuery.viewInsetsOf(context).bottom > 0;
    final isShown = ref.watch(isOnlineProvider).value == false && !isTyping;

    return Column(
      children: [
        Expanded(
          child: MediaQuery.removePadding(
            context: context,
            removeBottom: isShown,
            child: child,
          ),
        ),
        AnimatedSize(
          duration: AppMotion.of(context, AppMotion.medium),
          curve: AppMotion.curve,
          alignment: Alignment.topCenter,
          child: isShown
              ? const _Message()
              : const SizedBox(width: double.infinity),
        ),
      ],
    );
  }
}

class _Message extends StatelessWidget {
  const _Message();

  @override
  Widget build(BuildContext context) {
    final color = context.colors.onInverseSurface;

    return Material(
      color: context.colors.inverseSurface,
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSizes.page,
            vertical: 10,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: AppSizes.sm,
            children: [
              Icon(
                Icons.cloud_off_rounded,
                size: AppSizes.iconSm,
                color: color,
              ),
              Flexible(
                child: Semantics(
                  liveRegion: true,
                  child: Text(
                    context.tr('offline'),
                    style: context.text.labelMedium.tint(color),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
