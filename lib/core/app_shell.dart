import 'package:flutter/material.dart';

import '../features/home/home_screen.dart';
import '../features/camera/camera_screen.dart';
import '../features/libros/book_screen.dart';
import '../features/map/map_screen.dart';

class AppShell extends StatefulWidget {
  const AppShell({
    required this.isDarkMode,
    required this.onToggleTheme,
    super.key,
  });

  final bool isDarkMode;
  final VoidCallback onToggleTheme;

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _indice = 0;

  @override
  Widget build(BuildContext context) {
    // Medimos el ancho disponible, no el tipo de dispositivo. A partir de
    // 600 dp la barra lateral deja espacio suficiente para navegación fija.
    final anchoDisponible = MediaQuery.sizeOf(context).width;
    final altoDisponible = MediaQuery.sizeOf(context).height;
    final tecladoAbierto = MediaQuery.viewInsetsOf(context).bottom > 0;
    final usarRail = anchoDisponible >= 600;
    // Hasta 153 dp lógicos ocultamos etiquetas para evitar desbordamientos.
    final ocultarEtiquetas = anchoDisponible <= 360;
    final railCompacto = altoDisponible < 600 || tecladoAbierto;

    final contenido = IndexedStack(
      index: _indice,
      children: [
        HomeScreen(
          isDarkMode: widget.isDarkMode,
          onToggleTheme: widget.onToggleTheme,
        ),
        const CameraScreen(),
        const BookScreen(),
        const MapScreen(),
      ],
    );

    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: usarRail
          ? Row(
              children: [
                NavigationRail(
                  selectedIndex: _indice,
                  onDestinationSelected: (i) =>
                      setState(() => _indice = i),
                  // Con poca altura ocultamos las etiquetas para que el rail
                  // no desborde cuando el teclado ocupa parte de la ventana.
                  labelType: railCompacto
                      ? NavigationRailLabelType.none
                      : NavigationRailLabelType.all,
                  destinations: const [
                    NavigationRailDestination(
                      icon: Icon(Icons.home),
                      label: Text('Inicio'),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.photo_camera),
                      label: Text('Identificar'),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.menu_book),
                      label: Text('Libro'),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.map),
                      label: Text('Mapa'),
                    ),
                  ],
                ),
                Expanded(child: contenido),
              ],
            )
          : contenido,
      bottomNavigationBar: usarRail
          ? null
          : NavigationBar(
              selectedIndex: _indice,
              onDestinationSelected: (i) => setState(() => _indice = i),
              labelBehavior: ocultarEtiquetas
                  ? NavigationDestinationLabelBehavior.alwaysHide
                  : NavigationDestinationLabelBehavior.alwaysShow,
              destinations: const [
                NavigationDestination(icon: Icon(Icons.home), label: 'Inicio'),
                NavigationDestination(
                  icon: Icon(Icons.photo_camera),
                  label: 'Identificar',
                ),
                NavigationDestination(
                  icon: Icon(Icons.menu_book),
                  label: 'Libro',
                ),
                NavigationDestination(icon: Icon(Icons.map), label: 'Mapa'),
              ],
            ),
    );
  }
}
