import 'package:flutter/services.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/app_colors.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/sizes.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

class AppTheme {
  AppTheme._();

  static final ThemeData lightTheme = _build(
    colors: AppColors.light,
    background: AppColors.lightBackground,
    statusColors: StatusColors.light,
  );

  static final ThemeData darkTheme = _build(
    colors: AppColors.dark,
    background: AppColors.darkBackground,
    statusColors: StatusColors.dark,
  );

  /// Status and navigation bar icons that stay visible on [brightness].
  static SystemUiOverlayStyle overlayStyle(Brightness brightness) {
    final icons = brightness == Brightness.dark
        ? Brightness.light
        : Brightness.dark;
    return SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: icons, // Android
      statusBarBrightness: brightness, // iOS
      systemNavigationBarColor: Colors.transparent,
      systemNavigationBarIconBrightness: icons,
    );
  }

  static ThemeData _build({
    required ColorScheme colors,
    required Color background,
    required StatusColors statusColors,
  }) {
    return ThemeData(
      useMaterial3: false,
      brightness: colors.brightness,
      colorScheme: colors,
      primaryColor: colors.primary,
      scaffoldBackgroundColor: background,
      canvasColor: colors.surface,
      cardColor: colors.surface,
      dividerColor: colors.outlineVariant,
      fontFamily: GoogleFonts.inter().fontFamily,
      extensions: [statusColors],
      appBarTheme: AppBarTheme(
        backgroundColor: background,
        foregroundColor: colors.onSurface,
        elevation: 0,
        titleTextStyle: TextStyle(
          color: colors.onSurface,
          fontSize: AppSizes.titleLarge,
          fontWeight: FontWeight.bold,
        ),
        iconTheme: IconThemeData(color: colors.primary),
        systemOverlayStyle: overlayStyle(colors.brightness),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: colors.surface,
        selectedItemColor: colors.primary,
        unselectedItemColor: colors.onSurfaceVariant,
      ),
      bottomSheetTheme: BottomSheetThemeData(backgroundColor: colors.surface),
      dialogTheme: DialogThemeData(
        backgroundColor: colors.surface,
        shape: const RoundedRectangleBorder(borderRadius: AppSizes.radiusLg),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: colors.onSurface,
        contentTextStyle: TextStyle(color: colors.surface),
      ),
    );
  }
}
