import 'dart:async';

import 'package:flutter_starter_kit/app/routes/route_paths.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/pump_app.dart';

void main() {
  const phone = Size(390, 844);

  testWidgets('tabs move to the side when the phone is turned', (tester) async {
    final router = await pumpApp(tester, size: phone);
    router.go(Routes.search);
    await settle(tester);
    await tester.enterText(find.byType(EditableText), 'proposal');
    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.byType(NavigationRail), findsNothing);

    tester.view.physicalSize = phone.flipped * 3;
    await settle(tester);
    expect(find.byType(NavigationBar), findsNothing);
    // The open page keeps what the user typed.
    expect(find.text('proposal'), findsOneWidget);

    await tester.tap(
      find.descendant(
        of: find.byType(NavigationRail),
        matching: find.text('Profile'),
      ),
    );
    await settle(tester);
    expect(router.state.uri.path, Routes.settings);
  });

  testWidgets('says when the device is offline, and stops when it is back', (
    tester,
  ) async {
    final online = StreamController<bool>();
    addTearDown(online.close);
    await pumpApp(tester, online: online.stream);
    // Not known yet.
    expect(find.text('You are offline'), findsNothing);

    online.add(false);
    await settle(tester);
    expect(find.text('You are offline').hitTestable(), findsOneWidget);
    await expectLater(tester, meetsGuideline(textContrastGuideline));

    // Only in the way while typing.
    tester.view.viewInsets = const FakeViewPadding(bottom: 900);
    await settle(tester);
    expect(find.text('You are offline'), findsNothing);
    tester.view.resetViewInsets();
    await settle(tester);
    expect(find.text('You are offline'), findsOneWidget);

    online.add(true);
    await settle(tester);
    expect(find.text('You are offline'), findsNothing);
  });
}
