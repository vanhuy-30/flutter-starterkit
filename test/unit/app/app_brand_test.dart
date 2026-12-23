import 'package:flutter_starter_kit/shared/design_system/theme/app_brand.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/app_theme.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

/// Every brand color must be readable, also one you add yourself.
void main() {
  double contrast(Color a, Color b) {
    final light = a.computeLuminance(), dark = b.computeLuminance();
    return light > dark
        ? (light + 0.05) / (dark + 0.05)
        : (dark + 0.05) / (light + 0.05);
  }

  AppBrand.values.forEach((name, brand) {
    final themes = {
      'light': AppTheme.light(brand),
      'dark': AppTheme.dark(brand),
    };

    themes.forEach((mode, theme) {
      test('$name is readable in $mode mode', () {
        final colors = theme.colorScheme;
        final pairs = {
          'button': (colors.onPrimary, colors.primary),
          'link on a page': (colors.primary, theme.scaffoldBackgroundColor),
          'link on a card': (colors.primary, colors.surface),
          'container': (colors.onPrimaryContainer, colors.primaryContainer),
          'muted text': (colors.onSurfaceVariant, colors.surface),
          'error': (colors.error, colors.surface),
        };
        pairs.forEach((use, pair) {
          expect(
            contrast(pair.$1, pair.$2),
            greaterThanOrEqualTo(4.5),
            reason: use,
          );
        });
      });
    });
  });
}
