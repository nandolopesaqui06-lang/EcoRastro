import 'package:flutter/material.dart';

// Color del cliente EcoRastro usado como semilla de ambas paletas.
const colorSemillaEcoRastro = Color(0xFF2F7D57);

final ThemeData temaClaro = _construirTema(Brightness.light);
final ThemeData temaOscuro = _construirTema(Brightness.dark);

// Las dos variantes comparten esta función para conservar los mismos roles
// de color, tipografía y componentes en claro y oscuro.
ThemeData _construirTema(Brightness brillo) {
  final scheme = ColorScheme.fromSeed(
    seedColor: colorSemillaEcoRastro,
    brightness: brillo,
  );

  return ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    scaffoldBackgroundColor: brillo == Brightness.light
        ? const Color(0xFFF4F1E8)
        : const Color(0xFF0D1712),
    appBarTheme: AppBarTheme(
      backgroundColor: scheme.surface,
      foregroundColor: scheme.onSurface,
      elevation: 0,
    ),
    cardTheme: CardThemeData(
      color: scheme.surfaceContainerLow,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: scheme.outlineVariant),
      ),
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: scheme.surfaceContainerLow,
      indicatorColor: scheme.primary.withValues(alpha: 0.16),
    ),
  );
}
