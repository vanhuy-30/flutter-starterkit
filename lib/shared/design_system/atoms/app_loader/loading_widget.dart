import 'package:flutter_starter_kit/shared/assets/animations.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/app_colors.dart';
import 'package:lottie/lottie.dart';
import 'package:material_ui/material_ui.dart';

/// Loading animation that fills its parent, with an optional [message].
class LoadingWidget extends StatelessWidget {
  final double size;
  final Color? backgroundColor;
  final String? message;

  const LoadingWidget({
    super.key,
    this.size = 100,
    this.backgroundColor,
    this.message,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: backgroundColor,
      alignment: Alignment.center,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Lottie.asset(loadingAnimation, width: size, height: size),
          if (message != null) ...[
            const SizedBox(height: 16),
            Text(
              message!,
              textAlign: TextAlign.center,
              style: TextStyle(color: context.colors.onSurfaceVariant),
            ),
          ],
        ],
      ),
    );
  }
}
