import 'package:flutter/material.dart';
import 'package:animations/animations.dart';

import '../features/home/home_screen.dart';
import '../features/camera/camera_screen.dart';
import '../features/libros/book_screen.dart';
import '../features/mapa/mapa_screen.dart';
import '../features/audio/bird_sound_screen.dart';

class AppShell extends StatefulWidget {
  const AppShell({
    required this.isDarkMode,
    required this.onToggleTheme,
    required this.onLogout,
    super.key,
  });

  final bool isDarkMode;
  final VoidCallback onToggleTheme;
  final VoidCallback onLogout;

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _indice = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageTransitionSwitcher(
        duration: const Duration(milliseconds: 380),
        transitionBuilder: (child, primaryAnimation, secondaryAnimation) =>
            SharedAxisTransition(
              animation: primaryAnimation,
              secondaryAnimation: secondaryAnimation,
              transitionType: SharedAxisTransitionType.horizontal,
              fillColor: Theme.of(context).colorScheme.surface,
              child: child,
            ),
        child: KeyedSubtree(
          key: ValueKey(_indice),
          child: [
            HomeScreen(
              isDarkMode: widget.isDarkMode,
              onToggleTheme: widget.onToggleTheme,
              onLogout: widget.onLogout,
              onOpenCamera: () => setState(() => _indice = 1),
              onOpenBook: () => setState(() => _indice = 2),
              onOpenAudio: () => setState(() => _indice = 4),
            ),
            CameraScreen(
              isActive: _indice == 1,
              onClose: () => setState(() => _indice = 0),
            ),
            const BookScreen(),
            const MapaScreen(),
            BirdSoundScreen(isActive: _indice == 4),
          ][_indice],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _indice,
        onDestinationSelected: (i) => setState(() => _indice = i),
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Inicio',
          ),
          NavigationDestination(
            icon: Icon(Icons.center_focus_weak),
            selectedIcon: Icon(Icons.center_focus_strong),
            label: 'Identificar',
          ),
          NavigationDestination(
            icon: Icon(Icons.menu_book_outlined),
            selectedIcon: Icon(Icons.menu_book_rounded),
            label: 'Libro',
          ),
          NavigationDestination(
            icon: Icon(Icons.map_outlined),
            selectedIcon: Icon(Icons.map_rounded),
            label: 'Mapa',
          ),
          NavigationDestination(
            icon: Icon(Icons.music_note_outlined),
            selectedIcon: Icon(Icons.graphic_eq_rounded),
            label: 'Sonidos',
          ),
        ],
      ),
    );
  }
}
