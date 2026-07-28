import 'package:flutter/material.dart';

/// Application theme configuration extracted from [main.dart].
abstract final class AppTheme {
  /// Light theme with green accent.
  static ThemeData get light => ThemeData(
        colorSchemeSeed: Colors.green.shade600,
        brightness: Brightness.light,
        useMaterial3: true,
        inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          filled: true,
        ),
      );

  /// Dark theme with green accent.
  static ThemeData get dark => ThemeData(
        colorSchemeSeed: Colors.green.shade400,
        brightness: Brightness.dark,
        useMaterial3: true,
        inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          filled: true,
        ),
      );

  /// Use the system's preferred theme mode.
  static ThemeMode get mode => ThemeMode.system;
}
