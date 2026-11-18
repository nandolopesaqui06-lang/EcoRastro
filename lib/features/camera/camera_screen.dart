import 'package:flutter/material.dart';

import '../../core/widgets/placeholder_screen.dart';

class CameraScreen extends StatelessWidget {
  const CameraScreen({super.key});

  @override
  Widget build(BuildContext context) => const PlaceholderScreen(
    titulo: 'Identificar',
    icono: Icons.photo_camera,
    descripcion: 'Aquí irá la cámara.',
  );
}
