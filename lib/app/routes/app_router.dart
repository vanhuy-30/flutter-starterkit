import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_starter_kit/app/routes/route_guard.dart';
import 'package:flutter_starter_kit/app/routes/route_paths.dart';
import 'package:flutter_starter_kit/features/auth/presentation/pages/forgot_password_page.dart';
import 'package:flutter_starter_kit/features/auth/presentation/pages/login_page.dart';
import 'package:flutter_starter_kit/features/auth/presentation/pages/register_page.dart';
import 'package:flutter_starter_kit/features/auth/presentation/state/auth_providers.dart';
import 'package:flutter_starter_kit/features/home/presentation/pages/home_page.dart';
import 'package:flutter_starter_kit/features/main/presentation/pages/main_shell_page.dart';
import 'package:flutter_starter_kit/features/notifications/presentation/pages/notifications_page.dart';
import 'package:flutter_starter_kit/features/onboarding/presentation/pages/onboarding_page.dart';
import 'package:flutter_starter_kit/features/search/presentation/pages/search_page.dart';
import 'package:flutter_starter_kit/features/settings/presentation/pages/about_page.dart';
import 'package:flutter_starter_kit/features/settings/presentation/pages/change_password_page.dart';
import 'package:flutter_starter_kit/features/settings/presentation/pages/delete_account_page.dart';
import 'package:flutter_starter_kit/features/settings/presentation/pages/edit_profile_page.dart';
import 'package:flutter_starter_kit/features/settings/presentation/pages/legal_page.dart';
import 'package:flutter_starter_kit/features/settings/presentation/pages/settings_page.dart';
import 'package:flutter_starter_kit/features/tasks/presentation/pages/task_page.dart';
import 'package:flutter_starter_kit/shared/pages/components_page.dart';
import 'package:flutter_starter_kit/shared/pages/not_found_page.dart';
import 'package:flutter_starter_kit/shared/pages/splash_page.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

final navigatorKey = GlobalKey<NavigatorState>();

/// The app-wide router. Redirects are re-evaluated on every session change.
final appRouterProvider = Provider<GoRouter>((ref) {
  final sessionChanges = ValueNotifier<int>(0);
  ref.listen(
    authNotifierProvider.select(
      (auth) => (auth.isInitialized, auth.isAuthenticated),
    ),
    (_, _) => sessionChanges.value++,
  );

  final router = GoRouter(
    navigatorKey: navigatorKey,
    initialLocation: Routes.splash,
    refreshListenable: sessionChanges,
    redirect: (_, state) => RouteGuard(ref).redirect(state),
    routes: [
      GoRoute(
        path: Routes.splash,
        name: 'splash',
        builder: (context, state) => const SplashPage(),
      ),
      GoRoute(
        path: Routes.onboarding,
        name: 'onboarding',
        builder: (context, state) => OnboardingPage(
          onComplete: () {
            context.go(Routes.login);
          },
        ),
      ),
      GoRoute(
        path: Routes.login,
        name: 'login',
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: Routes.register,
        name: 'register',
        builder: (context, state) => const RegisterPage(),
      ),
      GoRoute(
        path: Routes.forgotPassword,
        name: 'forgotPassword',
        builder: (context, state) => const ForgotPasswordPage(),
      ),
      GoRoute(
        path: Routes.terms,
        name: 'terms',
        builder: (context, state) => const LegalPage.terms(),
      ),
      GoRoute(
        path: Routes.privacy,
        name: 'privacy',
        builder: (context, state) => const LegalPage.privacy(),
      ),
      GoRoute(
        path: Routes.about,
        name: 'about',
        builder: (context, state) => const AboutPage(),
      ),
      GoRoute(
        path: Routes.notifications,
        name: 'notifications',
        builder: (context, state) => const NotificationsPage(),
      ),
      if (kDebugMode)
        GoRoute(
          path: Routes.components,
          name: 'components',
          builder: (context, state) => const ComponentsPage(),
        ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            MainShellPage(navigationShell: navigationShell),
        branches: [
          // Home tab
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Routes.home,
                name: 'home',
                builder: (context, state) => const HomePage(),
                routes: [
                  GoRoute(
                    path: 'task/:id',
                    name: 'task',
                    // Covers the navigation bar.
                    parentNavigatorKey: navigatorKey,
                    builder: (context, state) =>
                        TaskPage(taskId: state.pathParameters['id']!),
                  ),
                ],
              ),
            ],
          ),
          // Search tab
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Routes.search,
                name: 'search',
                builder: (context, state) => const SearchPage(),
              ),
            ],
          ),
          // Settings tab
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Routes.settings,
                name: 'settings',
                builder: (context, state) => const SettingsPage(),
                routes: [
                  GoRoute(
                    path: 'profile',
                    name: 'editProfile',
                    parentNavigatorKey: navigatorKey,
                    builder: (context, state) => const EditProfilePage(),
                  ),
                  GoRoute(
                    path: 'password',
                    name: 'changePassword',
                    parentNavigatorKey: navigatorKey,
                    builder: (context, state) => const ChangePasswordPage(),
                  ),
                  GoRoute(
                    path: 'delete-account',
                    name: 'deleteAccount',
                    parentNavigatorKey: navigatorKey,
                    builder: (context, state) => const DeleteAccountPage(),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    ],
    errorBuilder: (context, state) => const NotFoundPage(),
  );

  ref.onDispose(() {
    router.dispose();
    sessionChanges.dispose();
  });
  return router;
});
