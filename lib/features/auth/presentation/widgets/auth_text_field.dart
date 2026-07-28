import 'package:flutter/material.dart';
import 'package:despensia_mobile/core/theme/app_theme.dart';

/// Reusable authentication text field with label, hint, validator, and error display.
class AuthTextField extends StatelessWidget {
  final String labelText;
  final String? hintText;
  final IconData prefixIcon;
  final bool obscureText;
  final String? Function(String?)? validator;
  final TextEditingController controller;

  const AuthTextField({
    super.key,
    required this.labelText,
    this.hintText,
    required this.prefixIcon,
    this.obscureText = false,
    this.validator,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: obscureText,
      validator: validator,
      decoration: InputDecoration(
        labelText: labelText,
        hintText: hintText ?? 'Ingresa $labelText',
        prefixIcon: Icon(prefixIcon, color: AppTheme.onSurfaceVariantColor),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppTheme.errorColor),
        ),
      ),
    );
  }
}
