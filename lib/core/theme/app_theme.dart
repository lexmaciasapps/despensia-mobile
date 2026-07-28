import 'package:flutter/material.dart';

/// Application theme configuration using the user's exact design tokens.
abstract final class AppTheme {
  // -- Primary palette -------------------------------------------------------

  /// Forest green — FABs, buttons, active chips.
  static const Color primary = Color(0xFF2E7D32);

  /// Soft pink — urgency badges (Expiring Soon).
  static const Color secondary = Color(0xFFF48FB1);

  /// Fresh green — positive / success states.
  static const Color tertiary = Color(0xFF4CAF50);

  /// Red — expiration alerts, errors.
  static const Color errorColor = Color(0xFFE53935);

  // -- Surfaces & backgrounds ------------------------------------------------

  /// Off-white background for general screens.
  static const Color backgroundColor = Color(0xFFF8F9FA);

  /// White surface for cards with subtle shadows.
  static const Color surfaceColor = Color(0xFFFFFFFF);

  /// Primary text color (titles, headers).
  static const Color onSurfaceColor = Color(0xFF212121);

  /// Secondary / metadata text.
  static const Color onSurfaceVariantColor = Color(0xFF757575);

  /// Outline borders — dividers and inactive states.
  static const Color outlineColor = Color(0xFFE0E0E0);

  // -- Dark-mode palette -----------------------------------------------------

  /// Brighter green for visibility on dark backgrounds.
  static const Color _darkPrimary = Color(0xFF81C784);

  /// Inverted background (dark).
  static const Color _darkBackground = Color(0xFF212121);

  /// Inverted surface (lighter card).
  static const Color _darkSurface = Color(0xFF303030);

  // -- Typography -------------------------------------------------------------

  /// Display large — 32px bold, hero titles.
  static const TextStyle displayLarge = TextStyle(
    fontSize: 32,
    fontWeight: FontWeight.bold,
  );

  /// Headline medium — 24px w600, section headers.
  static const TextStyle headlineMedium = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w600,
  );

  /// Title large — 20px w600, card titles.
  static const TextStyle titleLarge = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w600,
  );

  /// Body large — 16px regular, body text.
  static const TextStyle bodyLarge = TextStyle(fontSize: 16);

  /// Body medium — 14px medium, metadata labels.
  static const TextStyle bodyMedium = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
  );

  // -- Theme builders --------------------------------------------------------

  /// Build the light [ThemeData].
  static ThemeData buildLightTheme() {
    final base = ColorScheme.light(
      primary: primary,
      secondary: secondary,
      tertiary: tertiary,
      error: errorColor,
      surface: surfaceColor,
      onSurface: onSurfaceColor,
      onSecondary: surfaceColor, // pink bg → white text
      outline: outlineColor,
    );

    return ThemeData(
      colorScheme: base,
      brightness: Brightness.light,
      useMaterial3: true,

      scaffoldBackgroundColor: backgroundColor,

      appBarTheme: AppBarTheme(
        backgroundColor: surfaceColor,
        foregroundColor: onSurfaceColor,
        elevation: 0,
      ),

      filledButtonTheme: FilledButtonThemeData(
        style: ButtonStyle(
          backgroundColor: WidgetStateProperty.all(primary),

          padding: WidgetStateProperty.all(const EdgeInsets.symmetric(vertical: 16)),
          shape: WidgetStateProperty.all(
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
        ),
      ),

      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: outlineColor),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: outlineColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: primary, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: errorColor),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: errorColor, width: 2),
        ),
        filled: true,
        fillColor: surfaceColor,
      ),

      textTheme: TextTheme(
        displayLarge: displayLarge.copyWith(color: onSurfaceColor),
        headlineMedium: headlineMedium.copyWith(color: onSurfaceColor),
        titleLarge: titleLarge.copyWith(color: onSurfaceColor),
        bodyLarge: bodyLarge.copyWith(color: onSurfaceColor),
        bodyMedium: bodyMedium.copyWith(color: onSurfaceVariantColor),
      ),

      chipTheme: ChipThemeData(
        backgroundColor: const Color(0x1F2E7D32), // primary 12% alpha — avoids deprecated withOpacity
        selectedColor: primary,
        labelStyle: TextStyle(color: onSurfaceColor),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),

      cardTheme: CardThemeData(
        color: surfaceColor,
        elevation: 1,
        shadowColor: const Color(0x1A000000), // black 6% — avoids deprecated withOpacity in light theme
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    );
  }

  /// Build the dark [ThemeData] — inverts background ↔ surface and shifts primary to [_darkPrimary].
  static ThemeData buildDarkTheme() {
    final base = ColorScheme.dark(
      primary: _darkPrimary,
      secondary: secondary,
      tertiary: tertiary,
      error: errorColor,
      surface: _darkSurface,
      onSurface: Colors.white,
      onSecondary: surfaceColor, // pink bg → white text still works
      outline: const Color(0xFF424242),
    );

    return ThemeData(
      colorScheme: base,
      brightness: Brightness.dark,
      useMaterial3: true,

      scaffoldBackgroundColor: _darkBackground,

      appBarTheme: AppBarTheme(
        backgroundColor: _darkSurface,
        foregroundColor: Colors.white,
        elevation: 0,
      ),

      filledButtonTheme: FilledButtonThemeData(
        style: ButtonStyle(
          backgroundColor: WidgetStateProperty.all(_darkPrimary),
          padding: WidgetStateProperty.all(const EdgeInsets.symmetric(vertical: 16)),
          shape: WidgetStateProperty.all(
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
        ),
      ),

      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFF424242)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFF424242)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: _darkPrimary, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: errorColor),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: errorColor, width: 2),
        ),
        filled: true,
        fillColor: _darkSurface,
      ),

      textTheme: TextTheme(
        displayLarge: displayLarge.copyWith(color: Colors.white),
        headlineMedium: headlineMedium.copyWith(color: Colors.white),
        titleLarge: titleLarge.copyWith(color: Colors.white),
        bodyLarge: bodyLarge.copyWith(color: Colors.white70),
        bodyMedium: bodyMedium.copyWith(color: Colors.white54),
      ),

      chipTheme: ChipThemeData(
        backgroundColor: const Color(0x3381C784), // dark primary 20% alpha — avoids deprecated withOpacity
        selectedColor: _darkPrimary,
        labelStyle: const TextStyle(color: Colors.white),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),

      cardTheme: CardThemeData(
        color: _darkSurface,
        elevation: 2,
        shadowColor: const Color(0x4D000000), // black 30% — avoids deprecated withOpacity in dark theme
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    );
  }

  /// Convenience alias for backward compatibility with main.dart (legacy).
  static ThemeData get light => buildLightTheme();

  /// Convenience alias for backward compatibility with main.dart (legacy).
  static ThemeData get dark => buildDarkTheme();

  /// Use the system's preferred theme mode.
  static ThemeMode get mode => ThemeMode.system;
}
