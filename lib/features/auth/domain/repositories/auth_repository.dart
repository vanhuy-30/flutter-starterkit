import 'package:flutter_starter_kit/features/auth/domain/entities/user_entity.dart';
import 'package:flutter_starter_kit/features/auth/domain/models/login_request.dart';
import 'package:flutter_starter_kit/features/auth/domain/models/register_request.dart';
import 'package:flutter_starter_kit/features/auth/domain/models/auth_response.dart';

abstract class AuthRepository {
  Future<AuthResponse> login(LoginRequest request);
  Future<AuthResponse> register(RegisterRequest request);
  Future<AuthResponse> loginWithGoogle();
  Future<AuthResponse> loginWithFacebook();
  Future<AuthResponse> loginWithApple();
  Future<AuthResponse> loginWithPhone();
  Future<AuthResponse> refreshToken(String refreshToken);
  Future<void> logout();

  /// Sends a code to [email] that allows a new password.
  Future<void> requestPasswordReset(String email);
  Future<void> resetPassword({
    required String email,
    required String code,
    required String newPassword,
  });

  /// Throws when [currentPassword] is wrong.
  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
  });

  /// Deletes the account and all its data for good.
  Future<void> deleteAccount();

  /// Returns the user as saved by the server.
  Future<UserEntity> updateProfile(UserEntity user);
}
