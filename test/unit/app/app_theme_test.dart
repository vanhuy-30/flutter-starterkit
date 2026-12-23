import 'package:flutter_starter_kit/app/routes/route_paths.dart';
import 'package:flutter_starter_kit/core/services/preferences_service.dart';
import 'package:flutter_starter_kit/shared/design_system/atoms/app_checkbox.dart';
import 'package:flutter_starter_kit/shared/design_system/atoms/app_switch.dart';
import 'package:flutter_starter_kit/shared/design_system/atoms/app_tag.dart';
import 'package:flutter_starter_kit/shared/design_system/atoms/avatar_images/app_circular_avatar.dart';
import 'package:flutter_starter_kit/shared/design_system/atoms/badges/badge_variant.dart';
import 'package:flutter_starter_kit/shared/design_system/atoms/badges/counter_badge.dart';
import 'package:flutter_starter_kit/shared/design_system/atoms/badges/status_badge.dart';
import 'package:flutter_starter_kit/shared/design_system/atoms/buttons/app_button.dart';
import 'package:flutter_starter_kit/shared/design_system/atoms/buttons/app_text_button.dart';
import 'package:flutter_starter_kit/shared/design_system/molecules/app_form_field.dart';
import 'package:flutter_starter_kit/shared/design_system/molecules/app_info_card.dart';
import 'package:flutter_starter_kit/shared/design_system/molecules/app_list_tile.dart';
import 'package:flutter_starter_kit/shared/design_system/molecules/app_step_item.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/app_theme.dart';
import 'package:flutter_starter_kit/shared/design_system/widgets/common_widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/pump_app.dart';

void main() {
  const pages = {
    Routes.login: false,
    Routes.register: false,
    Routes.home: true,
    Routes.search: true,
    Routes.settings: true,
    '/unknown': true,
  };

  for (final brightness in Brightness.values) {
    void useDeviceTheme(WidgetTester tester) {
      tester.platformDispatcher.platformBrightnessTestValue = brightness;
      addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);
    }

    pages.forEach((page, signedIn) {
      testWidgets('$page is readable in ${brightness.name} mode', (
        tester,
      ) async {
        useDeviceTheme(tester);
        final router = await pumpApp(tester, signedIn: signedIn);
        router.go(page);
        await settle(tester);

        _expectBackground(tester, brightness);
        await expectLater(tester, meetsGuideline(textContrastGuideline));
      });
    });

    testWidgets('onboarding is readable in ${brightness.name} mode', (
      tester,
    ) async {
      useDeviceTheme(tester);
      await pumpApp(tester, signedIn: false, onboarded: false);

      _expectBackground(tester, brightness);
      await expectLater(tester, meetsGuideline(textContrastGuideline));

      await tester.tap(find.text('Next'));
      await settle(tester);
      await tester.tap(find.text('User Interface'));
      await settle(tester);

      _expectBackground(tester, brightness);
      await expectLater(tester, meetsGuideline(textContrastGuideline));
    });
  }

  testWidgets('choosing dark mode changes the app and is remembered', (
    tester,
  ) async {
    final router = await pumpApp(tester);
    router.go(Routes.settings);
    await settle(tester);
    _expectBackground(tester, Brightness.light);

    await tester.tap(find.text('Theme'));
    await settle(tester);
    await tester.tap(find.text('Dark Mode'));
    await settle(tester);

    _expectBackground(tester, Brightness.dark);
    expect(PreferencesService().getThemeMode(), ThemeMode.dark);
  });

  for (final brightness in Brightness.values) {
    testWidgets('components are readable in ${brightness.name} mode', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(1200, 6000);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final controller = TextEditingController(text: 'Text');
      addTearDown(controller.dispose);

      await tester.pumpWidget(
        MaterialApp(
          theme: brightness == Brightness.dark
              ? AppTheme.darkTheme
              : AppTheme.lightTheme,
          home: Scaffold(
            body: Column(
              spacing: 16,
              children: [
                for (final variant in BadgeVariant.values) ...[
                  StatusBadge(label: variant.name, variant: variant),
                  CounterBadge(count: 120, variant: variant),
                ],
                const AppTag(text: 'Filled'),
                const AppTag(text: 'Outlined', outlined: true),
                const AppInfoCard(
                  title: 'Card',
                  subtitle: 'Subtitle',
                  description: 'Description',
                ),
                const AppListTile(title: 'Row', subtitle: 'Subtitle'),
                const AppListTile(title: 'Selected', selected: true),
                for (final state in AppStepState.values)
                  AppStepItem(title: state.name, subtitle: 's', state: state),
                const AppErrorMessage(message: 'Error'),
                const AppEmptyState(message: 'Empty', description: 'Nothing'),
                const AppSectionHeader(title: 'Section', subtitle: 'Subtitle'),
                const AppCircularAvatar(name: 'Ann'),
                AppButton(text: 'Button', onPressed: () {}),
                AppTextButton(label: 'Text button', onPressed: () {}),
                AppFormField(
                  label: 'Label',
                  hintText: 'Hint',
                  helperText: 'Helper',
                  controller: controller,
                ),
                AppFormField(
                  hintText: 'Hint',
                  errorText: 'Error',
                  controller: controller,
                ),
                const AppCheckbox(
                  value: true,
                  label: 'Checkbox',
                  onChanged: null,
                ),
                const AppSwitch(value: true, label: 'Switch', onChanged: null),
              ],
            ),
          ),
        ),
      );
      await tester.pump(const Duration(seconds: 1));

      expect(tester.takeException(), isNull);
      await expectLater(tester, meetsGuideline(textContrastGuideline));
    });
  }
}

/// The page the user sees is dark in dark mode, and light in light mode.
void _expectBackground(WidgetTester tester, Brightness brightness) {
  final scaffold = find.byType(Scaffold).hitTestable().last;
  final color =
      tester.widget<Scaffold>(scaffold).backgroundColor ??
      Theme.of(tester.element(scaffold)).scaffoldBackgroundColor;
  expect(ThemeData.estimateBrightnessForColor(color), brightness);
}
