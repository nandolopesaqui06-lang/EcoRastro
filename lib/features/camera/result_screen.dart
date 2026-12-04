import 'dart:io';

import 'package:flutter/material.dart';

import 'classification_repository.dart';
import 'classification_view_model.dart';
import 'classifier.dart';

class ResultScreen extends StatefulWidget {
  final String rutaFoto;
  final ClassificationRepository repository;

  const ResultScreen({
    super.key,
    required this.rutaFoto,
    this.repository = const ClassifierClassificationRepository(),
  });

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen> {
  late final ClassificationViewModel _viewModel;
  late final Future<ResultadoClasificacion> _resultado;

  static const umbralConfianza = 0.70;

  @override
  void initState() {
    super.initState();
    _viewModel = ClassificationViewModel(widget.repository);
    _resultado = _viewModel.classify(widget.rutaFoto);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Resultado')),
      body: FutureBuilder<ResultadoClasificacion>(
        future: _resultado,
        builder: (context, snap) {
          return ListView(
            padding: const EdgeInsets.all(20),
            children: [
              AspectRatio(
                aspectRatio: 4 / 3,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.file(File(widget.rutaFoto), fit: BoxFit.cover),
                ),
              ),
              const SizedBox(height: 20),
              if (snap.connectionState != ConnectionState.done)
                const Center(child: CircularProgressIndicator())
              else if (snap.hasError)
                const Text('No se pudo analizar la imagen.')
              else
                ..._resultadoWidgets(context, snap.data!),
            ],
          );
        },
      ),
    );
  }

  List<Widget> _resultadoWidgets(BuildContext context, ResultadoClasificacion r) {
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
