import 'package:flutter/material.dart';

// Shared colors
const primaryColor = Color(0xFF2C2C54);
const secondaryColor = Color(0xFF706FD3);
const tertiaryColor = Color(0xFFF7D794);
const errorColor = Color(0xFFFF6B6B);
const fabOrange = Color(0xFFFFA500);

class AppTheme {
  static ThemeData lightTheme(BuildContext context) {
    const colorScheme = ColorScheme(
      brightness: Brightness.light,
      primary: primaryColor,
      onPrimary: Colors.white,
      secondary: secondaryColor,
      onSecondary: Colors.white,
      tertiary: tertiaryColor,
      onTertiary: Colors.black,
      error: errorColor,
      onError: Colors.white,
      surface: Color(0xFFFFFFFF),
      onSurface: Color(0xFF232B43),
      surfaceContainerHighest: Color(0xFFF1F1F1),
      outline: Color(0xFFB3B3B3),
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: colorScheme.surface,
      cardColor: colorScheme.surface,
      canvasColor: colorScheme.surfaceContainerHighest,
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: fabOrange,
        foregroundColor: Colors.white,
      ),
    );
  }

  static ThemeData darkTheme(BuildContext context) {
    const colorScheme = ColorScheme(
      brightness: Brightness.dark,
      primary: primaryColor,
      onPrimary: Colors.white,
      secondary: secondaryColor,
      onSecondary: Colors.black,
      tertiary: tertiaryColor,
      onTertiary: Colors.black,
      error: errorColor,
      onError: Colors.white,
      surface: Color(0xFF232B43),
      onSurface: Colors.white,
      surfaceContainerHighest: Color(0xFF2E3750),
      outline: Color(0xFF5C5F7A),
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: colorScheme.surface,
      cardColor: colorScheme.surface,
      canvasColor: colorScheme.surfaceContainerHighest,
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: Color(0xFF3A445D),
        foregroundColor: fabOrange,
      ),
    );
  }
}
