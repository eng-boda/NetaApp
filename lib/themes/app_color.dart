import 'package:flutter/material.dart';

class AppColors {
  // Light theme colors
  static const Color lightBackground = Color(0xFFF6F6F6);
  static const Color lightText = Colors.black;
  static const Color lightButton = Color(0xFF222222);

  // Dark theme colors
  static const Color darkBackground = Color(0xFF121212);
  static const Color darkText = Colors.white;
  static const Color darkButton = Color(0xFFBB86FC);

  static const List<Color> lightGradient = [
    Color(0xFF2193b0),
    Color(0xFF6dd5ed),
  ];

  // 🌙 Dark Theme Gradient (نغمة بنفسجية نيلية)
  static const List<Color> darkGradient = [
    Color(0xFF35113C),
    Color(0xFF6D7CED),
  ];

  // 🖋️ Text colors
  static const Color textLight = Colors.white;
  static const Color textFaded = Colors.white70;

  // 🔘 Buttons and accents
  static const Color buttonLight = Colors.white;
  static const Color buttonTextDark = Color(0xFF203A43);
}
