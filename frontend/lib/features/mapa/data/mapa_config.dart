import 'package:latlong2/latlong.dart';

/// Coordenadas por defecto del monitoreo en el sector Loja.
abstract final class MapaConfig {
  static const parqueNacionalPodocarpus = LatLng(-4.1130, -79.1780);
  static const puntoMonitoreo = LatLng(-4.1030, -79.1600);
  static const zoomInicial = 12.5;
  static const zoomDetalle = 15.0;
}
