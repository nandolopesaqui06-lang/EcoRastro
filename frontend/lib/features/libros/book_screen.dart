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
  String _busqueda = '';
  int _pagina = 0;
  bool _abriendoDetalle = false;
  late final List<Especie> _especies = List.of(kEspecies);
  final TextEditingController _busquedaController = TextEditingController();

  List<Especie> get _filtradas {
    final consulta = _busqueda.trim().toLowerCase();
    return _especies.where((especie) {
      final coincideCategoria = especie.categoria == _categoria;
      final coincideBusqueda = consulta.isEmpty ||
          especie.nombre.toLowerCase().contains(consulta) ||
          especie.detalle.toLowerCase().contains(consulta);
      return coincideCategoria && coincideBusqueda;
    }).toList();
  }

  @override
  void dispose() {
    _busquedaController.dispose();
    super.dispose();
  }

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
                // En horizontal reducimos el espacio superior para que la
                // búsqueda permanezca visible junto con el teclado.
                padding: EdgeInsets.fromLTRB(
                  isVeryNarrow ? 6 : (isLandscape ? 12 : 18),
                  isCompactHeight ? 8 : (isLandscape ? 12 : 28),
                  isVeryNarrow ? 6 : (isLandscape ? 12 : 18),
                  isCompactHeight ? 8 : 12,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'MI LIBRO DE CAMPO',
                      style: textTheme.labelLarge?.copyWith(
                        color: colorScheme.primary,
                        fontWeight: FontWeight.w600,
                        fontSize: responsiveFontSize(context, 14),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Libro de especies',
                      style: textTheme.headlineSmall?.copyWith(
                        fontSize: isVeryNarrow
                            ? 20
                            : (isCompactHeight ? 24 : 28),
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
                    ],
                    Align(
                      alignment: Alignment.centerLeft,
                      child: ConstrainedBox(
                        constraints: BoxConstraints(
                          // En horizontal evitamos que el campo se estire
                          // demasiado y mantenemos visible el texto escrito.
                          maxWidth: isLandscape ? 520 : double.infinity,
                        ),
                        child: TextField(
                          controller: _busquedaController,
                          textInputAction: TextInputAction.search,
                          scrollPadding: EdgeInsets.only(
                            bottom: keyboardInset + 24,
                          ),
                          decoration: InputDecoration(
                            hintText: 'Buscar especie',
                            prefixIcon: const Icon(Icons.search),
                            suffixIcon: _busqueda.isEmpty
                                ? null
                                : IconButton(
                                    tooltip: 'Limpiar búsqueda',
                                    icon: const Icon(Icons.clear),
                                    onPressed: () {
                                      _busquedaController.clear();
                                      setState(() {
                                        _busqueda = '';
                                        _pagina = 0;
                                      });
                                    },
                                  ),
                            filled: true,
                            fillColor: colorScheme.surfaceContainerHighest,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(14),
                              borderSide: BorderSide.none,
                            ),
                          ),
                          onChanged: (valor) {
                            setState(() {
                              _busqueda = valor;
                              _pagina = 0;
                            });
                          },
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
                    const SizedBox(height: 12),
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
                              labelStyle: textTheme.labelLarge?.copyWith(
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
                    especies.isEmpty
                        ? Expanded(
                            child: Center(
                              child: Text(
                                'No se encontraron especies.',
                                style: textTheme.bodyMedium?.copyWith(
                                  color: colorScheme.onSurfaceVariant,
                                ),
                              ),
                            ),
                          )
                        : Expanded(
                            child: GridView.builder(
                              padding: EdgeInsets.zero,
                              itemCount: visibles.length,
                              // SliverGridDelegateWithMaxCrossAxisExtent usa el
                              // ancho real disponible: las tarjetas mantienen
                              // cerca de 260 dp para conservar una lectura cómoda.
                              gridDelegate:
                                  const SliverGridDelegateWithMaxCrossAxisExtent(
                                maxCrossAxisExtent: 260,
                                crossAxisSpacing: 12,
                                mainAxisSpacing: 12,
                                childAspectRatio: 1.08,
                              ),
                              itemBuilder: (context, index) => TarjetaEspecie(
                                especie: visibles[index],
                                escalaTexto: escalaTexto,
                                onTap: () => _abrirDetalle(visibles[index]),
                              ),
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
                          style: textTheme.labelMedium?.copyWith(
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