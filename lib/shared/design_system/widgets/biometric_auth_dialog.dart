import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_starter_kit/core/services/biometric_service.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// Asks for a fingerprint or face as soon as it opens, and lets the user retry.
class BiometricAuthDialog extends StatefulWidget {
  final String? title;
  final String? message;

  const BiometricAuthDialog({super.key, this.title, this.message});

  /// Completes with true when the user is authenticated.
  static Future<bool> show(
    BuildContext context, {
    String? title,
    String? message,
  }) async {
    final authenticated = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (_) => BiometricAuthDialog(title: title, message: message),
    );
    return authenticated ?? false;
  }

  @override
  State<BiometricAuthDialog> createState() => _BiometricAuthDialogState();
}

class _BiometricAuthDialogState extends State<BiometricAuthDialog> {
  final _biometricService = BiometricService();
  bool _isAuthenticating = false;
  String? _errorKey;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _authenticate());
  }

  Future<void> _authenticate() async {
    if (_isAuthenticating || !mounted) return;
    final reason = widget.message ?? context.tr('biometric_auth_message');
    setState(() {
      _isAuthenticating = true;
      _errorKey = null;
    });

    final isAvailable = await _biometricService.isBiometricsAvailable();
    final success =
        isAvailable &&
        await _biometricService.authenticate(localizedReason: reason);
    if (!mounted) return;

    if (success) {
      Navigator.of(context).pop(true);
      return;
    }
    setState(() {
      _isAuthenticating = false;
      _errorKey = isAvailable
          ? 'authentication_failed'
          : 'device_not_support_biometric';
    });
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.title ?? context.tr('biometric_auth_title')),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (_errorKey == null)
            const CircularProgressIndicator()
          else
            Text(
              context.tr(_errorKey!),
              style: TextStyle(color: context.colors.error),
            ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: Text(context.tr('cancel')),
        ),
        if (_errorKey != null)
          TextButton(
            onPressed: _authenticate,
            child: Text(context.tr('try_again')),
          ),
      ],
    );
  }
}
