import 'package:flutter_starter_kit/app/routes/route_paths.dart';
import 'package:flutter_starter_kit/shared/design_system/atoms/otp_input_widget.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../../helpers/pump_app.dart';

void main() {
  testWidgets('saves a new name and shows it', (tester) async {
    final router = await pumpApp(tester);
    router.go(Routes.settings);
    await settle(tester);
    await tester.tap(find.text('ann@example.com'));
    await settle(tester);

    await tester.enterText(find.byType(EditableText).first, 'Anna Lee');
    await tester.tap(find.text('Save changes'));
    await settle(tester);

    expect(router.state.uri.path, Routes.settings);
    expect(find.text('Anna Lee'), findsWidgets);
  });

  testWidgets('reading all notifications removes the unread state', (
    tester,
  ) async {
    await pumpApp(tester);
    await tester.tap(find.byTooltip('Notifications'));
    await settle(tester);

    await tester.tap(find.byTooltip('Mark all as read'));
    await settle(tester);

    expect(find.byTooltip('Mark all as read'), findsNothing);
  });

  testWidgets('asks for the code after sending it', (tester) async {
    final router = await pumpApp(tester, signedIn: false);
    await tester.tap(find.text('Forgot password?'));
    await settle(tester);
    expect(router.state.uri.path, Routes.forgotPassword);

    await tester.enterText(find.byType(EditableText), 'ann@example.com');
    await tester.tap(find.text('Send code'));
    await settle(tester);

    expect(find.byType(OTPInputWidget), findsOneWidget);
    expect(find.textContaining('ann@example.com'), findsOneWidget);
  });

  testWidgets('needs a signed-in user below a protected page', (tester) async {
    final router = await pumpApp(tester, signedIn: false);
    router.go(Routes.editProfile);
    await settle(tester);

    expect(router.state.uri.path, Routes.login);
  });
}
