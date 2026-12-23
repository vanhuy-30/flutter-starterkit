import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_starter_kit/app/routes/route_paths.dart';
import 'package:flutter_starter_kit/core/services/preferences_service.dart';
import 'package:flutter_starter_kit/features/auth/presentation/state/auth_providers.dart';

/// Guard result types
enum GuardResult {
  allow, // Allow access
  redirect, // Redirect to another route
  block, // Block access
}

/// Guard check result with action and message
class GuardCheckResult {
  final GuardResult result;
  final String? redirectPath;
  final String? message;

  const GuardCheckResult({
    required this.result,
    this.redirectPath,
    this.message,
  });

  const GuardCheckResult.allow() : this(result: GuardResult.allow);
  const GuardCheckResult.redirect(String path, {String? message})
      : this(
            result: GuardResult.redirect, redirectPath: path, message: message);
  const GuardCheckResult.block({String? message})
      : this(result: GuardResult.block, message: message);
}

/// Base class for all guards
abstract class BaseGuard {
  String get name;
  int get priority; // Lower number = higher priority

  Future<GuardCheckResult> checkAccess(
    BuildContext context,
    GoRouterState state,
    String route,
  );

  bool appliesTo(String route);
}

/// Authentication guard - checks if user is logged in
class AuthGuard extends BaseGuard {
  @override
  String get name => 'AuthGuard';

  @override
  int get priority => 1;

  /// Check if user is logged in using context
  bool isLoggedIn(BuildContext context) {
    try {
      final container = ProviderScope.containerOf(context);
      final authState = container.read(authNotifierProvider);
      return authState.isAuthenticated;
    } catch (e) {
      // If there's any error accessing auth state, assume not logged in
      return false;
    }
  }

  /// Whether the saved session has been read from secure storage
  bool isSessionKnown(BuildContext context) {
    return ProviderScope.containerOf(context)
        .read(authNotifierProvider)
        .isInitialized;
  }

  /// Check if onboarding is completed
  bool get isOnboardingCompleted {
    return PreferencesService().getOnboardingCompleted();
  }

  @override
  bool appliesTo(String route) {
    // Routes that require authentication
    final protectedRoutes = {
      Routes.home,
      Routes.search,
      Routes.settings,
      Routes.profile,
      Routes.language,
    };
    return protectedRoutes.contains(route);
  }

  @override
  Future<GuardCheckResult> checkAccess(
    BuildContext context,
    GoRouterState state,
    String route,
  ) async {
    if (!isLoggedIn(context)) {
      return const GuardCheckResult.redirect(
        Routes.login,
        message: 'You need to login to access this page',
      );
    }

    return const GuardCheckResult.allow();
  }
}

/// Route guard manager - manages all guards
class RouteGuard {
  RouteGuard._();

  static final RouteGuard _instance = RouteGuard._();
  static RouteGuard get instance => _instance;

  static const _fromParam = 'from';

  // List of all guards
  final List<BaseGuard> _guards = [
    AuthGuard(),
  ];

  /// Redirect function for GoRouter (handles sync guards only)
  String? redirect(BuildContext context, GoRouterState state) {
    final location = state.uri.path;
    final authGuard = AuthGuard();

    if (!authGuard.isOnboardingCompleted) {
      return location == Routes.onboarding ? null : Routes.onboarding;
    }

    // Wait on the splash page until the saved session has been read, and
    // remember where the user was heading.
    if (!authGuard.isSessionKnown(context)) {
      if (location == Routes.splash) return null;
      return Uri(
        path: Routes.splash,
        queryParameters: {_fromParam: state.uri.toString()},
      ).toString();
    }

    final isLoggedIn = authGuard.isLoggedIn(context);

    if (location == Routes.splash) {
      if (!isLoggedIn) return Routes.login;
      return state.uri.queryParameters[_fromParam] ?? Routes.home;
    }

    if (!isLoggedIn) {
      final needsLogin =
          location == Routes.onboarding || authGuard.appliesTo(location);
      return needsLogin ? Routes.login : null;
    }

    if (location == Routes.login || location == Routes.register) {
      return Routes.home;
    }

    return null;
  }

  /// Navigate with guard check
  Future<void> navigateWithGuard(
    BuildContext context,
    String route, {
    Object? extra,
  }) async {
    final result = await _checkAllGuards(context, route);

    if (!context.mounted) return;

    if (result.result == GuardResult.allow) {
      context.go(route, extra: extra);
    } else if (result.result == GuardResult.redirect) {
      context.go(result.redirectPath!, extra: extra);
    } else if (result.result == GuardResult.block) {
      if (result.message != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(result.message!)),
        );
      }
    }
  }

  /// Push with guard check
  Future<void> pushWithGuard(
    BuildContext context,
    String route, {
    Object? extra,
  }) async {
    final result = await _checkAllGuards(context, route);

    if (!context.mounted) return;

    if (result.result == GuardResult.allow) {
      unawaited(context.push(route, extra: extra));
    } else if (result.result == GuardResult.redirect) {
      context.go(result.redirectPath!, extra: extra);
    } else if (result.result == GuardResult.block) {
      if (result.message != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(result.message!)),
        );
      }
    }
  }

  /// Check all guards for a route
  Future<GuardCheckResult> _checkAllGuards(
    BuildContext context,
    String route,
  ) async {
    // Sort guards by priority
    final sortedGuards = List<BaseGuard>.from(_guards)
      ..sort((a, b) => a.priority.compareTo(b.priority));

    // Check each guard
    for (final guard in sortedGuards) {
      if (guard.appliesTo(route)) {
        final result = await guard.checkAccess(
          context,
          GoRouterState.of(context),
          route,
        );

        if (result.result != GuardResult.allow) {
          return result;
        }
      }
    }

    return const GuardCheckResult.allow();
  }

  /// Add new guard
  void addGuard(BaseGuard guard) {
    _guards.add(guard);
  }

  /// Remove guard by name
  void removeGuard(String guardName) {
    _guards.removeWhere((guard) => guard.name == guardName);
  }
}
