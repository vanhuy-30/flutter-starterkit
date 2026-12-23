import 'package:flutter_starter_kit/shared/design_system/art/block_art.dart';
import 'package:material_ui/material_ui.dart';

/// Shown while the saved session loads. The router decides what comes next.
class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) =>
      const Scaffold(body: Center(child: AppLogo(size: 120)));
}
