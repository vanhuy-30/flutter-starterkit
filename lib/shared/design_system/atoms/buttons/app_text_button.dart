import 'package:material_ui/material_ui.dart';

/// Text that can be tapped, for actions less important than a button.
class AppTextButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;

  /// Lines the text up with the content around it.
  final bool dense;

  const AppTextButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.dense = true,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton(
      style: dense
          ? TextButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 4),
            )
          : null,
      onPressed: onPressed,
      child: Text(label),
    );
  }
}
