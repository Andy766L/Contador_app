
import 'package:flutter/material.dart';

/// A class that holds button styles and themes for the app.
class AppButtonStyles {
  /// Private constructor to prevent instantiation.
  AppButtonStyles._();

  /// The theme for [FloatingActionButton] widgets.
  static const FloatingActionButtonThemeData floatingActionButtonTheme = 
      FloatingActionButtonThemeData(
        backgroundColor: Color(0xFFDF004F), // Primary app color
        foregroundColor: Colors.white,      // Icon and text color
        shape: CircleBorder(),
      );

  /// The theme for [IconButton] widgets.
  static final IconButtonThemeData iconButtonTheme = IconButtonThemeData(
    style: IconButton.styleFrom(
      foregroundColor: const Color(0xFFDF004F), // Primary app color
      iconSize: 32,
    ),
  );
}
