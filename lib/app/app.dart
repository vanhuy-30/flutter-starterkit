import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_starter_kit/app/providers/app_providers.dart';
import 'package:flutter_starter_kit/app/routes/app_router.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/app_theme.dart';
import 'package:flutter_starter_kit/shared/design_system/widgets/app_lifecycle_manager.dart';
import 'package:material_ui/material_ui.dart';

class AppInitializer {
  static Future<void> initialize() async {
    WidgetsFlutterBinding.ensureInitialized();

    await SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
    await SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  }
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AppLifecycleManager(
      child: MaterialApp.router(
        onGenerateTitle: (context) => context.tr('app_name'),
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: ref.watch(themeNotifierProvider),
        routerConfig: ref.watch(appRouterProvider),
        localizationsDelegates: [
          ...context.localizationDelegates,
          // easy_localization only translates the Material library that used
          // to be in the Flutter SDK.
          ...GlobalMaterialLocalizations.delegates,
        ],
        supportedLocales: context.supportedLocales,
        locale: context.locale,
        // Keeps the status bar readable on pages without an app bar.
        builder: (context, child) => AnnotatedRegion(
          value: AppTheme.overlayStyle(Theme.of(context).brightness),
          child: child!,
        ),
      ),
    );
  }
}
