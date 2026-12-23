import 'dart:convert';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_starter_kit/app/app.dart';
import 'package:flutter_starter_kit/app/providers/app_providers.dart';
import 'package:flutter_starter_kit/app/routes/app_router.dart';
import 'package:flutter_starter_kit/core/configs/constants.dart';
import 'package:flutter_starter_kit/core/services/preferences_service.dart';
import 'package:flutter_starter_kit/core/services/secure_storage_service.dart';
import 'package:flutter_starter_kit/features/auth/domain/entities/user_entity.dart';
import 'package:flutter_starter_kit/features/auth/domain/repositories/auth_repository.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _MockAuthRepository extends Mock implements AuthRepository {}

class _MockSecureStorage extends Mock implements SecureStorageService {}

const _user = UserEntity(
  id: '1',
  name: 'Ann',
  email: 'ann@example.com',
  avatarUrl: '',
);

/// Starts the whole app with real translations and returns its router.
///
/// [online] tells whether the device has a network, which it has by default.
/// With [storedToken] the saved session is not known until it completes.
Future<GoRouter> pumpApp(
  WidgetTester tester, {
  bool signedIn = true,
  Future<String?>? storedToken,
  bool onboarded = true,
  String savedLanguage = 'en',
  Size size = const Size(390, 844),
  Stream<bool>? online,
  List<Override> overrides = const [],
}) async {
  tester.view.physicalSize = size * 3;
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);

  SharedPreferences.setMockInitialValues({
    AppConstants.onboardingKey: onboarded,
    // Where easy_localization saves the chosen language. Without it, the
    // tests would run in the language of the computer.
    'locale': savedLanguage,
  });
  await PreferencesService().init();
  await tester.runAsync(EasyLocalization.ensureInitialized);

  final storage = _MockSecureStorage();
  when(storage.getAccessToken)
      .thenAnswer((_) => storedToken ?? Future.value(signedIn ? 't' : null));
  when(storage.getRefreshToken).thenAnswer((_) async => null);
  when(storage.clearAll).thenAnswer((_) async {});
  when(storage.getUserData).thenAnswer((_) async => _user);

  registerFallbackValue(_user);
  final authRepository = _MockAuthRepository();
  when(() => authRepository.requestPasswordReset(any()))
      .thenAnswer((_) async {});
  when(
    () => authRepository.changePassword(
      currentPassword: any(named: 'currentPassword'),
      newPassword: any(named: 'newPassword'),
    ),
  ).thenAnswer((_) async {});
  when(authRepository.deleteAccount).thenAnswer((_) async {});
  when(() => authRepository.updateProfile(any())).thenAnswer(
    (invocation) async => invocation.positionalArguments.first as UserEntity,
  );
  when(() => storage.saveUserData(any())).thenAnswer((_) async {});

  final container = ProviderContainer(
    overrides: [
      authRepositoryProvider.overrideWithValue(authRepository),
      preferencesServiceProvider.overrideWithValue(PreferencesService()),
      secureStorageServiceProvider.overrideWithValue(storage),
      isOnlineProvider.overrideWith((ref) => online ?? Stream.value(true)),
      ...overrides,
    ],
  );
  addTearDown(container.dispose);

  await tester.pumpWidget(
    EasyLocalization(
      supportedLocales: const [Locale('en'), Locale('vi')],
      path: AppConstants.translationsPath,
      fallbackLocale: AppConstants.fallbackLocale,
      useOnlyLangCode: true,
      useFallbackTranslations: true,
      assetLoader: const _TestAssetLoader(),
      child: UncontrolledProviderScope(
        container: container,
        child: const MyApp(),
      ),
    ),
  );
  await settle(tester);
  return container.read(appRouterProvider);
}

/// Like `pumpAndSettle`, for pages with animations that never end.
Future<void> settle(WidgetTester tester) async {
  for (var i = 0; i < 4; i++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 20)),
    );
    await tester.pump(const Duration(milliseconds: 500));
  }
}

class _TestAssetLoader extends AssetLoader {
  const _TestAssetLoader();

  @override
  Future<Map<String, dynamic>> load(String path, Locale locale) async {
    final json = await rootBundle.loadString(
      '$path/${locale.languageCode}.json',
      cache: false,
    );
    return jsonDecode(json) as Map<String, dynamic>;
  }
}
