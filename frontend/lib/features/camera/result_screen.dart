import 'dart:io';

import 'package:flutter/material.dart';

import '../libros/models/especie.dart';
import 'classifier.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key, required this.rutaFoto});

  final String rutaFoto;
  static const umbralConfianza = 0.70;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Resultado de identificación')),
      body: FutureBuilder<ResultadoClasificacion>(
        future: ClasificadorEspecies().clasificar(rutaFoto),
        builder: (context, snap) {
          return ListView(
            padding: const EdgeInsets.all(20),
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.file(
                  File(rutaFoto),
                  height: 280,
                  fit: BoxFit.cover,
                  errorBuilder: (_, _, _) => Container(
                    height: 180,
                    alignment: Alignment.center,
                    color: Theme.of(context).colorScheme.surfaceContainerHigh,
                    child: const Icon(
                      Icons.image_not_supported_outlined,
                      size: 48,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 18),
              if (snap.connectionState != ConnectionState.done)
                const Padding(
                  padding: EdgeInsets.all(32),
                  child: Center(child: CircularProgressIndicator()),
                )
              else if (snap.hasError || snap.data == null)
                const _ErrorResultado()
              else
                ..._resultado(context, snap.data!),
            ],
          );
        },
      ),
    );
  }

  List<Widget> _resultado(BuildContext context, ResultadoClasificacion r) {
    final especie = r.especie;
    final segura = r.confianza >= umbralConfianza;
    final colors = Theme.of(context).colorScheme;
    return [
      Row(
        children: [
          Expanded(
            child: Text(
              'Identificación propuesta',
              style: Theme.of(context).textTheme.titleLarge
                  ?.copyWith(fontWeight: FontWeight.w800),
            ),
          ),
          if (r.simulada)
            const Chip(
              avatar: Icon(Icons.science_outlined, size: 16),
              label: Text('Demo IA'),
              visualDensity: VisualDensity.compact,
            ),
        ],
      ),
      const SizedBox(height: 4),
      Text(especie.nombre, style: Theme.of(context).textTheme.headlineMedium),
      Text(
        especie.nombreCientifico,
        style: Theme.of(context).textTheme.titleMedium?.copyWith(
          fontStyle: FontStyle.italic,
          color: colors.onSurfaceVariant,
        ),
      ),
      const SizedBox(height: 12),
      Text('Confianza: ${(r.confianza * 100).round()}%'),
      const SizedBox(height: 6),
      LinearProgressIndicator(value: r.confianza, minHeight: 10),
      const SizedBox(height: 18),
      Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Información de la especie',
                style: Theme.of(context).textTheme.titleMedium
                    ?.copyWith(fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 12),
              _DatoResultado(etiqueta: 'Nombre común', valor: especie.nombre),
              _DatoResultado(
                etiqueta: 'Nombre científico',
                valor: especie.nombreCientifico,
              ),
              _DatoResultado(etiqueta: 'Familia', valor: especie.familia),
              _DatoResultado(etiqueta: 'Orden', valor: especie.orden),
              const SizedBox(height: 6),
              Text(
                especie.descripcion,
                style: Theme.of(context).textTheme.bodyMedium
                    ?.copyWith(height: 1.4),
              ),
            ],
          ),
        ),
      ),
      if (especie.categoria == 'Flora') ...[
        const SizedBox(height: 12),
        _TarjetaSeguridadFlora(especie: especie),
      ],
      const SizedBox(height: 18),
      if (r.simulada)
        Padding(
          padding: const EdgeInsets.only(bottom: 14),
          child: Text(
            'Resultado de demostración. El modelo de identificación real todavía no está conectado.',
            style: Theme.of(context).textTheme.bodySmall
                ?.copyWith(color: colors.onSurfaceVariant),
          ),
        ),
      if (segura)
        FilledButton.icon(
          onPressed:
              () {}, // TODO: guardar avistamiento cuando exista persistencia.
          icon: const Icon(Icons.bookmark_add_outlined),
          label: const Text('Guardar avistamiento'),
        )
      else
        const Text(
          'No hay suficiente confianza. Puedes enviarlo a verificación.',
        ),
      const SizedBox(height: 12),
      OutlinedButton.icon(
        onPressed: () {}, // TODO: enviar a revisión cuando exista backend.
        icon: const Icon(Icons.rate_review_outlined),
        label: const Text('Enviar a verificación'),
      ),
    ];
  }
}

class _DatoResultado extends StatelessWidget {
  const _DatoResultado({required this.etiqueta, required this.valor});
  final String etiqueta;
  final String valor;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 132,
          child: Text(
            etiqueta,
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
        ),
        Expanded(child: Text(valor)),
      ],
    ),
  );
}

class _TarjetaSeguridadFlora extends StatelessWidget {
  const _TarjetaSeguridadFlora({required this.especie});
  final Especie especie;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Card(
      color: colors.errorContainer,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Usos y seguridad',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: colors.onErrorContainer,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 10),
            _DatoResultado(etiqueta: 'Comestible', valor: especie.comestible),
            _DatoResultado(etiqueta: 'Medicinal', valor: especie.medicinal),
            _DatoResultado(
              etiqueta: 'Venenosa / toxicidad',
              valor: especie.venenosa,
            ),
            Text(
              'No consumas plantas con base únicamente en una identificación automática.',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: colors.onErrorContainer,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ErrorResultado extends StatelessWidget {
  const _ErrorResultado();

  @override
  Widget build(BuildContext context) => const Padding(
    padding: EdgeInsets.all(24),
    child: Text('No se pudo analizar la imagen.'),
  );
}
