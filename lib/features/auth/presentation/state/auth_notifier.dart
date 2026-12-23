import 'package:flutter_riverpod/legacy.dart';
import 'package:flutter_starter_kit/core/error/error_handler.dart';
import 'package:flutter_starter_kit/core/services/secure_storage_service.dart';
import 'package:flutter_starter_kit/features/auth/domain/entities/user_entity.dart';
import 'package:flutter_starter_kit/features/auth/domain/models/auth_response.dart';
import 'package:flutter_starter_kit/features/auth/domain/models/auth_state.dart';
import 'package:flutter_starter_kit/features/auth/domain/models/login_request.dart';
import 'package:flutter_starter_kit/features/auth/domain/models/register_request.dart';
import 'package:flutter_starter_kit/features/auth/domain/repositories/auth_repository.dart';

/// Global authentication notifier
/// Manages authentication state across the entire app
class AuthNotifier extends StateNotifier<AuthState> {
  final AuthRepository _authRepository;
  final SecureStorageService _secureStorage;

  AuthNotifier(this._authRepository, this._secureStorage)
    : super(const AuthState()) {
    _initializeAuth();
  }

  String _mapErrorMessage(dynamic error) {
    return ErrorHandler.getMessageFromError(error);
  }

  /// Initialize authentication state on app start
  Future<void> _initializeAuth() async {
    state = state.copyWith(isLoading: true);

    try {
      // Check if user is already logged in
      final accessToken = await _secureStorage.getAccessToken();
      final refreshToken = await _secureStorage.getRefreshToken();
      final userData = await _secureStorage.getUserData();
      if (!mounted) return;

      if (accessToken != null && userData != null) {
        // User is already logged in, restore state
        state = state.copyWith(
          isAuthenticated: true,
          accessToken: accessToken,
          refreshToken: refreshToken,
          user: userData,
          isLoading: false,
          isInitialized: true,
        );
      } else {
        // User is not logged in
        state = state.copyWith(
          isAuthenticated: false,
          isLoading: false,
          isInitialized: true,
        );
      }
    } catch (e) {
      if (!mounted) return;
      state = state.copyWith(
        error: _mapErrorMessage(e),
        isLoading: false,
        isInitialized: true,
      );
    }
  }

  Future<void> login(LoginRequest request) =>
      _signIn(() => _authRepository.login(request));

  Future<void> register(RegisterRequest request) =>
      _signIn(() => _authRepository.register(request));

  Future<void> loginWithGoogle() => _signIn(_authRepository.loginWithGoogle);

  Future<void> loginWithApple() => _signIn(_authRepository.loginWithApple);

  Future<void> loginWithFacebook() =>
      _signIn(_authRepository.loginWithFacebook);

  Future<void> loginWithPhone() => _signIn(_authRepository.loginWithPhone);

  /// Runs [request] and saves the session it returns.
  Future<void> _signIn(Future<AuthResponse> Function() request) async {
    state = state.copyWith(isLoading: true, clearError: true);

    try {
      final response = await request();

      await _secureStorage.saveAccessToken(response.accessToken);
      await _secureStorage.saveRefreshToken(response.refreshToken);
      await _secureStorage.saveUserData(response.user);

      state = state.copyWith(
        isAuthenticated: true,
        user: response.user,
        accessToken: response.accessToken,
        refreshToken: response.refreshToken,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(error: _mapErrorMessage(e), isLoading: false);
    }
  }

  /// Throws when the change could not be saved.
  Future<void> updateProfile(UserEntity user) async {
    final saved = await _authRepository.updateProfile(user);
    await _secureStorage.saveUserData(saved);
    state = state.copyWith(user: saved);
  }

  /// Deletes the account and signs out. Throws when it could not be deleted.
  Future<void> deleteAccount() async {
    await _authRepository.deleteAccount();
    await clearAuthenticationState();
  }

  /// Ends the session on this device.
  Future<void> clearAuthenticationState() async {
    try {
      // Clear secure storage
      await _secureStorage.clearAll();

      // Reset state to initial
      state = const AuthState(
        isAuthenticated: false,
        isLoading: false,
        isInitialized: true,
      );
    } catch (e) {
      state = state.copyWith(error: _mapErrorMessage(e));
    }
  }

  /// Clear error message
  void clearError() {
    state = state.copyWith(clearError: true);
  }
}
