import 'package:flutter/material.dart';

class ResumenFavorito extends StatelessWidget {
  const ResumenFavorito({required this.esFavorita, super.key});

  final bool esFavorita;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      child: ListTile(
        leading: Icon(
          esFavorita ? Icons.favorite : Icons.favorite_border,
          color: esFavorita ? colorScheme.primary : null,
        ),
        title: Text(
          esFavorita ? 'Está en tus favoritos' : 'Aún no es favorita',
        ),
        subtitle: const Text('Cambia el estado con el corazón de arriba.'),
      ),
    );
  }
}
