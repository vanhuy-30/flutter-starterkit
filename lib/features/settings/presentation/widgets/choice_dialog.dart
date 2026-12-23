import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class Choice<T> {
  final T value;
  final String label;
  final Widget leading;

  const Choice({
    required this.value,
    required this.label,
    required this.leading,
  });
}

/// Dialog that applies the tapped choice and closes.
class ChoiceDialog<T> extends StatelessWidget {
  final String title;
  final List<Choice<T>> choices;
  final T selected;
  final Future<void> Function(T value) onSelected;

  const ChoiceDialog({
    super.key,
    required this.title,
    required this.choices,
    required this.selected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(title),
      contentPadding: const EdgeInsets.only(top: 12),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final choice in choices)
            ListTile(
              leading: choice.leading,
              title: Text(choice.label),
              selected: choice.value == selected,
              trailing: choice.value == selected
                  ? Icon(Icons.check, color: context.colors.primary)
                  : null,
              onTap: () async {
                if (choice.value != selected) await onSelected(choice.value);
                if (context.mounted) Navigator.of(context).pop();
              },
            ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(context.tr('cancel')),
        ),
      ],
    );
  }
}
