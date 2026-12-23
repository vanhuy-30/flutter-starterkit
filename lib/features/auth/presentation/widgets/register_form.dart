import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_starter_kit/core/utils/extensions.dart';
import 'package:flutter_starter_kit/core/utils/validators.dart';
import 'package:flutter_starter_kit/shared/design_system/molecules/app_form_field.dart';
import 'package:flutter_starter_kit/shared/design_system/organisms/app_form.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/app_colors.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/text_styles.dart';
import 'package:material_ui/material_ui.dart';

class RegisterForm extends StatefulWidget {
  /// Receives `name`, `email`, `password` and `confirmPassword`.
  final Future<void> Function(Map<String, String> data) onSubmit;
  final String? errorMessage;

  const RegisterForm({super.key, required this.onSubmit, this.errorMessage});

  @override
  State<RegisterForm> createState() => _RegisterFormState();
}

class _RegisterFormState extends State<RegisterForm> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _agreeToTerms = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _handleSubmit(Map<String, String> data) async {
    if (!_agreeToTerms) {
      context.showSnackBar(context.tr('please_agree_to_terms'));
      return;
    }
    await widget.onSubmit(data);
  }

  @override
  Widget build(BuildContext context) {
    return AppForm(
      fields: {
        'name': _nameController,
        'email': _emailController,
        'password': _passwordController,
        'confirmPassword': _confirmPasswordController,
      },
      submitButtonText: context.tr('register'),
      onSubmit: _handleSubmit,
      errorMessage: widget.errorMessage,
      extraWidgets: [
        _TermsCheckbox(
          value: _agreeToTerms,
          onChanged: (value) => setState(() => _agreeToTerms = value),
        ),
      ],
      children: [
        AppNameField(
          label: context.tr('full_name'),
          controller: _nameController,
        ),
        AppEmailField(label: context.tr('email'), controller: _emailController),
        AppPasswordField(
          label: context.tr('password'),
          controller: _passwordController,
          textInputAction: TextInputAction.next,
        ),
        AppPasswordField(
          label: context.tr('confirm_password'),
          hintText: context.tr('enter_confirm_password'),
          controller: _confirmPasswordController,
          validator: (value) => Validators.validateConfirmPassword(
            value,
            password: _passwordController.text,
          ),
        ),
      ],
    );
  }
}

class _TermsCheckbox extends StatelessWidget {
  final bool value;
  final ValueChanged<bool> onChanged;

  const _TermsCheckbox({required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return MergeSemantics(
      child: InkWell(
        onTap: () => onChanged(!value),
        child: Row(
          children: [
            Checkbox(
              value: value,
              onChanged: (value) => onChanged(value ?? false),
            ),
            Expanded(
              child: Text.rich(
                TextSpan(children: _buildSentence(context)),
                style: AppTextStyles.secondary(context, fontSize: 14),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Highlights the names of the documents, wherever the language puts them.
  List<TextSpan> _buildSentence(BuildContext context) {
    final spans = <TextSpan>[];
    context
        .tr('agree_to_terms')
        .splitMapJoin(
          RegExp(r'\{(\w+)\}'),
          onMatch: (match) {
            spans.add(
              TextSpan(
                text: context.tr(match[1]!),
                style: TextStyle(color: context.colors.primary),
              ),
            );
            return '';
          },
          onNonMatch: (text) {
            spans.add(TextSpan(text: text));
            return '';
          },
        );
    return spans;
  }
}
