import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_starter_kit/app/providers/core_providers.dart';
import 'package:flutter_starter_kit/app/routes/route_paths.dart';
import 'package:flutter_starter_kit/features/auth/presentation/state/auth_providers.dart';
import 'package:go_router/go_router.dart';

/// Decides which pages the user may open.
class RouteGuard {
  static const _fromParam = 'from';

  /// Pages that need a signed-in user. Add your own pages here.
  static const _protectedRoutes = {Routes.home, Routes.search, Routes.settings};

  final Ref _ref;

  const RouteGuard(this._ref);

  /// Returns where to go instead, or null to allow the page.
  String? redirect(GoRouterState state) {
    final location = state.uri.path;

    if (!_ref.read(preferencesServiceProvider).getOnboardingCompleted()) {
      return location == Routes.onboarding ? null : Routes.onboarding;
    }

    final auth = _ref.read(authNotifierProvider);

    // Wait on the splash page until the saved session has been read, and
    // remember where the user was heading.
    if (!auth.isInitialized) {
      if (location == Routes.splash) return null;
      return Uri(
        path: Routes.splash,
        queryParameters: {_fromParam: state.uri.toString()},
      ).toString();
    }

    if (location == Routes.splash) {
      if (!auth.isAuthenticated) return Routes.login;
      return state.uri.queryParameters[_fromParam] ?? Routes.home;
    }

    if (!auth.isAuthenticated) {
      final needsLogin =
          location == Routes.onboarding || _protectedRoutes.contains(location);
      return needsLogin ? Routes.login : null;
    }

    if (location == Routes.login || location == Routes.register) {
      return Routes.home;
    }

    return null;
  }
}
