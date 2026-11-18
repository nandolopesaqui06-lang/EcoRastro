import 'package:flutter/material.dart';

class AppTheme {
  static const verde = Color(0xFF2F7D57);
  static const bosque = Color(0xFF10261C);
  static const ambar = Color(0xFFC2691B);

  static ThemeData get light => _build(Brightness.light);
  static ThemeData get dark => _build(Brightness.dark);

  static ThemeData _build(Brightness brillo) {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(seedColor: verde, brightness: brillo),
      scaffoldBackgroundColor: brillo == Brightness.light
          ? const Color(0xFFF4F1E8)
          : null,
    );
  }
}
