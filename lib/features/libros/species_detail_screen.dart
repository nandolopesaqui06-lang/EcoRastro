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
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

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
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.all((ancho * 0.05).clamp(16.0, 28.0)),
          children: [
          Container(
            height: (ancho * 0.62).clamp(190.0, 360.0),
            decoration: BoxDecoration(
              color: Color(especie.color),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Center(
              child: Text(
                especie.descubierta ? '[Foto]' : 'Por descubrir',
                style: textTheme.bodyLarge?.copyWith(
                  color: colorScheme.onPrimary,
                  fontSize: 18 * escalaTexto,
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),
          Text(
            especie.categoria,
            style: Theme.of(context).textTheme.labelLarge,
          ),
          const SizedBox(height: 8),
          Text(
            especie.nombre,
            style: Theme.of(context).textTheme.headlineMedium
                ?.copyWith(fontSize: responsiveFontSize(context, 28)),
          ),
          const SizedBox(height: 12),
          Text(especie.detalle, style: Theme.of(context).textTheme.bodyLarge),
          const SizedBox(height: 20),
          ResumenFavorito(esFavorita: _favorita),
          const SizedBox(height: 20),
          FilledButton(
            onPressed: _volverConCambios,
            child: const Text('Guardar y volver al libro'),
          ),
          ],
        ),
      ),
    );
  }
}
