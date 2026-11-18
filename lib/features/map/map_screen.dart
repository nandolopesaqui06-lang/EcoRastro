import 'package:flutter/material.dart';

import '../../core/widgets/placeholder_screen.dart';

class MapScreen extends StatelessWidget {
  const MapScreen({super.key});

  @override
  Widget build(BuildContext context) => const PlaceholderScreen(
    titulo: 'Mapa',
    icono: Icons.map,
    descripcion: 'Aquí irá el mapa de avistamientos.',
  );
}
