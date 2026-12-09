import 'package:flutter/material.dart';

import '../../core/responsive_text.dart';
import '../../widgets/boton_favorito.dart';
import '../../widgets/resumen_favorito.dart';
import 'models/especie.dart';

class SpeciesDetailScreen extends StatefulWidget {
  const SpeciesDetailScreen({super.key, required this.especie});

  final Especie especie;

  @override
  State<SpeciesDetailScreen> createState() => _SpeciesDetailScreenState();
}

class _SpeciesDetailScreenState extends State<SpeciesDetailScreen> {
  late bool _favorita;

  @override
  void initState() {
    super.initState();
    _favorita = widget.especie.favorita;
  }

  void _volverConCambios() =>
      Navigator.of(context).pop(widget.especie.copyWith(favorita: _favorita));

  @override
  Widget build(BuildContext context) {
    final especie = widget.especie;
    final ancho = MediaQuery.sizeOf(context).width;
    final escalaTexto = (ancho / 390).clamp(0.9, 1.15);
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          especie.nombre,
          style: TextStyle(fontSize: responsiveFontSize(context, 20)),
        ),
        actions: [
          BotonFavorito(
            esFavorita: _favorita,
            onChanged: (valor) => setState(() => _favorita = valor),
          ),
        ],
      ),
      body: ListView(
        padding: EdgeInsets.all((ancho * 0.05).clamp(16.0, 28.0)),
        children: [
          Container(
            height: (ancho * 0.62).clamp(190.0, 360.0),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(especie.color),
                  Color(especie.color).withValues(alpha: 0.72),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    _iconoCategoria(especie.categoria),
                    color: Colors.white,
                    size: 76 * escalaTexto,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    especie.descubierta ? 'Especie registrada' : 'Por descubrir',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16 * escalaTexto,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          Align(
            alignment: Alignment.centerLeft,
            child: Chip(
              avatar: Icon(_iconoCategoria(especie.categoria), size: 17),
              label: Text(especie.categoria),
              visualDensity: VisualDensity.compact,
              side: BorderSide.none,
              backgroundColor: colors.primaryContainer,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            especie.nombre,
            style: Theme.of(context).textTheme.headlineMedium
                ?.copyWith(fontSize: responsiveFontSize(context, 28)),
          ),
          const SizedBox(height: 4),
          Text(
            especie.nombreCientifico,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontStyle: FontStyle.italic,
              color: colors.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 18),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Ficha de identificación',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w800,
                          )),
                  const SizedBox(height: 14),
                  _DatoFicha(etiqueta: 'Nombre común', valor: especie.nombre),
                  _DatoFicha(
                      etiqueta: 'Nombre científico', valor: especie.nombreCientifico),
                  _DatoFicha(etiqueta: 'Familia', valor: especie.familia),
                  _DatoFicha(etiqueta: 'Orden', valor: especie.orden),
                  if (especie.estadoConservacion.isNotEmpty)
                    _DatoFicha(etiqueta: 'Conservación', valor: especie.estadoConservacion),
                  if (especie.frecuencia.isNotEmpty)
                    _DatoFicha(etiqueta: 'Frecuencia', valor: especie.frecuencia),
                  if (especie.dondeAparece.isNotEmpty)
                    _DatoFicha(etiqueta: 'Ubicación', valor: especie.dondeAparece),
                  const SizedBox(height: 8),
                  Text(especie.descripcion,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            height: 1.45,
                          )),
                ],
              ),
            ),
          ),
          if (especie.esFlora) ...[
            const SizedBox(height: 14),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Usos y seguridad',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w800,
                            )),
                    const SizedBox(height: 12),
                    _EstadoUso(
                      etiqueta: 'Comestible',
                      valor: especie.comestible,
                      icono: Icons.restaurant_outlined,
                    ),
                    _EstadoUso(
                      etiqueta: 'Medicinal',
                      valor: especie.medicinal,
                      icono: Icons.health_and_safety_outlined,
                    ),
                    _EstadoUso(
                      etiqueta: 'Venenosa / toxicidad',
                      valor: especie.venenosa,
                      icono: Icons.warning_amber_rounded,
                      esRiesgo: true,
                    ),
                    if (especie.tipoFlora.isNotEmpty) ...[
                      const SizedBox(height: 12),
                      _DatoFicha(etiqueta: 'Tipo / Uso', valor: especie.tipoFlora),
                    ],
                    const SizedBox(height: 8),
                    Text(
                      'Información educativa. No uses una identificación automática para consumir o preparar plantas.',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                    ),
                  ],
                ),
              ),
            ),
          ] else ...[
            if (especie.dieta.isNotEmpty ||
                especie.estadoConservacion.isNotEmpty ||
                especie.frecuencia.isNotEmpty ||
                especie.dondeAparece.isNotEmpty) ...[
              const SizedBox(height: 14),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Información adicional',
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w800,
                              )),
                      const SizedBox(height: 12),
                      if (especie.dieta.isNotEmpty)
                        _DatoFicha(etiqueta: 'Dieta', valor: especie.dieta),
                      if (especie.estadoConservacion.isNotEmpty)
                        _DatoFicha(etiqueta: 'Conservación', valor: especie.estadoConservacion),
                      if (especie.frecuencia.isNotEmpty)
                        _DatoFicha(etiqueta: 'Frecuencia', valor: especie.frecuencia),
                      if (especie.dondeAparece.isNotEmpty)
                        _DatoFicha(etiqueta: 'Ubicación', valor: especie.dondeAparece),
                    ],
                  ),
                ),
              ),
            ],
          ],
          const SizedBox(height: 20),
          ResumenFavorito(esFavorita: _favorita),
          const SizedBox(height: 20),
          FilledButton.icon(
            onPressed: _volverConCambios,
            icon: const Icon(Icons.check_rounded),
            label: const Text('Guardar y volver al libro'),
          ),
        ],
      ),
    );
  }
}

class _DatoFicha extends StatelessWidget {
  const _DatoFicha({required this.etiqueta, required this.valor});

  final String etiqueta;
  final String valor;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 9),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 132,
              child: Text(etiqueta,
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      )),
            ),
            Expanded(
              child: Text(valor,
                  style: const TextStyle(fontWeight: FontWeight.w600)),
            ),
          ],
        ),
      );
}

class _EstadoUso extends StatelessWidget {
  const _EstadoUso({
    required this.etiqueta,
    required this.valor,
    required this.icono,
    this.esRiesgo = false,
  });

  final String etiqueta;
  final String valor;
  final IconData icono;
  final bool esRiesgo;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: esRiesgo ? colors.errorContainer : colors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icono,
                size: 20,
                color: esRiesgo ? colors.onErrorContainer : colors.primary),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(etiqueta,
                      style: const TextStyle(fontWeight: FontWeight.w800)),
                  const SizedBox(height: 2),
                  Text(valor, style: Theme.of(context).textTheme.bodySmall),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

IconData _iconoCategoria(String categoria) => switch (categoria) {
      'Aves' => Icons.flutter_dash_rounded,
      'Mamíferos' => Icons.pets_rounded,
      'Mamífero' => Icons.pets_rounded,
      'Anfibios' => Icons.water_drop_rounded,
      'Anfibio' => Icons.water_drop_rounded,
      'Reptil' => Icons.catching_pokemon_rounded,
      'Planta' => Icons.eco_rounded,
      'Planta vascular' => Icons.eco_rounded,
      'Hongos' => Icons.grass_rounded,
      'Pez' => Icons.sailing_rounded,
      'Insecto' => Icons.bug_report_rounded,
      'Aracnido' => Icons.bug_report_rounded,
      'Molusco' => Icons.scatter_plot_rounded,
      'Flora' => Icons.eco_rounded,
      'Fauna' => Icons.pets_rounded,
      _ => Icons.eco_rounded,
    };