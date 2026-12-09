import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

Marker crearMarcadorMapa({
  required LatLng punto,
  required String titulo,
  required String subtitulo,
  required Color color,
}) => Marker(
      point: punto,
      width: 190,
      height: 76,
      alignment: Alignment.topCenter,
      child: Tooltip(
        message: '$titulo\n$subtitulo',
        child: Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.location_on, color: color, size: 40),
            Flexible(
              child: Card(
                margin: const EdgeInsets.only(top: 2),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(titulo, style: const TextStyle(fontWeight: FontWeight.bold)),
                      Text(subtitulo, maxLines: 2, overflow: TextOverflow.ellipsis),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
