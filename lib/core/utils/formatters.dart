import 'package:easy_localization/easy_localization.dart';

/// Formats values for display. Pass [Locale.toString] of the active locale to
/// follow the language of the app.
class Formatters {
  Formatters._();

  /// `currency(1234.5, locale: 'en_US', symbol: r'$')` gives `$1,234.50`.
  static String currency(
    num amount, {
    required String locale,
    String? symbol,
    int? decimalDigits,
  }) {
    return NumberFormat.currency(
      locale: locale,
      symbol: symbol,
      decimalDigits: decimalDigits,
    ).format(amount);
  }

  static String number(num value, {String? locale, int decimalDigits = 0}) {
    return NumberFormat.decimalPatternDigits(
      locale: locale,
      decimalDigits: decimalDigits,
    ).format(value);
  }

  /// `percentage(0.256)` gives `25.6%`.
  static String percentage(
    double fraction, {
    String? locale,
    int decimalDigits = 1,
  }) {
    return NumberFormat.decimalPercentPattern(
      locale: locale,
      decimalDigits: decimalDigits,
    ).format(fraction);
  }

  static String date(DateTime date, {String? locale}) =>
      DateFormat.yMd(locale).format(date);

  static String dateTime(DateTime date, {String? locale}) =>
      DateFormat.yMd(locale).add_Hm().format(date);

  static String time(DateTime date, {String? locale}) =>
      DateFormat.Hm(locale).format(date);

  /// "5 minutes ago" in the language of the app.
  static String relativeTime(DateTime date, {DateTime? now}) {
    final difference = (now ?? DateTime.now()).difference(date);
    if (difference.inDays > 0) return 'days_ago'.plural(difference.inDays);
    if (difference.inHours > 0) return 'hours_ago'.plural(difference.inHours);
    if (difference.inMinutes > 0) {
      return 'minutes_ago'.plural(difference.inMinutes);
    }
    return 'just_now'.tr();
  }

  static String fileSize(int bytes) {
    const units = ['B', 'KB', 'MB', 'GB'];
    var size = bytes.toDouble();
    var unit = 0;
    while (size >= 1024 && unit < units.length - 1) {
      size /= 1024;
      unit++;
    }
    return '${size.toStringAsFixed(unit == 0 ? 0 : 1)} ${units[unit]}';
  }

  static String duration(Duration duration) {
    final hours = duration.inHours;
    final minutes = duration.inMinutes.remainder(60);
    final seconds = duration.inSeconds.remainder(60);
    if (hours > 0) return '${hours}h ${minutes}m';
    if (minutes > 0) return '${minutes}m ${seconds}s';
    return '${seconds}s';
  }
}
