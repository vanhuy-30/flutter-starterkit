import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_starter_kit/app/routes/route_paths.dart';
import 'package:flutter_starter_kit/shared/assets/animations.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/app_colors.dart';
import 'package:go_router/go_router.dart';
import 'package:lottie/lottie.dart';
import 'package:material_ui/material_ui.dart';

class NotFoundPage extends StatelessWidget {
  const NotFoundPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(32),
          child: Column(
            children: [
              Lottie.asset(notFoundAnimation, width: 300, height: 300),
              const SizedBox(height: 32),
              Text(
                context.tr('page_not_found'),
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                context.tr('page_not_found_description'),
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  color: context.colors.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 32),
              ElevatedButton.icon(
                onPressed: () => context.go(Routes.home),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 32,
                    vertical: 16,
                  ),
                  shape: const StadiumBorder(),
                ),
                icon: const Icon(Icons.home),
                label: Text(context.tr('back_to_home')),
              ),
              if (context.canPop()) ...[
                const SizedBox(height: 16),
                TextButton.icon(
                  onPressed: () => context.pop(),
                  icon: const Icon(Icons.arrow_back),
                  label: Text(context.tr('back_to_previous')),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
