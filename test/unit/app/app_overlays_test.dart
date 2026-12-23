import 'package:flutter_starter_kit/features/home/presentation/pages/home_page.dart';
import 'package:flutter_starter_kit/shared/design_system/atoms/otp_input_widget.dart';
import 'package:flutter_starter_kit/shared/design_system/molecules/app_dialog.dart';
import 'package:flutter_starter_kit/shared/design_system/organisms/app_drawer.dart';
import 'package:flutter_starter_kit/shared/design_system/organisms/filter_panel.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/pump_app.dart';

/// Panels and dialogs no page of the kit opens yet.
void main() {
  for (final brightness in Brightness.values) {
    Future<BuildContext> openHome(WidgetTester tester) async {
      tester.platformDispatcher.platformBrightnessTestValue = brightness;
      addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);
      await pumpApp(tester, savedLanguage: 'vi');
      return tester.element(find.byType(HomePage));
    }

    Future<void> show(
      WidgetTester tester,
      Future<void> Function(BuildContext context) open,
    ) async {
      final context = await openHome(tester);
      if (context.mounted) open(context).ignore();
      await settle(tester);
    }

    testWidgets('filter panel in ${brightness.name} mode', (tester) async {
      const options = [
        FilterOption(value: 'a', label: 'A'),
        FilterOption(value: 'b', label: 'B'),
      ];
      await show(
        tester,
        (context) => showModalBottomSheet<void>(
          context: context,
          isScrollControlled: true,
          builder: (_) => FilterPanel(
            onClose: () {},
            initialFilters: const {
              'chip': ['a'],
              'radio': 'a',
            },
            filterGroups: [
              FilterGroup(
                title: 'Group',
                filters: [
                  for (final type in FilterType.values)
                    FilterItem(
                      key: type.name,
                      title: type.name,
                      type: type,
                      options: options,
                    ),
                ],
              ),
            ],
          ),
        ),
      );

      expect(find.text('Áp dụng'), findsOneWidget);
      await expectLater(tester, meetsGuideline(textContrastGuideline));
    });

    testWidgets('drawer in ${brightness.name} mode', (tester) async {
      await show(
        tester,
        (context) => showDialog<void>(
          context: context,
          builder: (_) => Align(
            alignment: Alignment.centerLeft,
            child: AppDrawer(
              userName: 'Ann',
              userEmail: 'a@b.c',
              onLogoutTap: () {},
              items: const [
                AppDrawerItem(
                  title: 'Inbox',
                  icon: Icons.inbox,
                  badgeCount: 3,
                  selected: true,
                ),
                AppDrawerItem(title: 'Sent', icon: Icons.send),
              ],
            ),
          ),
        ),
      );

      expect(find.text('Đăng xuất'), findsOneWidget);
      await expectLater(tester, meetsGuideline(textContrastGuideline));
    });

    testWidgets('confirmation in ${brightness.name} mode', (tester) async {
      late Future<bool> confirmed;
      await show(
        tester,
        (context) => confirmed = AppDialog.showConfirmation(
          context: context,
          title: 'Title',
          message: 'Message',
          isDestructive: true,
        ),
      );
      await expectLater(tester, meetsGuideline(textContrastGuideline));

      await tester.tap(find.text('Xác nhận'));
      await settle(tester);
      expect(await confirmed, isTrue);
    });

    testWidgets('code input in ${brightness.name} mode', (tester) async {
      await show(
        tester,
        (context) => showDialog<void>(
          context: context,
          builder: (_) => const AlertDialog(
            // Gives the fields a width.
            contentPadding: EdgeInsets.zero,
            content: SizedBox(
              width: 300,
              child: OTPInputWidget(length: 4, autoFocus: false),
            ),
          ),
        ),
      );
      await tester.enterText(find.byType(EditableText), '1234');
      await settle(tester);

      await expectLater(tester, meetsGuideline(textContrastGuideline));
    });
  }
}
