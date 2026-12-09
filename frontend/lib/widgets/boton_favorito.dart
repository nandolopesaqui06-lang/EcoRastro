import 'package:flutter/material.dart';

/// Botón de presentación; su estado pertenece al ancestro común que lo usa.
class BotonFavorito extends StatelessWidget {
  const BotonFavorito({
    required this.esFavorita,
    required this.onChanged,
    super.key,
  });

  final bool esFavorita;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: esFavorita ? 'Quitar de favoritos' : 'Marcar como favorita',
      onPressed: () => onChanged(!esFavorita),
      icon: Icon(esFavorita ? Icons.favorite : Icons.favorite_border),
    );
  }
}
