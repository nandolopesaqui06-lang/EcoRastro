import 'package:flutter/material.dart';

import '../../core/widgets/placeholder_screen.dart';

class BookScreen extends StatelessWidget {
  const BookScreen({super.key});

  @override
  Widget build(BuildContext context) => const PlaceholderScreen(
    titulo: 'Libro de especies',
    icono: Icons.menu_book,
    descripcion: 'Aquí irá el libro de especies.',
  );
}
