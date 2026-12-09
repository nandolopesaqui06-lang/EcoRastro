import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../core/theme.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  static const _sightings = [
    _Sighting(
      name: 'Colibrí jaspeado',
      category: 'Ave',
      place: 'Sendero Los Romerillos',
      time: 'Hoy, 9:42 a. m.',
      icon: Icons.flutter_dash_rounded,
      position: Offset(.68, .38),
      color: Color(0xFF2F7D57),
    ),
    _Sighting(
      name: 'Tangara montana',
      category: 'Ave',
      place: 'Mirador Cajanuma',
      time: 'Ayer, 4:18 p. m.',
      icon: Icons.flutter_dash_rounded,
      position: Offset(.34, .58),
      color: Color(0xFFD97732),
    ),
    _Sighting(
      name: 'Orquídea silvestre',
      category: 'Flora',
      place: 'Quebrada El Carmen',
      time: '12 jun, 11:06 a. m.',
      icon: Icons.local_florist_rounded,
      position: Offset(.78, .7),
      color: Color(0xFF8B5BB5),
    ),
    _Sighting(
      name: 'Pava barbada',
      category: 'Ave',
      place: 'Bosque nublado',
      time: '10 jun, 7:30 a. m.',
      icon: Icons.flutter_dash_rounded,
      position: Offset(.48, .27),
      color: Color(0xFF3E77A8),
    ),
  ];

  int _selectedIndex = 0;
  String _filter = 'Todos';
  double _zoom = 1;

  List<int> get _visibleIndexes => [
    for (var i = 0; i < _sightings.length; i++)
      if (_filter == 'Todos' ||
          (_filter == 'Aves' && _sightings[i].category == 'Ave') ||
          (_filter == 'Flora' && _sightings[i].category == 'Flora'))
        i,
  ];

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final selected = _sightings[_selectedIndex];

    return ColoredBox(
      color: Theme.of(context).scaffoldBackgroundColor,
      child: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'EXPLORA EL TERRITORIO',
                    style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      color: colors.primary,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 1.3,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Mapa de avistamientos',
                          style: Theme.of(context).textTheme.headlineSmall
                              ?.copyWith(fontWeight: FontWeight.w800),
                        ),
                      ),
                      IconButton.filledTonal(
                        onPressed: () => _showMapInfo(context),
                        tooltip: 'Acerca de este mapa',
                        icon: const Icon(Icons.layers_outlined),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(
                        Icons.location_on_rounded,
                        size: 17,
                        color: colors.primary,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        'Reserva Cajanuma',
                        style: Theme.of(context).textTheme.bodyMedium
                            ?.copyWith(fontWeight: FontWeight.w600),
                      ),
                      const Spacer(),
                      Text(
                        '${_visibleIndexes.length} registros',
                        style: Theme.of(context).textTheme.labelLarge
                            ?.copyWith(color: colors.onSurfaceVariant),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  _buildFilters(colors),
                ],
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(14, 0, 14, 12),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(28),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      const CustomPaint(painter: _TrailMapPainter()),
                      Transform.scale(
                        scale: _zoom,
                        child: LayoutBuilder(
                          builder: (context, constraints) => Stack(
                            children: [
                              const _MapLabel(
                                text: 'BOSQUE NUBLADO',
                                left: .06,
                                top: .16,
                              ),
                              const _MapLabel(
                                text: 'Cajanuma',
                                left: .57,
                                top: .18,
                                prominent: true,
                              ),
                              const _MapLabel(
                                text: 'Quebrada El Carmen',
                                left: .1,
                                top: .76,
                              ),
                              for (final index in _visibleIndexes)
                                _MapMarker(
                                  sighting: _sightings[index],
                                  selected: index == _selectedIndex,
                                  onTap: () =>
                                      setState(() => _selectedIndex = index),
                                  left: _sightings[index].position.dx,
                                  top: _sightings[index].position.dy,
                                ),
                              Positioned(
                                right: 14,
                                top: 14,
                                child: _mapControl(
                                  icon: Icons.my_location_rounded,
                                  tooltip: 'Centrar en Cajanuma',
                                  onPressed: () => setState(() => _zoom = 1),
                                ),
                              ),
                              Positioned(
                                right: 14,
                                top: 66,
                                child: Column(
                                  children: [
                                    _mapControl(
                                      icon: Icons.add_rounded,
                                      tooltip: 'Acercar',
                                      onPressed: () => setState(
                                        () =>
                                            _zoom = math.min(1.35, _zoom + .1),
                                      ),
                                    ),
                                    const SizedBox(height: 6),
                                    _mapControl(
                                      icon: Icons.remove_rounded,
                                      tooltip: 'Alejar',
                                      onPressed: () => setState(
                                        () => _zoom = math.max(.9, _zoom - .1),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Positioned(
                                left: 14,
                                top: 14,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 11,
                                    vertical: 8,
                                  ),
                                  decoration: _mapPillDecoration(context),
                                  child: Row(
                                    children: [
                                      const Icon(
                                        Icons.terrain_rounded,
                                        size: 16,
                                      ),
                                      const SizedBox(width: 6),
                                      Text(
                                        '2.850 m',
                                        style: Theme.of(context)
                                            .textTheme
                                            .labelMedium
                                            ?.copyWith(
                                              fontWeight: FontWeight.w700,
                                            ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              Positioned(
                                left: 14,
                                right: 14,
                                bottom: 14,
                                child: _SightingCard(
                                  sighting: selected,
                                  onNext: _visibleIndexes.length < 2
                                      ? null
                                      : () {
                                          final index = _visibleIndexes.indexOf(
                                            _selectedIndex,
                                          );
                                          setState(
                                            () => _selectedIndex =
                                                _visibleIndexes[(index + 1) %
                                                    _visibleIndexes.length],
                                          );
                                        },
                                  total: _visibleIndexes.length,
                                  current:
                                      _visibleIndexes.indexOf(_selectedIndex) +
                                      1,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Positioned(
                        right: 20,
                        bottom: 158,
                        child: Text(
                          'MAPA ILUSTRATIVO',
                          style: Theme.of(context).textTheme.labelSmall
                              ?.copyWith(
                                color: const Color(0xAA33493D),
                                fontWeight: FontWeight.w800,
                                letterSpacing: 1,
                              ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilters(ColorScheme colors) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for (final filter in const ['Todos', 'Aves', 'Flora']) ...[
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: FilterChip(
                label: Text(filter),
                selected: _filter == filter,
                showCheckmark: false,
                avatar: filter == 'Todos'
                    ? const Icon(Icons.tune_rounded, size: 17)
                    : Icon(
                        filter == 'Aves'
                            ? Icons.flutter_dash_rounded
                            : Icons.local_florist_rounded,
                        size: 17,
                      ),
                onSelected: (_) => setState(() {
                  _filter = filter;
                  if (!_visibleIndexes.contains(_selectedIndex)) {
                    _selectedIndex = _visibleIndexes.first;
                  }
                }),
                backgroundColor: colors.surface,
                selectedColor: colors.primaryContainer,
                labelStyle: TextStyle(
                  color: _filter == filter
                      ? colors.onPrimaryContainer
                      : colors.onSurface,
                  fontWeight: FontWeight.w600,
                ),
                side: BorderSide(
                  color: _filter == filter
                      ? colors.primary.withValues(alpha: .2)
                      : colors.outlineVariant,
                ),
                shape: const StadiumBorder(),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _mapControl({
    required IconData icon,
    required String tooltip,
    required VoidCallback onPressed,
  }) {
    return Material(
      color: Colors.white.withValues(alpha: .94),
      borderRadius: BorderRadius.circular(14),
      child: IconButton(
        onPressed: onPressed,
        tooltip: tooltip,
        icon: Icon(icon, color: AppTheme.bosque),
        visualDensity: VisualDensity.compact,
      ),
    );
  }

  void _showMapInfo(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (context) => Padding(
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Capas del mapa',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            const Text(
              'En este prototipo ves senderos, quebradas y registros de '
              'biodiversidad de la Reserva Cajanuma. Los puntos son datos '
              'de muestra; el mapa no usa GPS ni cartografía en vivo.',
            ),
          ],
        ),
      ),
    );
  }
}

class _MapMarker extends StatelessWidget {
  const _MapMarker({
    required this.sighting,
    required this.selected,
    required this.onTap,
    required this.left,
    required this.top,
  });

  final _Sighting sighting;
  final bool selected;
  final VoidCallback onTap;
  final double left;
  final double top;

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: LayoutBuilder(
        builder: (context, constraints) => Align(
          alignment: Alignment(left * 2 - 1, top * 2 - 1),
          child: Transform.translate(
            offset: const Offset(-20, -20),
            child: GestureDetector(
              onTap: onTap,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                width: selected ? 48 : 40,
                height: selected ? 48 : 40,
                decoration: BoxDecoration(
                  color: sighting.color,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 3),
                  boxShadow: [
                    BoxShadow(
                      color: sighting.color.withValues(alpha: .3),
                      blurRadius: selected ? 16 : 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Icon(sighting.icon, color: Colors.white, size: 21),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SightingCard extends StatelessWidget {
  const _SightingCard({
    required this.sighting,
    required this.onNext,
    required this.current,
    required this.total,
  });

  final _Sighting sighting;
  final VoidCallback? onNext;
  final int current;
  final int total;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 14, 10, 14),
      decoration: BoxDecoration(
        color: colors.surface.withValues(alpha: .97),
        borderRadius: BorderRadius.circular(22),
        boxShadow: const [
          BoxShadow(
            color: Color(0x220D261A),
            blurRadius: 24,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: sighting.color.withValues(alpha: .13),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(sighting.icon, color: sighting.color),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  sighting.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.titleSmall
                      ?.copyWith(fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 3),
                Text(
                  sighting.place,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodySmall
                      ?.copyWith(color: colors.onSurfaceVariant),
                ),
                const SizedBox(height: 3),
                Text(
                  sighting.time,
                  style: Theme.of(context).textTheme.labelSmall
                      ?.copyWith(color: colors.onSurfaceVariant),
                ),
              ],
            ),
          ),
          const SizedBox(width: 6),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton.filledTonal(
                onPressed: onNext,
                tooltip: 'Siguiente avistamiento',
                icon: const Icon(Icons.arrow_forward_rounded, size: 19),
                visualDensity: VisualDensity.compact,
              ),
              Text(
                '$current / $total',
                style: Theme.of(context).textTheme.labelSmall
                    ?.copyWith(color: colors.onSurfaceVariant),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MapLabel extends StatelessWidget {
  const _MapLabel({
    required this.text,
    required this.left,
    required this.top,
    this.prominent = false,
  });

  final String text;
  final double left;
  final double top;
  final bool prominent;

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: Align(
        alignment: Alignment(left * 2 - 1, top * 2 - 1),
        child: Container(
          margin: const EdgeInsets.all(8),
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: prominent ? .82 : .6),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            text,
            style: TextStyle(
              color: const Color(0xFF345346),
              fontSize: prominent ? 12 : 9,
              fontWeight: FontWeight.w800,
              letterSpacing: prominent ? .2 : 1,
            ),
          ),
        ),
      ),
    );
  }
}

class _TrailMapPainter extends CustomPainter {
  const _TrailMapPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    canvas.drawRect(rect, Paint()..color = const Color(0xFFDDE9D6));

    final gridPaint = Paint()
      ..color = const Color(0x1F52745E)
      ..strokeWidth = 1;
    for (var x = 0.08; x < 1; x += .12) {
      canvas.drawLine(
        Offset(size.width * x, 0),
        Offset(size.width * x, size.height),
        gridPaint,
      );
    }
    for (var y = 0.06; y < 1; y += .1) {
      canvas.drawLine(
        Offset(0, size.height * y),
        Offset(size.width, size.height * y),
        gridPaint,
      );
    }

    _drawContour(canvas, size, .17, .04, .35, const Color(0x326A8C70));
    _drawContour(canvas, size, .83, .2, .28, const Color(0x326A8C70));
    _drawContour(canvas, size, .08, .69, .24, const Color(0x326A8C70));

    final forestPaint = Paint()..color = const Color(0x222C6846);
    final forestPatches = [
      Rect.fromLTWH(
        size.width * .02,
        size.height * .27,
        size.width * .25,
        size.height * .22,
      ),
      Rect.fromLTWH(
        size.width * .72,
        size.height * .28,
        size.width * .25,
        size.height * .16,
      ),
      Rect.fromLTWH(
        size.width * .2,
        size.height * .67,
        size.width * .28,
        size.height * .2,
      ),
      Rect.fromLTWH(
        size.width * .69,
        size.height * .73,
        size.width * .3,
        size.height * .16,
      ),
    ];
    for (final patch in forestPatches) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(patch, const Radius.circular(36)),
        forestPaint,
      );
    }

    final river = Path()
      ..moveTo(size.width * .93, size.height * .02)
      ..cubicTo(
        size.width * .72,
        size.height * .2,
        size.width * .98,
        size.height * .39,
        size.width * .65,
        size.height * .54,
      )
      ..cubicTo(
        size.width * .4,
        size.height * .66,
        size.width * .56,
        size.height * .82,
        size.width * .08,
        size.height * 1.02,
      );
    canvas.drawPath(
      river,
      Paint()
        ..color = const Color(0xFF9ECED0)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 14
        ..strokeCap = StrokeCap.round,
    );
    canvas.drawPath(
      river,
      Paint()
        ..color = const Color(0xFF76B7C0)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3
        ..strokeCap = StrokeCap.round,
    );

    final trail = Path()
      ..moveTo(size.width * .08, size.height * .49)
      ..cubicTo(
        size.width * .28,
        size.height * .44,
        size.width * .25,
        size.height * .33,
        size.width * .43,
        size.height * .34,
      )
      ..cubicTo(
        size.width * .63,
        size.height * .35,
        size.width * .54,
        size.height * .53,
        size.width * .76,
        size.height * .54,
      )
      ..cubicTo(
        size.width * .9,
        size.height * .56,
        size.width * .87,
        size.height * .71,
        size.width * .97,
        size.height * .75,
      );
    canvas.drawPath(
      trail,
      Paint()
        ..color = const Color(0xAAFFFFFF)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 8
        ..strokeCap = StrokeCap.round,
    );
    canvas.drawPath(
      trail,
      Paint()
        ..color = const Color(0xFF9C865F)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.2
        ..strokeCap = StrokeCap.round,
    );

    final clearing = Paint()..color = const Color(0x337E9E63);
    canvas.drawCircle(
      Offset(size.width * .56, size.height * .2),
      size.width * .12,
      clearing,
    );
    canvas.drawCircle(
      Offset(size.width * .2, size.height * .84),
      size.width * .15,
      clearing,
    );
  }

  void _drawContour(
    Canvas canvas,
    Size size,
    double x,
    double y,
    double radius,
    Color color,
  ) {
    for (var i = 0; i < 5; i++) {
      canvas.drawOval(
        Rect.fromCenter(
          center: Offset(size.width * x, size.height * y),
          width: size.width * radius * (1 + i * .3),
          height: size.height * radius * (1 + i * .25),
        ),
        Paint()
          ..color = color
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.1,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

BoxDecoration _mapPillDecoration(BuildContext context) => BoxDecoration(
  color: Colors.white.withValues(alpha: .94),
  borderRadius: BorderRadius.circular(14),
  boxShadow: const [
    BoxShadow(color: Color(0x140D261A), blurRadius: 12, offset: Offset(0, 3)),
  ],
);

class _Sighting {
  const _Sighting({
    required this.name,
    required this.category,
    required this.place,
    required this.time,
    required this.icon,
    required this.position,
    required this.color,
  });

  final String name;
  final String category;
  final String place;
  final String time;
  final IconData icon;
  final Offset position;
  final Color color;
}
