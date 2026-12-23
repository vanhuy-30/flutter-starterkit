import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_starter_kit/app/providers/app_providers.dart';
import 'package:flutter_starter_kit/core/services/secure_storage_service.dart';
import 'package:flutter_starter_kit/features/auth/domain/entities/user_entity.dart';
import 'package:flutter_starter_kit/features/auth/domain/models/auth_exception.dart';
import 'package:flutter_starter_kit/features/auth/domain/models/auth_response.dart';
import 'package:flutter_starter_kit/features/auth/domain/models/login_request.dart';
import 'package:flutter_starter_kit/features/auth/domain/repositories/auth_repository.dart';
import 'package:flutter_starter_kit/features/auth/presentation/state/login_notifier.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockAuthRepository extends Mock implements AuthRepository {}

class _MockSecureStorage extends Mock implements SecureStorageService {}

const _user = UserEntity(id: '1', name: 'Ann', email: 'a@b.c', avatarUrl: '');

void main() {
  late _MockAuthRepository repository;
  late _MockSecureStorage storage;
  late ProviderContainer container;

  setUpAll(() {
    registerFallbackValue(LoginRequest(username: '', password: ''));
    registerFallbackValue(_user);
  });

  setUp(() {
    repository = _MockAuthRepository();
    storage = _MockSecureStorage();
    when(() => storage.getAccessToken()).thenAnswer((_) async => null);
    when(() => storage.getRefreshToken()).thenAnswer((_) async => null);
    when(() => storage.getUserData()).thenAnswer((_) async => null);
    when(() => storage.saveAccessToken(any())).thenAnswer((_) async {});
    when(() => storage.saveRefreshToken(any())).thenAnswer((_) async {});
    when(() => storage.saveUserData(any())).thenAnswer((_) async {});
    when(() => storage.clearAll()).thenAnswer((_) async {});

    container = ProviderContainer(
      overrides: [
        authRepositoryProvider.overrideWithValue(repository),
        secureStorageServiceProvider.overrideWithValue(storage),
      ],
    );
    addTearDown(container.dispose);
  });

  void enterCredentials() {
    final state = container.read(loginNotifierProvider);
    state.usernameController.text = 'a@b.c';
    state.passwordController.text = 'secret';
  }

  test('shows the reason when login fails', () async {
    when(
      () => repository.login(any()),
    ).thenThrow(const AuthServerException(message: 'Wrong email or password'));
    container.listen(loginNotifierProvider, (_, _) {});
    enterCredentials();

    await container.read(loginNotifierProvider.notifier).login();

    final state = container.read(loginNotifierProvider);
    expect(state.error, 'Wrong email or password');
    expect(state.isLoading, isFalse);
  });

  test('forgets the password once the login page is gone', () async {
    final page = container.listen(loginNotifierProvider, (_, _) {});
    enterCredentials();

    page.close();
    await container.pump();

    expect(container.read(loginNotifierProvider).passwordController.text, '');
  });

  test(
    'completes safely when the page closes during a successful login',
    () async {
      when(() => repository.login(any())).thenAnswer(
        (_) async => const AuthResponse(
          user: _user,
          accessToken: 'access-token-1',
          refreshToken: 'refresh-token-1',
          expiresIn: 3600,
        ),
      );
      final page = container.listen(loginNotifierProvider, (_, _) {});
      enterCredentials();

      final login = container.read(loginNotifierProvider.notifier).login();
      page.close();
      await container.pump();

      await expectLater(login, completes);
      expect(container.read(authNotifierProvider).isAuthenticated, isTrue);
    },
  );

  test('an expired session signs the user out', () async {
    when(() => storage.getAccessToken()).thenAnswer((_) async => 'token');
    when(() => storage.getUserData()).thenAnswer((_) async => _user);
    container.read(authNotifierProvider);
    await container.pump();
    await Future<void>.delayed(Duration.zero);
    expect(container.read(authNotifierProvider).isAuthenticated, isTrue);

    container.read(sessionExpiredProvider.notifier).state++;
    await container.pump();
    await Future<void>.delayed(Duration.zero);

    expect(container.read(authNotifierProvider).isAuthenticated, isFalse);
    verify(() => storage.clearAll()).called(1);
  });
}
