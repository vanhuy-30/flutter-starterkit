import 'dart:math';

import 'package:material_ui/material_ui.dart';

extension StringExtension on String {
  String capitalize() {
    if (isEmpty) return this;
    return '${this[0].toUpperCase()}${substring(1)}';
  }
}

extension NullableStringExtension on String? {
  bool get isNullOrEmpty => this == null || this!.isEmpty;
  bool get isNotNullOrEmpty => !isNullOrEmpty;
  String orEmpty() => this ?? '';
}

extension BuildContextExtension on BuildContext {
  double get screenWidth => MediaQuery.sizeOf(this).width;
  double get screenHeight => MediaQuery.sizeOf(this).height;

  bool get isMobile => screenWidth < 600;
  bool get isTablet => screenWidth >= 600 && screenWidth < 1200;
  bool get isDesktop => screenWidth >= 1200;

  bool get isDarkMode => Theme.of(this).brightness == Brightness.dark;

  void showSnackBar(String message, {Duration? duration}) =>
      ScaffoldMessenger.of(this).showMessage(message, duration: duration);

  void hideKeyboard() => FocusScope.of(this).unfocus();
}

extension ScaffoldMessengerExtension on ScaffoldMessengerState {
  /// Replaces the message on screen, if there is one.
  void showMessage(String message, {Duration? duration}) {
    hideCurrentSnackBar();
    showSnackBar(
      SnackBar(
        content: Text(message),
        duration: duration ?? const Duration(seconds: 3),
      ),
    );
  }
}

extension DateTimeExtension on DateTime {
  bool get isToday => _isSameDay(DateTime.now());

  bool get isYesterday {
    final now = DateTime.now();
    return _isSameDay(DateTime(now.year, now.month, now.day - 1));
  }

  bool _isSameDay(DateTime other) =>
      year == other.year && month == other.month && day == other.day;
}

extension DoubleExtension on double {
  double roundTo(int places) {
    final factor = pow(10.0, places);
    return (this * factor).round() / factor;
  }
}
