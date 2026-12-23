import 'package:flutter_starter_kit/app/routes/route_paths.dart';
import 'package:flutter_starter_kit/features/onboarding/presentation/pages/onboarding_page.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/pump_app.dart';

void main() {
  testWidgets('Material widgets are translated to Vietnamese', (tester) async {
    await pumpApp(
      tester,
      signedIn: false,
      onboarded: false,
      savedLanguage: 'vi',
    );

    final context = tester.element(find.byType(OnboardingPage));
    expect(Localizations.localeOf(context), const Locale('vi'));
    expect(MaterialLocalizations.of(context).cancelButtonLabel, 'Huỷ');
  });

  testWidgets('choosing Vietnamese translates every open page', (tester) async {
    final router = await pumpApp(tester);
    router.go(Routes.settings);
    await settle(tester);
    expect(find.text('Logout'), findsOneWidget);

    await tester.tap(find.text('Language'));
    await settle(tester);
    // The flag of the last language, Vietnamese.
    await tester.tap(find.byType(Image).last);
    await settle(tester);

    expect(find.text('Logout'), findsNothing);
    expect(find.text('Đăng xuất'), findsOneWidget);
    expect(find.text('Trang chủ'), findsOneWidget);
  });
}
