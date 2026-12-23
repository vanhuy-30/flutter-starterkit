import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/shared/assets/images.dart';

/// Shown while the saved session loads. The router decides what comes next.
class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Image.asset(splashLogo, width: 100, height: 100),
      ),
    );
  }
}
