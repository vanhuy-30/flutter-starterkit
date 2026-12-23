import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:flutter_starter_kit/features/auth/domain/models/login_request.dart';
import 'package:flutter_starter_kit/features/auth/presentation/state/auth_notifier.dart';
import 'package:flutter_starter_kit/features/auth/presentation/state/auth_providers.dart';

class LoginState {
  final bool isLoading;
  final bool obscurePassword;
  final String? error;
  final TextEditingController usernameController;
  final TextEditingController passwordController;

  const LoginState({
    this.isLoading = false,
    this.obscurePassword = true,
    this.error,
    required this.usernameController,
    required this.passwordController,
  });

  LoginState copyWith({
    bool? isLoading,
    bool? obscurePassword,
    String? error,
    TextEditingController? usernameController,
    TextEditingController? passwordController,
  }) {
    return LoginState(
      isLoading: isLoading ?? this.isLoading,
      obscurePassword: obscurePassword ?? this.obscurePassword,
      error: error,
      usernameController: usernameController ?? this.usernameController,
      passwordController: passwordController ?? this.passwordController,
    );
  }
}

class LoginNotifier extends StateNotifier<LoginState> {
  final Ref _ref;

  LoginNotifier(this._ref)
    : super(
        LoginState(
          usernameController: TextEditingController(),
          passwordController: TextEditingController(),
        ),
      );

  void togglePasswordVisibility() {
    state = state.copyWith(obscurePassword: !state.obscurePassword);
  }

  Future<void> login() async {
    if (state.usernameController.text.isEmpty ||
        state.passwordController.text.isEmpty) {
      return;
    }

    final request = LoginRequest(
      username: state.usernameController.text,
      password: state.passwordController.text,
    );
    await _run((auth) => auth.login(request));
  }

  Future<void> loginWithGoogle() => _run((auth) => auth.loginWithGoogle());

  Future<void> loginWithFacebook() => _run((auth) => auth.loginWithFacebook());

  Future<void> loginWithApple() => _run((auth) => auth.loginWithApple());

  Future<void> loginWithPhone() => _run((auth) => auth.loginWithPhone());

  /// Runs a sign-in and mirrors its outcome into this page's state.
  ///
  /// [AuthNotifier] reports failures through its state instead of throwing.
  Future<void> _run(Future<void> Function(AuthNotifier auth) signIn) async {
    state = state.copyWith(isLoading: true);
    await signIn(_ref.read(authNotifierProvider.notifier));

    // A successful sign-in navigates away, which disposes this notifier.
    if (!mounted) return;
    state = state.copyWith(
      isLoading: false,
      error: _ref.read(authNotifierProvider).error,
    );
  }

  @override
  void dispose() {
    state.usernameController.dispose();
    state.passwordController.dispose();
    super.dispose();
  }
}

// autoDispose so that the typed password does not outlive the login page.
final loginNotifierProvider =
    StateNotifierProvider.autoDispose<LoginNotifier, LoginState>((ref) {
      return LoginNotifier(ref);
    });
