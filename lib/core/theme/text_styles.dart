
import 'package:flutter/material.dart';

/// A class that holds text styles for the app, ensuring consistency.
class AppTextStyles {
  /// Private constructor to prevent instantiation.
  AppTextStyles._();

  /// The text style for the counter's number display.
  static const TextStyle counterNumber = TextStyle(
    fontSize: 48,
    fontWeight: FontWeight.bold,
  );

  /// The text style for the label below the counter number (e.g., "clicks").
  static const TextStyle counterLabel = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w500,
  );
}
