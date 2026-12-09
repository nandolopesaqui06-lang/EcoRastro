import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static const verdeBosque = Color(0xFF1B5E3B);
  static const verdeNatural = Color(0xFF4CAF50);
  static const verdeHoja = Color(0xFFA7D96B);
  static const amarilloSol = Color(0xFFF4B400);
  static const tierra = Color(0xFF8D6E63);
  static const cielo = Color(0xFF6EC1E4);

  // Alias de compatibilidad para pantallas existentes.
  static const verde = verdeBosque;

  static ThemeData get light => _build(Brightness.light);
  static ThemeData get dark => _build(Brightness.dark);

  static ThemeData _build(Brightness brillo) {
    final oscuro = brillo == Brightness.dark;
    final scheme = oscuro
        ? const ColorScheme.dark(
            primary: verdeNatural,
            onPrimary: Colors.white,
            secondary: verdeHoja,
            onSecondary: Color(0xFF15351F),
            tertiary: cielo,
            surface: Color(0xFF10261C),
          )
        : const ColorScheme.light(
            primary: verdeBosque,
            onPrimary: Colors.white,
            secondary: verdeNatural,
            onSecondary: Colors.white,
            tertiary: amarilloSol,
            surface: Color(0xFFF9FBF6),
            surfaceContainerLow: Color(0xFFF1F7EC),
            surfaceContainerHighest: Color(0xFFE4EFDE),
            outlineVariant: Color(0xFFC6D8C2),
          );
    final baseTextTheme = oscuro
        ? GoogleFonts.nunitoTextTheme(ThemeData.dark().textTheme)
        : GoogleFonts.nunitoTextTheme(ThemeData.light().textTheme);
    final titleTextTheme = GoogleFonts.montserratTextTheme(baseTextTheme);
    final textTheme = baseTextTheme.copyWith(
      displayLarge: titleTextTheme.displayLarge,
      displayMedium: titleTextTheme.displayMedium,
      displaySmall: titleTextTheme.displaySmall,
      headlineLarge: titleTextTheme.headlineLarge,
      headlineMedium: titleTextTheme.headlineMedium,
      headlineSmall: titleTextTheme.headlineSmall,
      titleLarge: titleTextTheme.titleLarge,
      titleMedium: titleTextTheme.titleMedium,
      titleSmall: titleTextTheme.titleSmall,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      textTheme: textTheme,
      scaffoldBackgroundColor: brillo == Brightness.light
          ? const Color(0xFFF9FBF6)
          : const Color(0xFF10261C),
      appBarTheme: AppBarTheme(
        backgroundColor: scheme.surface,
        foregroundColor: scheme.onSurface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
      ),
      cardTheme: CardThemeData(
        color: scheme.surfaceContainerLow,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: scheme.outlineVariant),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: scheme.surfaceContainerLow,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: scheme.outlineVariant),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: scheme.outlineVariant),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: scheme.primary, width: 2),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(48, 50),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(48, 50),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: scheme.surfaceContainerLow,
        indicatorColor: scheme.primary.withValues(alpha: 0.16),
        surfaceTintColor: Colors.transparent,
      ),
    );
  }
}
