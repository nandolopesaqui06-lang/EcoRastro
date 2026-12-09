import 'package:flutter/material.dart';

import '../../core/responsive_text.dart';
import 'species.dart';
import 'species_detail_screen.dart';

class BookScreen extends StatefulWidget {
  const BookScreen({super.key});

  @override
  State<BookScreen> createState() => _BookScreenState();
}

class _BookScreenState extends State<BookScreen> {
  static const _categorias = ['Aves', 'Mamíferos', 'Anfibios'];
  final List<_Especie> _especies = [
    _Especie('Colibrí', 'Aves', 'Visto 3 veces', Color(0xFF2F805B), true),
    _Especie('Tángara', 'Aves', 'Visto 1 vez', Color(0xFF3B927E), true),
    _Especie(
      'Rana de cristal',
      'Anfibios',
      'Visto 2 veces',
      Color(0xFF5B9B4C),
      true,
    ),
    _Especie(
      'Oso de anteojos',
      'Mamíferos',
      'Amenazada · ubicación protegida',
      Color(0xFF795A3B),
      true,
    ),
    _Especie('????', 'Aves', 'Sin avistar', Color(0xFFB8B3A3), false),
    _Especie('????', 'Mamíferos', 'Sin avistar', Color(0xFFB8B3A3), false),
    _Especie('Tucán andino', 'Aves', 'Visto 2 veces', Color(0xFFCA8545), true),
    _Especie(
      'Mono aullador',
      'Mamíferos',
      'Sin avistar',
      Color(0xFFB8B3A3),
      false,
    ),
    _Especie(
      'Rana marsupial',
      'Anfibios',
      'Sin avistar',
      Color(0xFFB8B3A3),
      false,
    ),
    _Especie('Carpintero', 'Aves', 'Visto 1 vez', Color(0xFF8A654B), true),
    _Especie('Ardilla', 'Mamíferos', 'Sin avistar', Color(0xFFB8B3A3), false),
    _Especie(
      'Sapo andino',
      'Anfibios',
      'Sin avistar',
      Color(0xFFB8B3A3),
      false,
    ),
    _Especie('Gorrión', 'Aves', 'Sin avistar', Color(0xFFB8B3A3), false),
    _Especie('Zarigüeya', 'Mamíferos', 'Sin avistar', Color(0xFFB8B3A3), false),
    _Especie(
      'Rana de lluvia',
      'Anfibios',
      'Sin avistar',
      Color(0xFFB8B3A3),
      false,
    ),
    _Especie('Mirlo', 'Aves', 'Sin avistar', Color(0xFFB8B3A3), false),
    _Especie('Puma', 'Mamíferos', 'Sin avistar', Color(0xFFB8B3A3), false),
    _Especie(
      'Rana cohete',
      'Anfibios',
      'Sin avistar',
      Color(0xFFB8B3A3),
      false,
    ),
    _Especie('Tangara azul', 'Aves', 'Sin avistar', Color(0xFFB8B3A3), false),
    _Especie('Venado', 'Mamíferos', 'Sin avistar', Color(0xFFB8B3A3), false),
  ];

  String _categoria = 'Aves';
  int _pagina = 0;
  bool _abriendoDetalle = false;
  static const _porPagina = 6;

  List<_Especie> get _filtradas =>
      _especies.where((especie) => especie.categoria == _categoria).toList();

  @override
  Widget build(BuildContext context) {
    final escalaTexto = (MediaQuery.sizeOf(context).width / 390).clamp(
      0.9,
      1.15,
    );
    final especies = _filtradas;
    final paginas = (especies.length / _porPagina).ceil();
    final inicio = _pagina * _porPagina;
    final visibles = especies.skip(inicio).take(_porPagina).toList();

    return ColoredBox(
      color: const Color(0xFFF4F1E8),
      child: SafeArea(
        child: Row(
          children: [
            Container(width: 12, color: const Color(0xFF10261C)),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(18, 28, 18, 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'MI LIBRO DE CAMPO',
                      style: TextStyle(
                        color: Color(0xFF245A48),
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
                        color: Color(0xFF10261C),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '12 de 20 descubiertas',
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: responsiveFontSize(context, 14),
                          ),
                        ),
                        Text(
                          '60%',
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
                      child: const LinearProgressIndicator(
                        value: .6,
                        minHeight: 10,
                        backgroundColor: Color(0xFFDCD8CA),
                        color: Color(0xFF2F805B),
                      ),
                    ),
                    const SizedBox(height: 14),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: _categorias.map((categoria) {
                          final seleccionada = categoria == _categoria;
                          return Padding(
                            padding: const EdgeInsets.only(right: 8),
                            child: ChoiceChip(
                              label: Text(categoria),
                              selected: seleccionada,
                              showCheckmark: false,
                              labelStyle: TextStyle(
                                color: seleccionada
                                    ? Colors.white
                                    : const Color(0xFF10261C),
                                fontWeight: FontWeight.w600,
                              ),
                              backgroundColor: Colors.white,
                              selectedColor: const Color(0xFF10261C),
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
                            itemBuilder: (context, index) => _TarjetaEspecie(
                              especie: visibles[index],
                              onTap: () => _abrirDetalle(visibles[index]),
                              escalaTexto: escalaTexto,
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

  Future<void> _abrirDetalle(_Especie especie) async {
    if (_abriendoDetalle) return;
    _abriendoDetalle = true;
    final actualizada = await Navigator.of(context).push<Especie>(
      MaterialPageRoute(builder: (_) => SpeciesDetailScreen(especie: especie)),
    );
    _abriendoDetalle = false;
    if (!mounted || actualizada == null) return;

    setState(() {
      final indice = _especies.indexWhere((item) => identical(item, especie));
      if (indice != -1) _especies[indice] = _Especie.actualizada(actualizada);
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

class _Especie extends Especie {
  const _Especie(
    String nombre,
    String categoria,
    String detalle,
    Color color,
    bool descubierta,
  ) : super(
        nombre: nombre,
        categoria: categoria,
        detalle: detalle,
        color: color,
        descubierta: descubierta,
      );

  _Especie.actualizada(Especie especie)
    : super(
        nombre: especie.nombre,
        categoria: especie.categoria,
        detalle: especie.detalle,
        color: especie.color,
        descubierta: especie.descubierta,
        favorita: especie.favorita,
      );
}

class _TarjetaEspecie extends StatelessWidget {
  const _TarjetaEspecie({
    required this.especie,
    required this.onTap,
    required this.escalaTexto,
  });

  final _Especie especie;
  final VoidCallback onTap;
  final double escalaTexto;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: const Color(0xFFE5DCC8)),
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              flex: 3,
              child: ColoredBox(
                color: especie.color,
                child: Center(
                  child: Text(
                    especie.descubierta ? '[Foto]' : 'Por descubrir',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 13 * escalaTexto,
                    ),
                  ),
                ),
              ),
            ),
            Expanded(
              flex: 1,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(11, 8, 8, 6),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            especie.nombre,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 15 * escalaTexto,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF10261C),
                            ),
                          ),
                        ),
                        if (especie.favorita)
                          const Icon(
                            Icons.favorite,
                            size: 14,
                            color: Colors.red,
                          ),
                      ],
                    ),
                    const SizedBox(height: 1),
                    Text(
                      especie.detalle,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12 * escalaTexto,
                        height: 1.1,
                        color: Color(0xFF49584F),
                      ),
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
