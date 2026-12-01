import 'package:flutter/material.dart';

class PlaceholderScreen extends StatelessWidget {
  final String titulo;
  final IconData icono;
  final String descripcion;

  const PlaceholderScreen({
    super.key,
    required this.titulo,
    required this.icono,
    required this.descripcion,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(titulo)),
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
              Icon(icono, size: 64),
              const SizedBox(height: 16),
              Text(descripcion, textAlign: TextAlign.center),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
