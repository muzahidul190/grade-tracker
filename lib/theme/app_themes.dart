import 'package:flutter/material.dart';

class AppThemes {
  static final ColorScheme _lightScheme = ColorScheme.fromSeed(
    seedColor: const Color(0xFF16697A),
    brightness: Brightness.light,
  );

  static final ColorScheme _darkScheme = ColorScheme.fromSeed(
    seedColor: const Color(0xFF8FD6E1),
    brightness: Brightness.dark,
  );

  static ThemeData get light {
    return ThemeData(
      useMaterial3: true,
      colorScheme: _lightScheme,
      scaffoldBackgroundColor: _lightScheme.surface,
      appBarTheme: AppBarTheme(
        centerTitle: true,
        backgroundColor: _lightScheme.primaryContainer,
        foregroundColor: _lightScheme.onPrimaryContainer,
      ),
      cardTheme: CardThemeData(
        color: _lightScheme.surfaceContainerHighest,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: _lightScheme.surfaceContainerHighest,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }

  static ThemeData get dark {
    return ThemeData(
      useMaterial3: true,
      colorScheme: _darkScheme,
      scaffoldBackgroundColor: _darkScheme.surface,
      appBarTheme: AppBarTheme(
        centerTitle: true,
        backgroundColor: _darkScheme.primaryContainer,
        foregroundColor: _darkScheme.onPrimaryContainer,
      ),
      cardTheme: CardThemeData(
        color: _darkScheme.surfaceContainerHighest,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: _darkScheme.surfaceContainerHighest,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }
}
