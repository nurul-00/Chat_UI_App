import 'package:flutter/material.dart';

/// Centralized colors, gradients, and text styles for the chat UI so the
/// visual language stays consistent across widgets.
class AppTheme {
  AppTheme._();

  static const Color primary = Color(0xFF16A085);
  static const Color primaryDark = Color(0xFF0E7C6B);
  static const Color background = Color(0xFFF4F7F6);
  static const Color userBubble = Color(0xFF16A085);
  static const Color assistantBubble = Colors.white;
  static const Color errorColor = Color(0xFFE74C3C);
  static const Color inputFill = Colors.white;

  static const LinearGradient appBarGradient = LinearGradient(
    colors: [Color(0xFF16A085), Color(0xFF0E7C6B)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static ThemeData themeData() {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: background,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primary,
        primary: primary,
      ),
      fontFamily: 'Roboto',
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        foregroundColor: Colors.white,
      ),
    );
  }
}
