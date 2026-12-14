import 'package:flutter/material.dart';

class BrandTheme {
  static const bg = Color(0xFF080D19);
  static const surface = Color(0xFF111B2D);
  static const surface2 = Color(0xFF17243A);
  static const purple = Color(0xFF6C63FF);
  static const cyan = Color(0xFF20C7D9);
  static const green = Color(0xFF80D98B);
  static const muted = Color(0xFFADB8CA);

  static final dark = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: bg,
    colorScheme: const ColorScheme.dark(
      primary: purple, secondary: cyan, surface: surface,
    ),
    useMaterial3: true,
  );
}
