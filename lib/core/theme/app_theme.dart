
import 'package:andrea/core/theme/button_styles.dart';
import 'package:flutter/material.dart';

/// A class that defines the application's theme.
class AppTheme {
  /// Private constructor to prevent instantiation.
  AppTheme._();

  /// The primary color for the application.
  static const Color _primaryColor = Color(0xFFDF004F);

  /// The main theme data for the application.
  static final ThemeData theme = ThemeData(
    // Enable Material Design 3
    useMaterial3: true,

    // Define the color scheme from a seed color
    colorScheme: ColorScheme.fromSeed(
      seedColor: _primaryColor,
      primary: _primaryColor, // Explicitly set the primary color
    ),

    // Apply the custom button themes
    floatingActionButtonTheme: AppButtonStyles.floatingActionButtonTheme,
    iconButtonTheme: AppButtonStyles.iconButtonTheme,

    // Optional: Define a global text theme if needed, 
    // but specific styles are in AppTextStyles for direct use.
    textTheme: const TextTheme(
      bodyLarge: TextStyle(color: Colors.black87),
      bodyMedium: TextStyle(color: Colors.black54),
    ),

    // Set up the AppBar theme
    appBarTheme: const AppBarTheme(
      backgroundColor: _primaryColor,
      foregroundColor: Colors.white, // Title and icon color
      centerTitle: true,
      elevation: 2,
    ),
  );
}
