import 'package:flutter/material.dart';

import '../../core/responsive_text.dart';
import 'data/especies_data.dart';
import 'models/especie.dart';
import 'species_detail_screen.dart';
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
  bool _abriendoDetalle = false;
  late final List<Especie> _especies = List.of(kEspecies);

  List<Especie> get _filtradas =>
      _especies.where((especie) => especie.categoria == _categoria).toList();

  @override
  Widget build(BuildContext context) {
    final especies = _filtradas;
    final escalaTexto = (MediaQuery.sizeOf(context).width / 390).clamp(
      0.9,
      1.15,
    );
    final colorScheme = Theme.of(context).colorScheme;
    final descubiertas = _especies.where((item) => item.descubierta).length;
    final progreso = _especies.isEmpty ? 0.0 : descubiertas / _especies.length;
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
                        fontSize: responsiveFontSize(context, 14),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Libro de especies',
                      style: TextStyle(
                        fontSize: responsiveFontSize(context, 28),
                        height: 1.1,
                        fontWeight: FontWeight.w800,
                        color: colorScheme.onSurface,
                      ),
                    ),
                    const SizedBox(height: 14),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '$descubiertas de ${_especies.length} registradas',
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: responsiveFontSize(context, 14),
                          ),
                        ),
                        Text(
                          '${(progreso * 100).round()}%',
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: responsiveFontSize(context, 14),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: LinearProgressIndicator(
                        value: progreso,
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
                              backgroundColor:
                                  colorScheme.surfaceContainerHighest,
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
                            itemBuilder: (context, index) => TarjetaEspecie(
                              especie: visibles[index],
                              escalaTexto: escalaTexto,
                              onTap: () => _abrirDetalle(visibles[index]),
                            ),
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
                          style: TextStyle(
                            fontWeight: FontWeight.w500,
                            fontSize: responsiveFontSize(context, 14),
                          ),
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

  Future<void> _abrirDetalle(Especie especie) async {
    if (_abriendoDetalle) return;
    _abriendoDetalle = true;
    final actualizada = await Navigator.of(context).push<Especie>(
      MaterialPageRoute(builder: (_) => SpeciesDetailScreen(especie: especie)),
    );
    _abriendoDetalle = false;
    if (!mounted || actualizada == null) return;

    setState(() {
      final indice = _especies.indexWhere((item) => identical(item, especie));
      if (indice != -1) _especies[indice] = actualizada;
    });
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            actualizada.favorita
                ? '${actualizada.nombre} agregada a favoritos'
                : '${actualizada.nombre} quitada de favoritos',
          ),
        ),
      );
  }
}
