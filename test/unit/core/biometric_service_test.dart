import 'package:flutter_starter_kit/core/services/biometric_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:local_auth_platform_interface/local_auth_platform_interface.dart';

class _CanceledLocalAuth extends LocalAuthPlatform {
  @override
  Future<bool> authenticate({
    required String localizedReason,
    required Iterable<AuthMessages> authMessages,
    AuthenticationOptions options = const AuthenticationOptions(),
  }) async {
    throw const LocalAuthException(code: LocalAuthExceptionCode.userCanceled);
  }
}

void main() {
  test('authenticate returns false when the user cancels', () async {
    LocalAuthPlatform.instance = _CanceledLocalAuth();

    final result = await BiometricService().authenticate(
      localizedReason: 'Sign in',
    );

    expect(result, isFalse);
  });
}
