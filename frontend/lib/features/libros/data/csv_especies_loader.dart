import 'dart:convert';

import 'package:flutter/services.dart';

import '../models/especie.dart';

Future<List<Especie>> cargarEspeciesDesdeCsv() async {
  final csv = await rootBundle.loadString('data/dataset_flora_fauna.csv');
  final lineas = const LineSplitter().convert(csv);
  if (lineas.length < 2) return const [];

  final cabeceras = _splitCsvLine(lineas.first);
  final idx = <String, int>{
    for (var i = 0; i < cabeceras.length; i++) cabeceras[i].trim(): i,
  };
  String valor(List<String> campos, String nombre) {
    final posicion = idx[nombre];
    return posicion != null && posicion < campos.length
        ? campos[posicion].trim()
        : '';
  }

  final colores = <String, int>{
    'Ave': 0xFF6EC1E4,
    'Mamífero': 0xFF8D6E63,
    'Anfibio': 0xFF4CAF50,
    'Reptil': 0xFF8D6E63,
    'Flora': 0xFFA7D96B,
  };
  final especies = <Especie>[];

  for (final linea in lineas.skip(1)) {
    final campos = _splitCsvLine(linea);
    final grupo = valor(campos, 'Grupo');
    if (grupo.isEmpty) continue;
    final esFlora = grupo == 'Flora' || grupo == 'Planta' || grupo == 'Hongos';
    final descripcion = valor(campos, 'Descripción');
    final detalleUso = valor(campos, 'Detalle de uso');
    final nombre = valor(campos, 'Nombre común').isNotEmpty
        ? valor(campos, 'Nombre común')
        : valor(campos, 'Nombre común (del género)');
    final usos = <String>[
      if (valor(campos, 'Comestible').toLowerCase() == 'sí') 'Comestible',
      if (valor(campos, 'Medicinal').toLowerCase() == 'sí') 'Medicinal',
      if (valor(campos, 'Venenosa').toLowerCase() == 'sí') 'Venenosa',
    ];

    especies.add(Especie(
      nombre: nombre.isEmpty ? 'Sin nombre' : nombre,
      categoria: grupo,
      detalle: detalleUso.isEmpty ? descripcion : '$descripcion · $detalleUso',
      color: colores[grupo] ?? 0xFF2F7D57,
      descubierta: true,
      nombreCientifico: valor(campos, 'Nombre científico'),
      familia: valor(campos, 'Familia'),
      orden: valor(campos, 'Orden'),
      descripcion: descripcion,
      estadoConservacion: valor(campos, 'Estado de conservación (documento)'),
      frecuencia: valor(campos, 'Frecuencia (documento)'),
      dondeAparece: valor(campos, 'Dónde aparece'),
      esFlora: esFlora,
      comestible: esFlora ? valor(campos, 'Comestible') : '',
      medicinal: esFlora ? valor(campos, 'Medicinal') : '',
      venenosa: esFlora ? valor(campos, 'Venenosa') : '',
      tipoFlora: usos.join('|'),
      dieta: esFlora ? '' : _detectarDieta(descripcion),
    ));
  }
  return especies;
}

String _detectarDieta(String descripcion) {
  final texto = descripcion.toLowerCase();
  if (texto.contains('carnívor')) return 'Carnívoro';
  if (texto.contains('herbívor')) return 'Herbívoro';
  if (texto.contains('omnívor')) return 'Omnívoro';
  return '';
}

List<String> _splitCsvLine(String line) {
  final result = <String>[];
  final buffer = StringBuffer();
  var entreComillas = false;
  for (var i = 0; i < line.length; i++) {
    final char = line[i];
    if (char == '"') {
      if (entreComillas && i + 1 < line.length && line[i + 1] == '"') {
        buffer.write('"');
        i++;
      } else {
        entreComillas = !entreComillas;
      }
    } else if (char == ',' && !entreComillas) {
      result.add(buffer.toString());
      buffer.clear();
    } else {
      buffer.write(char);
    }
  }
  result.add(buffer.toString());
  return result;
}
