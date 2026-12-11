import 'package:flutter/material.dart';

import '../../core/responsive_text.dart';
import 'data/asset_especie_repository.dart';
import 'domain/especie_repository.dart';
import 'domain/filtro_especies.dart';
import 'models/especie.dart';
import 'species_detail_screen.dart';
import 'react_visual_screen.dart';
import 'widgets/tarjeta_especie.dart';

class BookScreen extends StatefulWidget {
  const BookScreen({this.repository = const AssetEspecieRepository(), super.key});

  final EspecieRepository repository;

  @override
  State<BookScreen> createState() => _BookScreenState();
}

class _BookScreenState extends State<BookScreen> {
  static const int _porPagina = 6;

  late final Future<List<Especie>> _carga = widget.repository.obtenerTodas();
  FiltroEspecies _filtro = const FiltroEspecies();
  int _pagina = 0;
  bool _abriendoDetalle = false;
  List<Especie> _especies = const [];
  final TextEditingController _busquedaController = TextEditingController();

  bool get _esFlora => _filtro.tipo == TipoCatalogo.flora;

  List<Especie> _filtrar(List<Especie> especies) {
    return aplicarFiltroEspecies(especies, _filtro);
  }

  List<String> _categoriasParaVista(List<Especie> especies) {
    final cats = especies
        .where((e) => e.esFlora == _esFlora)
        .map((e) => e.categoria)
        .where((c) => c.isNotEmpty)
        .toSet()
        .toList()
      ..sort();
    return ['Todos', ...cats];
  }

  @override
  void dispose() {
    _busquedaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final width = MediaQuery.sizeOf(context).width;
    final height = MediaQuery.sizeOf(context).height;
    final keyboardInset = MediaQuery.viewInsetsOf(context).bottom;
    final isLandscape = width > height;
    final isVeryNarrow = width <= 360;
    final isCompactHeight = height < 600 || keyboardInset > 0;
    final escalaTexto = (width / 390).clamp(0.9, 1.15);

    return FutureBuilder<List<Especie>>(
      future: _carga,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Center(child: Text('No se pudo cargar el CSV: ${snapshot.error}'));
        }
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }
        _especies = snapshot.data!;
        final especies = _filtrar(_especies);
        final categorias = _categoriasParaVista(_especies);
        final filtrosUso = _esFlora
            ? const ['Todos', 'Comestible', 'Medicinal', 'Venenosa']
            : const ['Todos', 'Carnívoro', 'Herbívoro', 'Omnívoro'];
        final descubiertas = _especies.where((item) => item.descubierta).length;
        final progreso = _especies.isEmpty ? 0.0 : descubiertas / _especies.length;
        final paginas = (especies.length / _porPagina).ceil();
        final paginaSegura = paginas == 0 ? 0 : _pagina.clamp(0, paginas - 1).toInt();
        final visibles = especies.skip(paginaSegura * _porPagina).take(_porPagina).toList();

        return ColoredBox(
          color: colorScheme.surface,
          child: SafeArea(
            child: Row(
              children: [
                Container(width: 12, color: colorScheme.primary),
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(
                      isVeryNarrow ? 6 : (isLandscape ? 12 : 18),
                      isCompactHeight ? 8 : (isLandscape ? 12 : 28),
                      isVeryNarrow ? 6 : (isLandscape ? 12 : 18),
                      isCompactHeight ? 8 : 12,
                    ),
                    child: Column( //CORECCIONM AGREGAR UN COMPONENTE QUE PERMITA HACER SCROL CUSTOM SCROL VIEW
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
                        // Selector Flora/Fauna
                        SegmentedButton<String>(
                          segments: const [
                            ButtonSegment(
                              value: 'Flora',
                              label: Text('Flora'),
                              icon: Icon(Icons.local_florist),
                            ),
                            ButtonSegment(
                              value: 'Fauna',
                              label: Text('Fauna'),
                              icon: Icon(Icons.pets),
                            ),
                          ],
                          selected: {_esFlora ? 'Flora' : 'Fauna'},
                          onSelectionChanged: (seleccion) => setState(() {
                            _filtro = _filtro.copyWith(
                              tipo: seleccion.first == 'Flora'
                                  ? TipoCatalogo.flora
                                  : TipoCatalogo.fauna,
                              grupo: 'Todos',
                              familia: 'Todas',
                              usoODieta: 'Todos',
                            );
                            _pagina = 0;
                          }),
                        ),
                        const SizedBox(height: 8),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: OutlinedButton.icon(
                            onPressed: () => Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) => const ReactVisualScreen(),
                              ),
                            ),
                            icon: const Icon(Icons.auto_awesome),
                            label: const Text('Vista interactiva'),
                          ),
                        ),
                        const SizedBox(height: 10),
                        // Buscador
                        Align(
                          alignment: Alignment.centerLeft,
                          child: ConstrainedBox(
                            constraints: BoxConstraints(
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
                                suffixIcon: _filtro.busqueda.isEmpty
                                    ? null
                                    : IconButton(
                                        tooltip: 'Limpiar búsqueda',
                                        icon: const Icon(Icons.clear),
                                        onPressed: () {
                                          _busquedaController.clear();
                                          setState(() {
                                            _filtro = _filtro.copyWith(busqueda: '');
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
                                  _filtro = _filtro.copyWith(busqueda: valor);
                                  _pagina = 0;
                                });
                              },
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        // Filtro de categoría
                        SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: categorias.map((categoria) {
                              final seleccionada = categoria == _filtro.grupo;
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
                                  backgroundColor: colorScheme.surfaceContainerHighest,
                                  selectedColor: colorScheme.primary,
                                  onSelected: (_) => setState(() {
                                    _filtro = _filtro.copyWith(grupo: categoria);
                                    _pagina = 0;
                                  }),
                                  shape: const StadiumBorder(),
                                  side: BorderSide.none,
                                ),
                              );
                            }).toList(),
                          ),
                        ),
                        if (_esFlora) ...[
                          const SizedBox(height: 8),
                          SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              children: filtrosUso.map((filtro) {
                                final seleccionado =
                                    filtro == _filtro.usoODieta;
                                return Padding(
                                  padding: const EdgeInsets.only(right: 8),
                                  child: ChoiceChip(
                                    label: Text(filtro),
                                    selected: seleccionado,
                                    showCheckmark: false,
                                    labelStyle: textTheme.labelLarge?.copyWith(
                                      color: seleccionado
                                          ? colorScheme.onPrimary
                                          : colorScheme.onSurface,
                                      fontWeight: FontWeight.w600,
                                    ),
                                    backgroundColor:
                                        colorScheme.surfaceContainerHighest,
                                    selectedColor: colorScheme.primary,
                                    onSelected: (_) => setState(() {
                                      _filtro = _filtro.copyWith(
                                        usoODieta: filtro,
                                      );
                                      _pagina = 0;
                                    }),
                                    shape: const StadiumBorder(),
                                    side: BorderSide.none,
                                  ),
                                );
                              }).toList(),
                            ),
                          ),
                        ],
                        const SizedBox(height: 8),
                        especies.isEmpty
                            ? Expanded(
                                child: Center(
                                  child: Text(
                                    _esFlora
                                        ? 'No hay registros de flora en el CSV.'
                                        : 'No se encontraron especies con estos filtros.',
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
                                  gridDelegate:
                                      const SliverGridDelegateWithMaxCrossAxisExtent(
                                    maxCrossAxisExtent: 260,
                                    crossAxisSpacing: 12,
                                    mainAxisSpacing: 12,
                                    // Tarjetas más altas para mostrar mejor la información
                                    // antes de abrir el detalle.
                                    childAspectRatio: 0.82,
                                  ),
                                  itemBuilder: (context, index) => TarjetaEspecie(
                                    especie: visibles[index],
                                    escalaTexto: escalaTexto,
                                    onTap: () => _abrirDetalle(visibles[index]),
                                  ),
                                ),
                              ),
                        const SizedBox(height: 6),
                        if (paginas > 0)
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              TextButton(
                                onPressed: paginaSegura > 0
                                    ? () => setState(() => _pagina--)
                                    : null,
                                child: const Text('‹ Anterior'),
                              ),
                              Text(
                                'Página ${paginaSegura + 1} de $paginas',
                                style: textTheme.labelMedium?.copyWith(
                                  fontSize: responsiveFontSize(context, 14),
                                ),
                              ),
                              TextButton(
                                onPressed: paginaSegura + 1 < paginas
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
      },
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
    if (!mounted) return;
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
