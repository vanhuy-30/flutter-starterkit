import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_starter_kit/shared/design_system/organisms/app_page_body.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/app_typography.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/sizes.dart';
import 'package:material_ui/material_ui.dart';

/// Terms or privacy policy. The texts are samples: replace them in
/// `assets/translations` before you publish your app.
class LegalPage extends StatelessWidget {
  /// Translation keys, as heading and text.
  final Map<String, String> sections;
  final String titleKey;

  const LegalPage.terms({super.key})
    : titleKey = 'terms_and_conditions',
      sections = const {
        'terms_use_title': 'terms_use_body',
        'terms_account_title': 'terms_account_body',
        'terms_changes_title': 'terms_changes_body',
      };

  const LegalPage.privacy({super.key})
    : titleKey = 'privacy_policy',
      sections = const {
        'privacy_data_title': 'privacy_data_body',
        'privacy_use_title': 'privacy_use_body',
        'privacy_rights_title': 'privacy_rights_body',
      };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(context.tr(titleKey))),
      body: AppPageBody(
        children: [
          for (final MapEntry(key: title, value: body) in sections.entries) ...[
            const SizedBox(height: AppSizes.md),
            Semantics(
              header: true,
              child: Text(context.tr(title), style: context.text.titleLarge),
            ),
            const SizedBox(height: AppSizes.sm),
            Text(context.tr(body), style: context.text.bodyLarge),
          ],
        ],
      ),
    );
  }
}
