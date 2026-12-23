import 'package:freezed_annotation/freezed_annotation.dart';

part 'onboarding_errors.freezed.dart';

/// Base class for all onboarding errors
abstract class OnboardingError {
  const OnboardingError();
}

/// Error when unable to save onboarding state
@freezed
abstract class OnboardingSaveError extends OnboardingError
    with _$OnboardingSaveError {
  const OnboardingSaveError._();

  const factory OnboardingSaveError({
    required String message,
    String? details,
  }) = _OnboardingSaveError;
}

/// Error when unable to load onboarding state
@freezed
abstract class OnboardingLoadError extends OnboardingError
    with _$OnboardingLoadError {
  const OnboardingLoadError._();

  const factory OnboardingLoadError({
    required String message,
    String? details,
  }) = _OnboardingLoadError;
}

/// Error when unable to save interests
@freezed
abstract class InterestsSaveError extends OnboardingError
    with _$InterestsSaveError {
  const InterestsSaveError._();

  const factory InterestsSaveError({required String message, String? details}) =
      _InterestsSaveError;
}

extension OnboardingErrorExtension on OnboardingError {
  /// Translation key of the message for the user.
  String get messageKey => this is OnboardingLoadError
      ? 'onboarding_load_error'
      : 'onboarding_save_error';
}
