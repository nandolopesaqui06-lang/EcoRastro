import 'package:flutter/material.dart';

import '../features/home/home_screen.dart';
import '../features/camera/camera_screen.dart';
import '../features/book/book_screen.dart';
import '../features/map/map_screen.dart';

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _indice = 0;

  final _pantallas = const [
    HomeScreen(),
    CameraScreen(),
    BookScreen(),
    MapScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _indice, children: _pantallas),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _indice,
        onDestinationSelected: (i) => setState(() => _indice = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home), label: 'Inicio'),
          NavigationDestination(
            icon: Icon(Icons.photo_camera),
            label: 'Identificar',
          ),
          NavigationDestination(icon: Icon(Icons.menu_book), label: 'Libro'),
          NavigationDestination(icon: Icon(Icons.map), label: 'Mapa'),
        ],
      ),
    );
  }
}
