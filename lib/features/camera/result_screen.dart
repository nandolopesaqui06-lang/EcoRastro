import 'dart:io';

import 'package:flutter/material.dart';

import 'classifier.dart';

class ResultScreen extends StatelessWidget {
  final String rutaFoto;
  const ResultScreen({super.key, required this.rutaFoto});

  static const umbralConfianza = 0.70;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Resultado')),
      body: SafeArea(
        child: FutureBuilder<ResultadoClasificacion>(
          future: ClasificadorEspecies().clasificar(rutaFoto),
          builder: (context, snap) {
            return ListView(
              padding: const EdgeInsets.all(20),
              children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.file(
                  File(rutaFoto),
                  height: 300,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 20),
              if (snap.connectionState != ConnectionState.done)
                const Center(child: CircularProgressIndicator())
              else if (snap.hasError)
                const Text('No se pudo analizar la imagen.')
              else
                ..._resultado(context, snap.data!),
              ],
            );
          },
        ),
      ),
    );
  }

  List<Widget> _resultado(BuildContext context, ResultadoClasificacion r) {
    final segura = r.confianza >= umbralConfianza;
    return [
      Text('Especie propuesta', style: Theme.of(context).textTheme.bodySmall),
      Text(r.especie, style: Theme.of(context).textTheme.headlineMedium),
      const SizedBox(height: 12),
      Text('Confianza: ${(r.confianza * 100).round()}%'),
      const SizedBox(height: 6),
      LinearProgressIndicator(value: r.confianza, minHeight: 10),
      const SizedBox(height: 24),
      if (segura)
        FilledButton(
          onPressed: () {
            /* TODO: guardar en SQLite */
          },
          style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(52)),
          child: const Text('Guardar avistamiento'),
        )
      else
        const Text('No estoy seguro. Puedes enviarlo a verificación.'),
      const SizedBox(height: 12),
      OutlinedButton(
        onPressed: () {
          /* TODO: enviar a verificación */
        },
        style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(52)),
        child: const Text('Enviar a verificación'),
      ),
    ];
  }
}
