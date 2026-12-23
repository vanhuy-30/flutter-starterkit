import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_starter_kit/core/utils/validators.dart';
import 'package:flutter_starter_kit/shared/design_system/atoms/app_icon.dart';
import 'package:flutter_starter_kit/shared/design_system/atoms/text_fields/app_text_field.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/app_typography.dart';
import 'package:material_ui/material_ui.dart';

/// Text field with an optional [label] above it.
class AppFormField extends StatelessWidget {
  final String? label;
  final String hintText;
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final IconData? icon;
  final Widget? suffixIcon;
  final bool obscureText;
  final TextInputType keyboardType;
  final TextInputAction? textInputAction;
  final TextCapitalization textCapitalization;
  final Iterable<String>? autofillHints;
  final VoidCallback? onTap;
  final bool readOnly;
  final bool enabled;
  final int? maxLines;
  final int? minLines;
  final String? helperText;
  final String? errorText;
  final FocusNode? focusNode;
  final bool autofocus;
  final void Function(String)? onChanged;
  final void Function()? onEditingComplete;
  final void Function(String)? onFieldSubmitted;

  const AppFormField({
    super.key,
    this.label,
    required this.hintText,
    required this.controller,
    this.validator,
    this.icon,
    this.suffixIcon,
    this.obscureText = false,
    this.keyboardType = TextInputType.text,
    this.textInputAction,
    this.textCapitalization = TextCapitalization.none,
    this.autofillHints,
    this.onTap,
    this.readOnly = false,
    this.enabled = true,
    this.maxLines = 1,
    this.minLines,
    this.helperText,
    this.errorText,
    this.focusNode,
    this.autofocus = false,
    this.onChanged,
    this.onEditingComplete,
    this.onFieldSubmitted,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label != null) ...[
          Text(label!, style: context.text.titleSmall),
          const SizedBox(height: 8),
        ],
        AppTextField(
          hintText: hintText,
          controller: controller,
          validator: validator,
          prefixIcon: icon == null ? null : Icon(icon),
          suffixIcon: suffixIcon,
          obscureText: obscureText,
          keyboardType: keyboardType,
          textInputAction: textInputAction,
          textCapitalization: textCapitalization,
          autofillHints: autofillHints,
          onTap: onTap,
          readOnly: readOnly,
          enabled: enabled,
          maxLines: maxLines,
          minLines: minLines,
          helperText: helperText,
          errorText: errorText,
          focusNode: focusNode,
          autofocus: autofocus,
          onChanged: onChanged,
          onEditingComplete: onEditingComplete,
          onFieldSubmitted: onFieldSubmitted,
        ),
      ],
    );
  }
}

class AppEmailField extends StatelessWidget {
  final String? label;
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final bool enabled;
  final String? errorText;

  const AppEmailField({
    super.key,
    this.label,
    required this.controller,
    this.validator,
    this.enabled = true,
    this.errorText,
  });

  @override
  Widget build(BuildContext context) {
    return AppFormField(
      label: label,
      hintText: context.tr('enter_email'),
      controller: controller,
      validator: validator ?? Validators.validateEmail,
      icon: AppIcons.emailOutlined,
      keyboardType: TextInputType.emailAddress,
      autofillHints: const [AutofillHints.email],
      textInputAction: TextInputAction.next,
      enabled: enabled,
      errorText: errorText,
    );
  }
}

class AppNameField extends StatelessWidget {
  final String? label;
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final bool enabled;
  final String? errorText;

  const AppNameField({
    super.key,
    this.label,
    required this.controller,
    this.validator,
    this.enabled = true,
    this.errorText,
  });

  @override
  Widget build(BuildContext context) {
    return AppFormField(
      label: label,
      hintText: context.tr('enter_name'),
      controller: controller,
      validator: validator ?? Validators.validateName,
      icon: AppIcons.profileOutlined,
      keyboardType: TextInputType.name,
      textCapitalization: TextCapitalization.words,
      autofillHints: const [AutofillHints.name],
      textInputAction: TextInputAction.next,
      enabled: enabled,
      errorText: errorText,
    );
  }
}

class AppPhoneField extends StatelessWidget {
  final String? label;
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final bool enabled;
  final String? errorText;

  const AppPhoneField({
    super.key,
    this.label,
    required this.controller,
    this.validator,
    this.enabled = true,
    this.errorText,
  });

  @override
  Widget build(BuildContext context) {
    return AppFormField(
      label: label,
      hintText: context.tr('enter_phone'),
      controller: controller,
      validator: validator ?? Validators.validatePhone,
      icon: AppIcons.phoneOutlined,
      keyboardType: TextInputType.phone,
      autofillHints: const [AutofillHints.telephoneNumber],
      textInputAction: TextInputAction.next,
      enabled: enabled,
      errorText: errorText,
    );
  }
}

/// Password field with a button that shows or hides the text.
class AppPasswordField extends StatefulWidget {
  final String? label;
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final TextInputAction textInputAction;

  /// Use [AutofillHints.newPassword] where the user picks a password.
  final String autofillHint;
  final bool enabled;
  final String? helperText;
  final String? errorText;
  final String? hintText;

  const AppPasswordField({
    super.key,
    this.label,
    required this.controller,
    this.validator,
    this.textInputAction = TextInputAction.done,
    this.autofillHint = AutofillHints.password,
    this.enabled = true,
    this.helperText,
    this.errorText,
    this.hintText,
  });

  @override
  State<AppPasswordField> createState() => _AppPasswordFieldState();
}

class _AppPasswordFieldState extends State<AppPasswordField> {
  bool _obscureText = true;

  @override
  Widget build(BuildContext context) {
    return AppFormField(
      label: widget.label,
      hintText: widget.hintText ?? context.tr('enter_password'),
      controller: widget.controller,
      validator: widget.validator ?? Validators.validatePassword,
      icon: AppIcons.lockOutlined,
      suffixIcon: IconButton(
        tooltip: context.tr(_obscureText ? 'show_password' : 'hide_password'),
        icon: Icon(_obscureText ? AppIcons.visibilityOff : AppIcons.visibility),
        onPressed: () => setState(() => _obscureText = !_obscureText),
      ),
      obscureText: _obscureText,
      textInputAction: widget.textInputAction,
      autofillHints: [widget.autofillHint],
      enabled: widget.enabled,
      helperText: widget.helperText,
      errorText: widget.errorText,
    );
  }
}

/// Search field with a button that clears the text.
class AppSearchField extends StatelessWidget {
  final String? hintText;
  final TextEditingController controller;
  final void Function(String)? onChanged;
  final void Function(String)? onSubmitted;
  final bool enabled;

  const AppSearchField({
    super.key,
    this.hintText,
    required this.controller,
    this.onChanged,
    this.onSubmitted,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) => AppFormField(
        hintText: hintText ?? context.tr('search_hint'),
        controller: controller,
        icon: AppIcons.search,
        suffixIcon: controller.text.isEmpty
            ? null
            : IconButton(
                tooltip: context.tr('clear'),
                icon: const Icon(AppIcons.clear),
                onPressed: () {
                  controller.clear();
                  onChanged?.call('');
                },
              ),
        textInputAction: TextInputAction.search,
        onChanged: onChanged,
        onFieldSubmitted: onSubmitted,
        enabled: enabled,
      ),
    );
  }
}
