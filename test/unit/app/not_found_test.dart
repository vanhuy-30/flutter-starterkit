import 'package:flutter_starter_kit/app/routes/route_paths.dart';
import 'package:flutter_starter_kit/shared/pages/not_found_page.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/pump_app.dart';

void main() {
  testWidgets('"Back to home" leaves the not found page', (tester) async {
    final router = await pumpApp(tester);
    router.go('/unknown');
    await settle(tester);
    expect(find.byType(NotFoundPage), findsOneWidget);

    await tester.tap(find.text('Back to home'));
    await settle(tester);

    expect(find.byType(NotFoundPage), findsNothing);
    expect(router.state.uri.path, Routes.home);
  });

  testWidgets('offers to go back only when there is a previous page', (
    tester,
  ) async {
    final router = await pumpApp(tester);
    router.go('/unknown');
    await settle(tester);

    expect(find.byType(BackButton), findsNothing);
  });
}
