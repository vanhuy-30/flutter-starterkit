import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/app_theme.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/app_typography.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('the app contains every weight of its font', (tester) async {
    final families =
        jsonDecode(await rootBundle.loadString('FontManifest.json')) as List;
    final fonts = families.firstWhere(
      (family) => (family as Map)['family'] == AppTypography.fontFamily,
    ) as Map;
    final weights = {
      for (final font in fonts['fonts'] as List)
        ((font as Map)['weight'] as int?) ?? 400,
    };

    final text = AppTheme.lightTheme.textTheme;
    final styles = <TextStyle?>[
      text.displayLarge,
      text.headlineMedium,
      text.titleLarge,
      text.titleMedium,
      text.titleSmall,
      text.bodyLarge,
      text.bodyMedium,
      text.bodySmall,
      text.labelLarge,
      text.labelMedium,
      text.labelSmall,
    ];
    for (final style in styles) {
      expect(style!.fontFamily, AppTypography.fontFamily);
      expect(weights, contains(style.fontWeight!.value));
    }
  });
}
