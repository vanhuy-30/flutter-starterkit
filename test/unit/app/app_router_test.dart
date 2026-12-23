import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_starter_kit/app/providers/app_providers.dart';
import 'package:flutter_starter_kit/app/routes/app_router.dart';
import 'package:flutter_starter_kit/app/routes/route_paths.dart';
import 'package:flutter_starter_kit/core/configs/constants.dart';
import 'package:flutter_starter_kit/core/services/preferences_service.dart';
import 'package:flutter_starter_kit/core/services/secure_storage_service.dart';
import 'package:flutter_starter_kit/features/auth/domain/entities/user_entity.dart';
import 'package:flutter_starter_kit/features/auth/domain/repositories/auth_repository.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _MockAuthRepository extends Mock implements AuthRepository {}

class _MockSecureStorage extends Mock implements SecureStorageService {}

void main() {
  late Completer<String?> storedToken;
  late GoRouter router;
  late ProviderContainer container;

  Future<void> pumpApp(WidgetTester tester, {bool onboarded = true}) async {
    // The app is portrait-only.
    tester.view.physicalSize = const Size(1170, 2532);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);

    SharedPreferences.setMockInitialValues({
      AppConstants.onboardingKey: onboarded,
    });
    await PreferencesService().init();

    storedToken = Completer<String?>();
    final storage = _MockSecureStorage();
    when(() => storage.getAccessToken()).thenAnswer((_) => storedToken.future);
    when(() => storage.getRefreshToken()).thenAnswer((_) async => null);
    when(() => storage.clearAll()).thenAnswer((_) async {});
    when(() => storage.getUserData()).thenAnswer(
      (_) async =>
          const UserEntity(id: '1', name: 'Ann', email: 'a@b.c', avatarUrl: ''),
    );

    container = ProviderContainer(
      overrides: [
        authRepositoryProvider.overrideWithValue(_MockAuthRepository()),
        secureStorageServiceProvider.overrideWithValue(storage),
        preferencesServiceProvider.overrideWithValue(PreferencesService()),
      ],
    );
    addTearDown(container.dispose);
    router = container.read(appRouterProvider);

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp.router(routerConfig: router),
      ),
    );
    await tester.pump();
  }

  Future<void> settle(WidgetTester tester) async {
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
  }

  String location() => router.routerDelegate.currentConfiguration.uri.path;

  testWidgets('waits on splash until the saved session is known', (
    tester,
  ) async {
    await pumpApp(tester);
    expect(location(), Routes.splash);

    storedToken.complete('token');
    await settle(tester);

    expect(location(), Routes.home);
  });

  testWidgets('goes to login when there is no saved session', (tester) async {
    await pumpApp(tester);

    storedToken.complete(null);
    await settle(tester);

    expect(location(), Routes.login);
  });

  testWidgets('goes to onboarding on first launch', (tester) async {
    await pumpApp(tester, onboarded: false);
    storedToken.complete(null);
    await settle(tester);

    expect(location(), Routes.onboarding);
  });

  testWidgets('keeps the requested page while the session loads', (
    tester,
  ) async {
    await pumpApp(tester);
    router.go(Routes.search);
    await tester.pump();
    expect(location(), Routes.splash);

    storedToken.complete('token');
    await settle(tester);

    expect(location(), Routes.search);
  });

  testWidgets('returns to login when the session expires', (tester) async {
    await pumpApp(tester);
    storedToken.complete('token');
    await settle(tester);
    expect(location(), Routes.home);

    container.read(sessionExpiredProvider.notifier).state++;
    await settle(tester);

    expect(location(), Routes.login);
  });
}
