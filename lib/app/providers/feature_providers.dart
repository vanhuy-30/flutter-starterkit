import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:flutter_starter_kit/app/providers/core_providers.dart';
import 'package:flutter_starter_kit/core/di/di_providers.dart';
import 'package:flutter_starter_kit/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:flutter_starter_kit/features/auth/data/repositories/user_repository_impl.dart';
import 'package:flutter_starter_kit/features/auth/domain/entities/user_entity.dart';
import 'package:flutter_starter_kit/features/auth/domain/models/auth_state.dart';
import 'package:flutter_starter_kit/features/auth/domain/repositories/auth_repository.dart';
import 'package:flutter_starter_kit/features/auth/domain/repositories/user_repository.dart';
import 'package:flutter_starter_kit/features/auth/presentation/state/auth_notifier.dart';
import 'package:flutter_starter_kit/features/onboarding/data/repositories/onboarding_repository_impl.dart';
import 'package:flutter_starter_kit/features/onboarding/domain/models/onboarding_state.dart';
import 'package:flutter_starter_kit/features/onboarding/domain/repositories/onboarding_repository.dart';
import 'package:flutter_starter_kit/features/onboarding/domain/usecases/complete_onboarding_usecase.dart';
import 'package:flutter_starter_kit/features/onboarding/domain/usecases/get_onboarding_status_usecase.dart';
import 'package:flutter_starter_kit/features/onboarding/domain/usecases/save_goals_usecase.dart';
import 'package:flutter_starter_kit/features/onboarding/domain/usecases/save_interests_usecase.dart';
import 'package:flutter_starter_kit/features/onboarding/presentation/state/onboarding_notifier.dart';
import 'package:flutter_starter_kit/features/settings/data/repositories/session_repository_impl.dart';
import 'package:flutter_starter_kit/features/settings/domain/models/settings_state.dart';
import 'package:flutter_starter_kit/features/settings/domain/repositories/session_repository.dart';
import 'package:flutter_starter_kit/features/settings/domain/usecases/logout_usecase.dart';
import 'package:flutter_starter_kit/features/settings/presentation/state/settings_notifier.dart';

/// Auth feature providers
final authRepositoryProvider = Provider<AuthRepository>((ref) {
  final apiService = ref.watch(apiServiceProvider);
  return AuthRepositoryImpl(apiService);
});

final authNotifierProvider = StateNotifierProvider<AuthNotifier, AuthState>((
  ref,
) {
  final authRepository = ref.watch(authRepositoryProvider);
  final secureStorage = ref.watch(secureStorageServiceProvider);
  final notifier = AuthNotifier(authRepository, secureStorage);
  ref.listen(sessionExpiredProvider, (_, _) {
    unawaited(notifier.clearAuthenticationState());
  });
  return notifier;
});

final isAuthenticatedProvider = Provider<bool>((ref) {
  return ref.watch(authNotifierProvider).isAuthenticated;
});

final currentUserProvider = Provider<UserEntity?>((ref) {
  return ref.watch(authNotifierProvider).user;
});

final userRepositoryProvider = Provider<UserRepository>((ref) {
  final hiveService = ref.watch(hiveServiceProvider);
  return UserRepositoryImpl(hiveService);
});

/// Onboarding feature providers
final onboardingRepositoryProvider = Provider<OnboardingRepository>((ref) {
  final preferencesService = ref.watch(preferencesServiceProvider);
  return OnboardingRepositoryImpl(preferencesService);
});

final getOnboardingStatusUseCaseProvider = Provider<GetOnboardingStatusUseCase>(
  (ref) {
    final repository = ref.watch(onboardingRepositoryProvider);
    return GetOnboardingStatusUseCase(repository);
  },
);

final completeOnboardingUseCaseProvider = Provider<CompleteOnboardingUseCase>((
  ref,
) {
  final repository = ref.watch(onboardingRepositoryProvider);
  return CompleteOnboardingUseCase(repository);
});

final saveInterestsUseCaseProvider = Provider<SaveInterestsUseCase>((ref) {
  final repository = ref.watch(onboardingRepositoryProvider);
  return SaveInterestsUseCase(repository);
});

final saveGoalsUseCaseProvider = Provider<SaveGoalsUseCase>((ref) {
  final repository = ref.watch(onboardingRepositoryProvider);
  return SaveGoalsUseCase(repository);
});

final onboardingNotifierProvider =
    StateNotifierProvider<OnboardingNotifier, OnboardingState>((ref) {
      return OnboardingNotifier(
        ref.watch(getOnboardingStatusUseCaseProvider),
        ref.watch(completeOnboardingUseCaseProvider),
        ref.watch(saveInterestsUseCaseProvider),
        ref.watch(saveGoalsUseCaseProvider),
      );
    });

/// Settings feature providers
final sessionRepositoryProvider = Provider<SessionRepository>((ref) {
  final authRepository = ref.watch(authRepositoryProvider);
  final secureStorageService = ref.watch(secureStorageServiceProvider);
  return SessionRepositoryImpl(authRepository, secureStorageService);
});

final logoutUseCaseProvider = Provider<LogoutUseCase>((ref) {
  final sessionRepository = ref.watch(sessionRepositoryProvider);
  return LogoutUseCase(sessionRepository);
});

final settingsNotifierProvider =
    StateNotifierProvider<SettingsNotifier, SettingsState>((ref) {
      return SettingsNotifier(
        logoutUseCase: ref.watch(logoutUseCaseProvider),
        clearAuthState: () =>
            ref.read(authNotifierProvider.notifier).clearAuthenticationState(),
      );
    });
