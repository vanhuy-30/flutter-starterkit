import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:jwt_decoder/jwt_decoder.dart';
import 'package:local_auth/local_auth.dart';
import 'dart:async';

class SecurityService {
  final FlutterSecureStorage _secureStorage = const FlutterSecureStorage();
  final LocalAuthentication _localAuth = LocalAuthentication();

  // Rate limiting
  final Map<String, List<DateTime>> _attempts = {};
  final int _maxAttempts = 5;
  final Duration _lockoutDuration = const Duration(minutes: 15);

  // Secure storage operations. The Keychain and Android Keystore encrypt the
  // values, so they are stored as given.
  Future<void> saveSecureData(String key, String value) async {
    try {
      await _secureStorage.write(key: key, value: value);
    } catch (e) {
      debugPrint('Failed to save secure data: $e');
      rethrow;
    }
  }

  Future<String?> getSecureData(String key) async {
    try {
      return await _secureStorage.read(key: key);
    } catch (e) {
      debugPrint('Failed to get secure data: $e');
      rethrow;
    }
  }

  Future<void> deleteSecureData(String key) async {
    try {
      await _secureStorage.delete(key: key);
    } catch (e) {
      debugPrint('Failed to delete secure data: $e');
      rethrow;
    }
  }

  // Token management
  Future<void> saveAuthToken(String token) async {
    await saveSecureData('auth_token', token);
  }

  Future<String?> getAuthToken() async {
    return getSecureData('auth_token');
  }

  Future<void> deleteAuthToken() async {
    await deleteSecureData('auth_token');
  }

  // Token validation
  bool isTokenValid(String token) {
    try {
      return !JwtDecoder.isExpired(token);
    } catch (e) {
      debugPrint('Failed to validate token: $e');
      return false;
    }
  }

  // Input validation
  bool isValidEmail(String email) {
    try {
      final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
      return emailRegex.hasMatch(email);
    } catch (e) {
      debugPrint('Failed to validate email: $e');
      return false;
    }
  }

  bool isValidPassword(String password) {
    try {
      // Password should be at least 8 characters long
      // and contain at least one uppercase letter, one lowercase letter,
      // one number and one special character
      final passwordRegex = RegExp(
        r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$',
      );
      return passwordRegex.hasMatch(password);
    } catch (e) {
      debugPrint('Failed to validate password: $e');
      return false;
    }
  }

  // Rate limiting
  bool isRateLimited(String key) {
    final now = DateTime.now();
    _attempts[key] ??= [];

    // Remove old attempts
    _attempts[key]!.removeWhere(
      (attempt) => now.difference(attempt) > _lockoutDuration,
    );

    return _attempts[key]!.length >= _maxAttempts;
  }

  void recordAttempt(String key) {
    _attempts[key] ??= [];
    _attempts[key]!.add(DateTime.now());
  }

  Duration getRemainingLockoutTime(String key) {
    if (!isRateLimited(key)) return Duration.zero;

    final oldestAttempt = _attempts[key]!.reduce(
      (a, b) => a.isBefore(b) ? a : b,
    );

    final lockoutEnd = oldestAttempt.add(_lockoutDuration);
    final now = DateTime.now();

    return lockoutEnd.isAfter(now) ? lockoutEnd.difference(now) : Duration.zero;
  }

  // Biometric authentication
  Future<bool> authenticateWithBiometrics() async {
    try {
      if (isRateLimited('biometric')) {
        debugPrint('Biometric authentication is rate limited');
        return false;
      }

      final canCheckBiometrics = await _localAuth.canCheckBiometrics;
      final isDeviceSupported = await _localAuth.isDeviceSupported();

      if (!canCheckBiometrics || !isDeviceSupported) {
        return false;
      }

      final result = await _localAuth.authenticate(
        localizedReason: 'Please authenticate to continue',
        options: const AuthenticationOptions(
          stickyAuth: true,
          biometricOnly: true,
        ),
      );

      if (!result) {
        recordAttempt('biometric');
      }

      return result;
    } catch (e) {
      debugPrint('Failed to authenticate with biometrics: $e');
      recordAttempt('biometric');
      return false;
    }
  }

  // Check available biometric types
  Future<List<BiometricType>> getAvailableBiometrics() async {
    try {
      return await _localAuth.getAvailableBiometrics();
    } catch (e) {
      debugPrint('Failed to get available biometrics: $e');
      return [];
    }
  }

  // Check if device supports biometrics
  Future<bool> isBiometricsSupported() async {
    try {
      return await _localAuth.isDeviceSupported();
    } catch (e) {
      debugPrint('Failed to check biometrics support: $e');
      return false;
    }
  }
}
