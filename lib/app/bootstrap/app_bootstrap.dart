import 'dart:async';
import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_starter_kit/app/app.dart';
import 'package:flutter_starter_kit/app/providers/app_providers.dart';
import 'package:flutter_starter_kit/core/configs/app_config.dart';
import 'package:flutter_starter_kit/core/configs/app_languages.dart';
import 'package:flutter_starter_kit/core/configs/constants.dart';
import 'package:flutter_starter_kit/core/services/code_quality_service.dart';
import 'package:flutter_starter_kit/core/services/hive_service.dart';
import 'package:flutter_starter_kit/core/services/preferences_service.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/app_typography.dart';

/// Bootstrap class to handle app initialization
class AppBootstrap {
  static Future<void> run({required String envFile}) async {
    final logger = CodeQualityService();

    FlutterError.onError = (FlutterErrorDetails details) {
      logger.logError(
        'Unhandled Flutter framework error',
        details.exception,
        details.stack,
      );
      FlutterError.presentError(details);
    };

    PlatformDispatcher
        .instance
        .onError = (Object error, StackTrace stackTrace) {
      logger.logError('Unhandled platform dispatcher error', error, stackTrace);
      return true;
    };

    await runZonedGuarded(
      () async {
        try {
          // Load environment variables
          await dotenv.load(fileName: envFile);
          configureAppConfig();

          // The font is listed with the licenses of the packages
          LicenseRegistry.addLicense(() async* {
            yield LicenseEntryWithLineBreaks(const [
              AppTypography.fontFamily,
            ], await rootBundle.loadString('assets/fonts/OFL.txt'));
          });

          // Initialize app
          await AppInitializer.initialize();

          // Initialize localization
          await EasyLocalization.ensureInitialized();

          // Initialize services
          await _initializeServices();

          // Run the app
          runApp(_buildApp());
        } catch (e, stackTrace) {
          // Handle initialization errors
          logger.logError('App initialization failed', e, stackTrace);
          runApp(
            _buildErrorApp(
              kDebugMode
                  ? '$e\n\nIf $envFile is missing, run "make setup".'
                  : 'Application failed to start.',
            ),
          );
        }
      },
      (Object error, StackTrace stackTrace) {
        logger.logError('Uncaught zone error', error, stackTrace);
      },
    );
  }

  static Future<void> _initializeServices() async {
    final hiveService = HiveService();
    await hiveService.init();

    final preferencesService = PreferencesService();
    await preferencesService.init();

    // Store services in providers for dependency injection
    _hiveService = hiveService;
    _preferencesService = preferencesService;
  }

  static Widget _buildApp() {
    return EasyLocalization(
      supportedLocales: [for (final language in appLanguages) language.locale],
      path: AppConstants.translationsPath,
      fallbackLocale: AppConstants.fallbackLocale,
      useOnlyLangCode: true,
      useFallbackTranslations: true,
      child: ProviderScope(
        overrides: [
          hiveServiceProvider.overrideWithValue(_hiveService!),
          preferencesServiceProvider.overrideWithValue(_preferencesService!),
        ],
        child: const MyApp(),
      ),
    );
  }

  static Widget _buildErrorApp(String error) {
    return MaterialApp(
      home: Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error, size: 64, color: Colors.red),
              const SizedBox(height: 16),
              const Text(
                'App Initialization Failed',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                error,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 16),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Private static variables to store initialized services
  static HiveService? _hiveService;
  static PreferencesService? _preferencesService;
}
