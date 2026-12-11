import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../models/especie.dart';

class TarjetaEspecie extends StatelessWidget {
  const TarjetaEspecie({
    required this.especie,
    required this.onTap,
    required this.escalaTexto,
    super.key,
  });

  final Especie especie;
  final VoidCallback onTap;
  final double escalaTexto;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        decoration: BoxDecoration(
          color: colorScheme.surfaceContainerLow,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: colorScheme.outlineVariant),
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              flex: 3,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Color(especie.color),
                      Color(especie.color).withValues(alpha: 0.72),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Stack(
                  children: [
                    Center(
                      child: Icon(
                        especie.descubierta
                            ? _iconoCategoria(especie.categoria)
                            : Icons.lock_outline_rounded,
                        size: 58 * escalaTexto,
                        color: Colors.white.withValues(alpha: 0.92),
                      ),
                    ),
                    Positioned(
                      top: 10,
                      left: 10,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 9,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.22),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          especie.descubierta ? 'Registrada' : 'Por descubrir',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 10 * escalaTexto,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              flex: 2,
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
                            style: textTheme.titleSmall?.copyWith(
                              fontSize: 15 * escalaTexto,
                              fontWeight: FontWeight.w700,
                              color: colorScheme.onSurface,
                            ),
                          ),
                        ),
                        if (especie.favorita)
                          Icon(
                            Icons.favorite,
                            size: 14,
                            color: colorScheme.primary,
                          ),
                      ],
                    ),
                    const SizedBox(height: 1),
                    Text(
                      especie.detalle,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.bodySmall?.copyWith(
                        fontSize: 12 * escalaTexto,
                        height: 1.1,
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    ).animate().fadeIn(
          duration: 450.ms,
          curve: Curves.easeOutCubic,
        ).slideY(
          begin: 0.08,
          end: 0,
          duration: 450.ms,
          curve: Curves.easeOutCubic,
        );
  }
}

IconData _iconoCategoria(String categoria) => switch (categoria) {
  'Aves' => Icons.flutter_dash_rounded,
  'Mamíferos' => Icons.pets_rounded,
  'Anfibios' => Icons.water_drop_rounded,
  'Flora' => Icons.eco_rounded,
  _ => Icons.eco_rounded,
};
