import 'package:flutter_riverpod/legacy.dart';
import 'package:flutter_starter_kit/core/error/error_handler.dart';
import 'package:flutter_starter_kit/features/settings/domain/models/settings_state.dart';
import 'package:flutter_starter_kit/features/settings/domain/usecases/logout_usecase.dart';

class SettingsNotifier extends StateNotifier<SettingsState> {
  final LogoutUseCase _logoutUseCase;
  final Future<void> Function() _clearAuthState;

  SettingsNotifier({
    required this._logoutUseCase,
    required this._clearAuthState,
  }) : super(const SettingsState());

  /// Signs out. The router then opens the login page.
  Future<void> logout() async {
    state = const SettingsState(isLoading: true);

    try {
      await _logoutUseCase();
      await _clearAuthState();
      state = const SettingsState();
    } catch (e) {
      state = SettingsState(error: ErrorHandler.getMessageFromError(e));
    }
  }
}
