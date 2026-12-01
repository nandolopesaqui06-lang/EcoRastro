import 'package:flutter/material.dart';

import 'data/especies_data.dart';
import 'models/especie.dart';
import 'widgets/tarjeta_especie.dart';

class BookScreen extends StatefulWidget {
  const BookScreen({super.key});

  @override
  State<BookScreen> createState() => _BookScreenState();
}

class _BookScreenState extends State<BookScreen> {
  static const int _porPagina = 6;

  String _categoria = 'Aves';
  int _pagina = 0;

  List<Especie> get _filtradas =>
      kEspecies.where((especie) => especie.categoria == _categoria).toList();

  @override
  Widget build(BuildContext context) {
    final especies = _filtradas;
    final colorScheme = Theme.of(context).colorScheme;
    final paginas = (especies.length / _porPagina).ceil();
    final inicio = _pagina * _porPagina;
    final visibles = especies.skip(inicio).take(_porPagina).toList();

    return ColoredBox(
      color: colorScheme.surface,
      child: SafeArea(
        child: Row(
          children: [
            Container(width: 12, color: colorScheme.primary),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(18, 28, 18, 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'MI LIBRO DE CAMPO',
                      style: TextStyle(
                        color: colorScheme.primary,
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Libro de especies',
                      style: TextStyle(
                        fontSize: 28,
                        height: 1.1,
                        fontWeight: FontWeight.w800,
                        color: colorScheme.onSurface,
                      ),
                    ),
                    const SizedBox(height: 14),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        Text(
                          '12 de 20 descubiertas',
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                        Text('60%', style: TextStyle(fontWeight: FontWeight.w600)),
                      ],
                    ),
                    const SizedBox(height: 6),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: LinearProgressIndicator(
                        value: .6,
                        minHeight: 10,
                        backgroundColor: colorScheme.surfaceContainerHighest,
                        color: colorScheme.primary,
                      ),
                    ),
                    const SizedBox(height: 14),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: kCategorias.map((categoria) {
                          final seleccionada = categoria == _categoria;
                          return Padding(
                            padding: const EdgeInsets.only(right: 8),
                            child: ChoiceChip(
                              label: Text(categoria),
                              selected: seleccionada,
                              showCheckmark: false,
                              labelStyle: TextStyle(
                                color: seleccionada
                                    ? colorScheme.onPrimary
                                    : colorScheme.onSurface,
                                fontWeight: FontWeight.w600,
                              ),
                              backgroundColor: colorScheme.surfaceContainerHighest,
                              selectedColor: colorScheme.primary,
                              onSelected: (_) => setState(() {
                                _categoria = categoria;
                                _pagina = 0;
                              }),
                              shape: const StadiumBorder(),
                              side: BorderSide.none,
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Expanded(
                      child: LayoutBuilder(
                        builder: (context, constraints) {
                          final ancho = (constraints.maxWidth - 12) / 2;
                          return GridView.builder(
                            padding: EdgeInsets.zero,
                            itemCount: visibles.length,
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              crossAxisSpacing: 12,
                              mainAxisSpacing: 12,
                              mainAxisExtent: ancho * 0.98,
                            ),
                            itemBuilder: (context, index) =>
                                TarjetaEspecie(especie: visibles[index]),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        TextButton(
                          onPressed: _pagina > 0
                              ? () => setState(() => _pagina--)
                              : null,
                          child: const Text('‹ Anterior'),
                        ),
                        Text(
                          'Página ${_pagina + 1} de $paginas',
                          style: const TextStyle(fontWeight: FontWeight.w500),
                        ),
                        TextButton(
                          onPressed: _pagina + 1 < paginas
                              ? () => setState(() => _pagina++)
                              : null,
                          child: const Text('Siguiente ›'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
