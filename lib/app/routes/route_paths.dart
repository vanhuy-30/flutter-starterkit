class Routes {
  Routes._();

  static const splash = '/splash';
  static const onboarding = '/onboarding';
  static const login = '/login';
  static const register = '/register';
  static const forgotPassword = '/forgot-password';
  static const terms = '/terms';
  static const privacy = '/privacy';
  static const about = '/about';

  static const home = '/home';
  static const search = '/search';
  static const settings = '/settings';
  static const editProfile = '$settings/profile';
  static const changePassword = '$settings/password';
  static const deleteAccount = '$settings/delete-account';
  static const notifications = '/notifications';

  static String task(String id) => '$home/task/${Uri.encodeComponent(id)}';

  /// Gallery of the design system, only in debug builds.
  static const components = '/components';
}
