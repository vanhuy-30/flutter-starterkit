import 'package:flutter_starter_kit/shared/design_system/atoms/buttons/app_button.dart';
import 'package:flutter_starter_kit/shared/design_system/widgets/common_widgets.dart';
import 'package:material_ui/material_ui.dart';

/// Validates its [children] and passes the text of [fields] to [onSubmit].
class AppForm extends StatefulWidget {
  /// Controllers whose text is submitted, by field name. The caller owns and
  /// disposes them.
  final Map<String, TextEditingController> fields;
  final List<Widget> children;
  final String submitButtonText;
  final Future<void> Function(Map<String, String> data) onSubmit;

  /// Shown between the fields and the submit button.
  final List<Widget> extraWidgets;
  final EdgeInsetsGeometry padding;
  final double fieldSpacing;
  final String? errorMessage;

  const AppForm({
    super.key,
    required this.fields,
    required this.children,
    required this.submitButtonText,
    required this.onSubmit,
    this.extraWidgets = const [],
    this.padding = EdgeInsets.zero,
    this.fieldSpacing = 16,
    this.errorMessage,
  });

  @override
  State<AppForm> createState() => _AppFormState();
}

class _AppFormState extends State<AppForm> {
  final _formKey = GlobalKey<FormState>();
  bool _isSubmitting = false;

  Future<void> _handleSubmit() async {
    if (_isSubmitting || !_formKey.currentState!.validate()) return;

    setState(() => _isSubmitting = true);
    try {
      await widget.onSubmit({
        for (final field in widget.fields.entries) field.key: field.value.text,
      });
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: AutofillGroup(
        child: Padding(
          padding: widget.padding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (widget.errorMessage != null) ...[
                AppErrorMessage(message: widget.errorMessage!),
                const SizedBox(height: 16),
              ],
              Column(spacing: widget.fieldSpacing, children: widget.children),
              if (widget.extraWidgets.isNotEmpty) ...[
                const SizedBox(height: 8),
                ...widget.extraWidgets,
              ],
              const SizedBox(height: 20),
              AppButton(
                text: widget.submitButtonText,
                onPressed: _handleSubmit,
                isLoading: _isSubmitting,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
