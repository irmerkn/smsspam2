import 'package:flutter/material.dart';

class AppTheme {
  static const Color bg = Color(0xFF2B3E50);
  static const Color panel = Color(0xFF2C3E50);
  static const Color header = Color(0xFF34495E);
  static const Color green = Color(0xFF2ECC71);
  static const Color yellow = Color(0xFFF1C40F);
  static const Color red = Color(0xFFE74C3C);

  static ThemeData get light => ThemeData(
    colorScheme: ColorScheme.fromSeed(seedColor: header),
    scaffoldBackgroundColor: bg,
    useMaterial3: true,
    textTheme: const TextTheme(
      titleLarge: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      bodyMedium: TextStyle(fontSize: 14),
    ),
  );
}
