import 'package:flutter/material.dart';

class AppColors {
  AppColors._(); // Prevent object creation

  static const Color primary = Color(0xFF673AB7);
  static const Color primaryLight = Color(0xFF9575CD);
  static const Color primaryDark = Color(0xFF512DA8);

  // Accent Colors
  static const Color accent = Color(0xFFFFC107);

  // Background Colors
  static const Color background = Color(0xFFF5F5F5);
  static const Color white = Colors.white;
  static const Color white70 = Colors.white70;

  static const Color black = Colors.black;
  static const Color black87 = Colors.black87;

  static const Color grey = Colors.grey;
  static const Color pink = Colors.pink;
  static const Color blue = Colors.blue;

  static const Color green = Colors.green;
  static const Color oranage = Colors.orange;

  static const Color lightgreen = Colors.lightGreen;
  static const Color red = Colors.red;

  // Text Colors
  static const Color textDark = Color(0xFF212121);
  static const Color textLight = Color(0xFFFFFFFF);
  static const Color textGrey = Color(0xFF757575);

  // Shadow Colors
  static const Color shadow = Colors.black12;

  // Error & Success
  static const Color error = Color(0xFFD32F2F);
  static const Color success = Color(0xFF388E3C);

  // Custom Gradients
  static const LinearGradient purpleGradient = LinearGradient(
    colors: [Color(0xFF673AB7), Color(0xFF9575CD)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
