import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_starter_kit/core/configs/app_languages.dart';
import 'package:flutter_starter_kit/features/settings/presentation/widgets/choice_dialog.dart';
import 'package:material_ui/material_ui.dart';

class LanguageDialog extends StatelessWidget {
  const LanguageDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return ChoiceDialog<Locale>(
      title: context.tr('select_language'),
      selected: context.locale,
      // easy_localization also saves the choice.
      onSelected: context.setLocale,
      choices: [
        for (final language in appLanguages)
          Choice(
            value: language.locale,
            label: language.name,
            leading: Image.asset(language.flagPath, width: 24, height: 24),
          ),
      ],
    );
  }
}
