import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

import '../../core/theme.dart';
import 'data/mapa_config.dart';
import 'widgets/marcador_mapa.dart';

class MapaScreen extends StatefulWidget {
  const MapaScreen({super.key});

  @override
  State<MapaScreen> createState() => _MapaScreenState();
}

class _MapaScreenState extends State<MapaScreen> {
  final MapController _controlador = MapController();

  void _centrarEn(LatLng punto, {double zoom = MapaConfig.zoomDetalle}) {
    _controlador.move(punto, zoom);
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return ColoredBox(
      color: colors.surface,
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 18, 18, 12),
              child: Row(
                children: [
                  Icon(Icons.map_rounded, color: colors.primary),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('MAPA DE MONITOREO', style: TextStyle(color: colors.primary, fontWeight: FontWeight.w700)),
                        Text('Parque Nacional Podocarpus', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
                      ],
                    ),
                  ),
                  IconButton(
                    tooltip: 'Centrar en el parque',
                    onPressed: () => _centrarEn(MapaConfig.parqueNacionalPodocarpus),
                    icon: const Icon(Icons.my_location_rounded),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(22),
                  child: Stack(
                    children: [
                      FlutterMap(
                        mapController: _controlador,
                        options: const MapOptions(
                          initialCenter: MapaConfig.parqueNacionalPodocarpus,
                          initialZoom: MapaConfig.zoomInicial,
                          minZoom: 5,
                          maxZoom: 18,
                        ),
                        children: [
                          TileLayer(
                            urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                            userAgentPackageName: 'com.ecorastro.ecorastro',
                          ),
                          MarkerLayer(markers: [
                            crearMarcadorMapa(
                              punto: MapaConfig.parqueNacionalPodocarpus,
                              titulo: 'Podocarpus',
                              subtitulo: '-4.1130, -79.1780',
                              color: AppTheme.verdeBosque,
                            ),
                            crearMarcadorMapa(
                              punto: MapaConfig.puntoMonitoreo,
                              titulo: 'Monitoreo',
                              subtitulo: '-4.1030, -79.1600',
                              color: AppTheme.amarilloSol,
                            ),
                          ]),
                          RichAttributionWidget(attributions: [
                            TextSourceAttribution('OpenStreetMap contributors'),
                          ]),
                        ],
                      ),
                      Positioned(
                        left: 14,
                        right: 14,
                        bottom: 14,
                        child: Card(
                          child: Padding(
                            padding: const EdgeInsets.all(12),
                            child: Row(
                              children: [
                                const Icon(Icons.info_outline),
                                const SizedBox(width: 8),
                                const Expanded(child: Text('Puntos de referencia para registrar futuros avistamientos.')),
                                IconButton(
                                  tooltip: 'Ver punto de monitoreo',
                                  onPressed: () => _centrarEn(MapaConfig.puntoMonitoreo),
                                  icon: const Icon(Icons.pin_drop_outlined),
                                ),
                              ],
                            ),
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
}
