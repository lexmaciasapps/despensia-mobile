/// Static validation helpers used across the app.
abstract final class Validator {
  /// Returns `null` if [value] is a valid email, otherwise an error message.
  static String? emailValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'El correo es obligatorio';
    }

    final emailRegex = RegExp(
      r"""^[a-zA-Z0-9.!#$%&'*+/=?^_`{|}~-]+@[a-zA-Z0-9](?:[a-zA-Z0-9-]{0,253}[a-zA-Z0-9])?(?:\.[a-zA-Z0-9](?:[a-zA-Z0-9-]{0,253}[a-zA-Z0-9]))*$""",
    );

    if (!emailRegex.hasMatch(value)) {
      return 'El correo no es válido';
    }

    return null;
  }

  /// Returns `null` if [value] meets password strength requirements (min 8
  /// characters, at least one uppercase letter and one digit), otherwise an
  /// error message.
  static String? passwordStrengthValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'La contraseña es obligatoria';
    }

    if (value.length < 8) {
      return 'La contraseña debe tener al menos 8 caracteres';
    }

    final hasUpper = RegExp(r'[A-Z]').hasMatch(value);
    final hasDigit = RegExp(r'[0-9]').hasMatch(value);

    if (!hasUpper || !hasDigit) {
      return 'Debe incluir mayúscula y número';
    }

    return null;
  }
}
