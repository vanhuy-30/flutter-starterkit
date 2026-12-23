import 'package:flutter/services.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/app_brand.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/app_colors.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/app_typography.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/sizes.dart';
import 'package:material_ui/material_ui.dart';

/// Styles the Material widgets, so `FilledButton`, `TextField`, `Card` and the
/// others match the kit without extra parameters.
class AppTheme {
  AppTheme._();

  static final ThemeData lightTheme = light(appBrand);
  static final ThemeData darkTheme = dark(appBrand);

  static ThemeData light(AppBrand brand) => _build(
    colors: AppColors.light(brand.light),
    background: AppColors.lightBackground,
    statusColors: StatusColors.light,
  );

  static ThemeData dark(AppBrand brand) => _build(
    colors: AppColors.dark(brand.dark),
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
    final text = AppTypography.textTheme(colors);
    const buttonSize = Size(64, AppSizes.buttonHeight);
    const buttonShape = RoundedRectangleBorder(borderRadius: AppSizes.radiusMd);
    const cardShape = RoundedRectangleBorder(borderRadius: AppSizes.radiusLg);

    OutlineInputBorder inputBorder(Color color, [double width = 1]) =>
        OutlineInputBorder(
          borderRadius: AppSizes.radiusMd,
          borderSide: BorderSide(color: color, width: width),
        );

    return ThemeData(
      brightness: colors.brightness,
      colorScheme: colors,
      scaffoldBackgroundColor: background,
      canvasColor: colors.surface,
      fontFamily: AppTypography.fontFamily,
      textTheme: text,
      extensions: [statusColors],
      dividerTheme: DividerThemeData(
        color: colors.outlineVariant,
        thickness: 1,
        space: 1,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: background,
        foregroundColor: colors.onSurface,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        titleTextStyle: text.titleMedium,
        systemOverlayStyle: overlayStyle(colors.brightness),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: colors.surface,
        elevation: 0,
        height: 68,
        indicatorColor: colors.primaryContainer,
        iconTheme: WidgetStateProperty.resolveWith(
          (states) => IconThemeData(
            color: states.contains(WidgetState.selected)
                ? colors.onPrimaryContainer
                : colors.onSurfaceVariant,
          ),
        ),
        labelTextStyle: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? text.labelSmall.weight(FontWeight.w600)
              : text.labelSmall.tint(colors.onSurfaceVariant),
        ),
      ),
      navigationRailTheme: NavigationRailThemeData(
        backgroundColor: colors.surface,
        minWidth: 88,
        indicatorColor: colors.primaryContainer,
        selectedIconTheme: IconThemeData(color: colors.onPrimaryContainer),
        unselectedIconTheme: IconThemeData(color: colors.onSurfaceVariant),
        selectedLabelTextStyle: text.labelSmall.weight(FontWeight.w600),
        unselectedLabelTextStyle: text.labelSmall.tint(colors.onSurfaceVariant),
      ),
      cardTheme: CardThemeData(
        color: colors.surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        clipBehavior: Clip.antiAlias,
        shape: cardShape,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: buttonSize,
          shape: buttonShape,
          textStyle: text.labelLarge,
          disabledBackgroundColor: colors.surfaceContainerHighest,
          disabledForegroundColor: colors.onSurfaceVariant,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: buttonSize,
          shape: buttonShape,
          textStyle: text.labelLarge,
          foregroundColor: colors.onSurface,
          side: BorderSide(color: colors.outline),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          shape: buttonShape,
          textStyle: text.labelLarge,
        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: colors.primary,
        foregroundColor: colors.onPrimary,
        elevation: 2,
        highlightElevation: 2,
        extendedTextStyle: text.labelLarge,
        shape: const RoundedRectangleBorder(borderRadius: AppSizes.radiusLg),
      ),
      inputDecorationTheme: InputDecorationThemeData(
        filled: true,
        fillColor: colors.surface,
        contentPadding: const EdgeInsets.all(16),
        hintStyle: text.bodyLarge.tint(colors.onSurfaceVariant),
        helperStyle: text.bodySmall,
        errorStyle: text.bodySmall.tint(colors.error),
        errorMaxLines: 2,
        prefixIconColor: colors.onSurfaceVariant,
        suffixIconColor: colors.onSurfaceVariant,
        border: inputBorder(colors.outline),
        enabledBorder: inputBorder(colors.outline),
        focusedBorder: inputBorder(colors.primary, 2),
        errorBorder: inputBorder(colors.error),
        focusedErrorBorder: inputBorder(colors.error, 2),
        disabledBorder: inputBorder(colors.outlineVariant),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: colors.surface,
        selectedColor: colors.primaryContainer,
        disabledColor: colors.surfaceContainerHighest,
        checkmarkColor: colors.onPrimaryContainer,
        iconTheme: IconThemeData(color: colors.onSurfaceVariant, size: 18),
        labelStyle: text.labelMedium,
        secondaryLabelStyle: text.labelMedium.tint(colors.onPrimaryContainer),
        side: BorderSide(color: colors.outlineVariant),
        shape: const StadiumBorder(),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      ),
      checkboxTheme: CheckboxThemeData(
        side: BorderSide(color: colors.outline, width: 1.5),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(6)),
        ),
      ),
      switchTheme: SwitchThemeData(
        trackOutlineColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? Colors.transparent
              : colors.outline,
        ),
      ),
      sliderTheme: SliderThemeData(
        activeTrackColor: colors.primary,
        inactiveTrackColor: colors.surfaceContainerHighest,
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: colors.primary,
        linearTrackColor: colors.surfaceContainerHighest,
      ),
      listTileTheme: ListTileThemeData(
        iconColor: colors.onSurfaceVariant,
        titleTextStyle: text.bodyLarge,
        subtitleTextStyle: text.bodySmall,
        selectedColor: colors.primary,
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: colors.surface,
        showDragHandle: true,
        dragHandleColor: colors.outlineVariant,
        clipBehavior: Clip.antiAlias,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: colors.surface,
        titleTextStyle: text.titleLarge,
        contentTextStyle: text.bodyMedium.tint(colors.onSurfaceVariant),
        shape: const RoundedRectangleBorder(borderRadius: AppSizes.radiusXl),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: colors.inverseSurface,
        contentTextStyle: text.bodyMedium.tint(colors.onInverseSurface),
        actionTextColor: colors.inversePrimary,
        shape: buttonShape,
      ),
    );
  }
}
