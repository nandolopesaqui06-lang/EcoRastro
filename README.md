# EcoRastro

Aplicación móvil para registrar e identificar especies y consultar el libro de campo.

## Repositorio y distribución del trabajo

Repositorio del grupo: [github.com/nandolopesaqui06-lang/EcoRastro](https://github.com/nandolopesaqui06-lang/EcoRastro.git)

| Integrante | Pantalla o trabajo realizado | Commit solicitado |
|---|---|---|
| Diego_Lopez | Pantalla principal, tema claro/oscuro, navegación adaptable y búsqueda responsive del libro | `GPE S6: tema y diseño adaptable – Diego_Lopez` |
| Janneth Medina | Libro de especies, pantalla de detalle y favoritos | `GPE S6: tema y diseño adaptable – Janneth Medina` |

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

## Trabajo de Janneth Medina

Se conectó la lista del libro de especies con una pantalla de detalle:

- Al tocar una especie, se abre su detalle y se recibe el objeto seleccionado mediante el constructor.
- Desde el detalle se puede marcar o quitar la especie de favoritos. Al guardar y volver, el cambio se devuelve a la lista y se muestra un mensaje de confirmación.
- Se bloquean toques repetidos mientras se abre el detalle para evitar rutas duplicadas.
- La tarjeta del libro refleja el estado de favorito. La flecha y el gesto de retroceso permiten volver al libro.

## Ejecutar el proyecto

Con Flutter instalado, ejecuta:

```bash
flutter pub get
flutter run
```

## Recursos de Flutter

- [Documentación de Flutter](https://docs.flutter.dev/)
- [Codelab: crea tu primera aplicación Flutter](https://docs.flutter.dev/get-started/codelab)
