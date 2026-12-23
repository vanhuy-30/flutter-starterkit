import 'package:flutter_starter_kit/core/error/error_handler.dart';
import 'package:flutter_starter_kit/core/error/exceptions.dart';
import 'package:flutter_starter_kit/core/error/failures.dart';
import 'package:flutter_starter_kit/features/auth/domain/models/auth_exception.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ErrorHandler.handleError maps each AppException to its Failure', () {
    final cases = <AppException, TypeMatcher<Failure>>{
      const ServerException(message: 'm'): isA<ServerFailure>(),
      const NetworkException(message: 'm'): isA<NetworkFailure>(),
      const CacheException(message: 'm'): isA<CacheFailure>(),
      const ValidationException(message: 'm'): isA<ValidationFailure>(),
      const AuthenticationException(message: 'm'): isA<AuthenticationFailure>(),
      const AuthorizationException(message: 'm'): isA<AuthorizationFailure>(),
      const TimeoutException(message: 'm'): isA<TimeoutFailure>(),
      const NotFoundException(message: 'm'): isA<NotFoundFailure>(),
      const NoInternetException(): isA<NoInternetFailure>(),
      const ParsingException(message: 'm'): isA<ParsingFailure>(),
    };

    cases.forEach((exception, matcher) {
      test('${exception.runtimeType}', () {
        expect(ErrorHandler.handleError(exception), matcher);
      });
    });
  });

  test('getErrorMessage hides server details from the user', () {
    expect(
      ErrorHandler.getErrorMessage(
        const ServerFailure(message: 'NullPointerException at Foo.java:12'),
      ),
      // Without loaded translations, tr() returns the key.
      'error_server',
    );
  });

  test('isRetryable is true for transient failures only', () {
    expect(
      ErrorHandler.isRetryable(const TimeoutFailure(message: 'm')),
      isTrue,
    );
    expect(ErrorHandler.isRetryable(const NoInternetFailure()), isTrue);
    expect(
      ErrorHandler.isRetryable(const ValidationFailure(message: 'm')),
      isFalse,
    );
  });

  test('auth exceptions surface their message without a technical prefix', () {
    expect(
      ErrorHandler.getMessageFromError(
        const AuthServerException(message: 'Wrong email or password'),
      ),
      'Wrong email or password',
    );
  });
}
