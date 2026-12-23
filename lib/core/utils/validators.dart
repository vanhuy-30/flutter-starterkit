import 'package:easy_localization/easy_localization.dart';

/// Form validators. They return the error to show, or null for valid values.
class Validators {
  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'please_enter_email'.tr();
    }
    if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
      return 'invalid_email'.tr();
    }
    return null;
  }

  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'please_enter_password'.tr();
    }
    if (value.length < 6) {
      return 'password_min_length'.tr();
    }
    return null;
  }

  static String? validatePhone(String? value) {
    if (value == null || value.isEmpty) {
      return 'please_enter_phone'.tr();
    }
    if (!RegExp(r'^[0-9+\-\s()]+$').hasMatch(value)) {
      return 'invalid_phone'.tr();
    }
    return null;
  }

  static String? validateName(String? value) {
    if (value == null || value.isEmpty) {
      return 'please_enter_name'.tr();
    }
    if (value.length < 2) {
      return 'name_min_length'.tr();
    }
    return null;
  }

  static String? validateConfirmPassword(String? value, {String? password}) {
    if (value == null || value.isEmpty) {
      return 'please_confirm_password'.tr();
    }
    if (password != null && value != password) {
      return 'passwords_not_match'.tr();
    }
    return null;
  }
}
