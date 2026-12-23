import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_starter_kit/app/app.dart';
import 'package:flutter_starter_kit/app/providers/app_providers.dart';
import 'package:flutter_starter_kit/core/configs/constants.dart';
import 'package:flutter_starter_kit/core/services/preferences_service.dart';
import 'package:flutter_starter_kit/features/onboarding/presentation/pages/onboarding_page.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('Material widgets are translated to Vietnamese', (tester) async {
    tester.view.physicalSize = const Size(1170, 2532);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);

    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      const MethodChannel('plugins.it_nomads.com/flutter_secure_storage'),
      (call) async => null,
    );
    SharedPreferences.setMockInitialValues({AppConstants.onboardingKey: false});
    await PreferencesService().init();
    await PreferencesService().setLocale(const Locale('vi'));
    await tester.runAsync(EasyLocalization.ensureInitialized);

    await tester.runAsync(() async {
      await tester.pumpWidget(
        EasyLocalization(
          supportedLocales: const [Locale('en'), Locale('vi')],
          path: 'assets/translations',
          child: ProviderScope(
            overrides: [
              preferencesServiceProvider.overrideWithValue(
                PreferencesService(),
              ),
            ],
            child: const MyApp(),
          ),
        ),
      );
      await Future<void>.delayed(const Duration(milliseconds: 200));
    });
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));

    final context = tester.element(find.byType(OnboardingPage));
    expect(Localizations.localeOf(context), const Locale('vi'));
    expect(MaterialLocalizations.of(context).cancelButtonLabel, 'Huỷ');
  });
}
