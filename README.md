# EcoRastro

## Tema claro y oscuro

La configuración del tema está centralizada en `lib/tema/tema_app.dart`.
`colorSemillaEcoRastro` representa el color del cliente y alimenta la misma
función de construcción para `temaClaro` y `temaOscuro`. Los componentes usan
roles semánticos de `ColorScheme`, como `surface`, `onSurface`, `primary`,
`secondary` y `onSurfaceVariant`.

En `main.dart` se conectan ambos temas con `theme` y `darkTheme`. El selector
de Inicio alterna `ThemeMode.light` y `ThemeMode.dark`; el estado de navegación
se conserva al reconstruir la aplicación.

## Diseño adaptable

- `lib/core/app_shell.dart`: usa `MediaQuery.sizeOf(context).width`. Debajo de
  600 dp muestra `NavigationBar` y desde 600 dp muestra `NavigationRail`.
  En anchos de hasta 360 dp oculta las etiquetas de la barra inferior para
  evitar desbordamientos, incluyendo ventanas muy estrechas de 153 dp lógicos.
- `lib/features/libros/book_screen.dart`: usa
  `SliverGridDelegateWithMaxCrossAxisExtent` con tarjetas de hasta 260 dp.
  Así la cuadrícula obtiene automáticamente más columnas cuando hay espacio y
  conserva una lectura cómoda cuando el ancho es pequeño.
- La búsqueda del libro usa `MediaQuery.viewInsetsOf(context)` y
  `scrollPadding` para permanecer visible con el teclado. En poca altura se
  compacta el encabezado y se oculta el progreso secundario.

## Robustez y contraste

La revisión visual debe hacerse en estas condiciones: horizontal con teclado
abierto en Libro, tamaño de letra del sistema al máximo, con `SafeArea` y en
una ventana ancha o emulador de tableta. Las pantallas evitan colores fijos y
usan `TextTheme`/`ColorScheme` para que el contraste se mantenga en ambos
modos. Para Accessibility Scanner o WebAIM se deben comprobar el texto
principal (`onSurface` sobre `surface`) y secundario (`onSurfaceVariant` sobre
`surfaceContainerLow`) en claro y oscuro; estos roles fueron elegidos porque
Material 3 los define como pares de contenido y superficie contrastantes.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
