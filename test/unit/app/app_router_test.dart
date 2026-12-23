import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_starter_kit/app/app.dart';
import 'package:flutter_starter_kit/app/providers/app_providers.dart';
import 'package:flutter_starter_kit/app/routes/route_paths.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

import '../../helpers/pump_app.dart';

void main() {
  late GoRouter router;

  String location() => router.state.uri.path;

  testWidgets('waits on splash until the saved session is known', (
    tester,
  ) async {
    final storedToken = Completer<String?>();
    router = await pumpApp(tester, storedToken: storedToken.future);
    expect(location(), Routes.splash);

    storedToken.complete('token');
    await settle(tester);

    expect(location(), Routes.home);
  });

  testWidgets('goes to login when there is no saved session', (tester) async {
    router = await pumpApp(tester, signedIn: false);

    expect(location(), Routes.login);
  });

  testWidgets('goes to onboarding on first launch', (tester) async {
    router = await pumpApp(tester, signedIn: false, onboarded: false);

    expect(location(), Routes.onboarding);
  });

  testWidgets('keeps the requested page while the session loads', (
    tester,
  ) async {
    final storedToken = Completer<String?>();
    router = await pumpApp(tester, storedToken: storedToken.future);
    router.go(Routes.search);
    await settle(tester);
    expect(location(), Routes.splash);

    storedToken.complete('token');
    await settle(tester);

    expect(location(), Routes.search);
  });

  testWidgets('returns to login when the session expires', (tester) async {
    router = await pumpApp(tester);
    expect(location(), Routes.home);

    ProviderScope.containerOf(tester.element(find.byType(MyApp)))
        .read(sessionExpiredProvider.notifier)
        .state++;
    await settle(tester);

    expect(location(), Routes.login);
  });
}
