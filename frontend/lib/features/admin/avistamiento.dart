class Avistamiento {
  const Avistamiento({
    required this.fecha,
    required this.usuario,
    required this.especie,
    this.categoria = 'Fauna',
    required this.lugar,
    required this.latitud,
    required this.longitud,
    required this.confianza,
    this.estado = EstadoAvistamiento.pendiente,
  });

  final DateTime fecha;
  final String usuario;
  final String especie;
  final String categoria;
  final String lugar;
  final double latitud;
  final double longitud;
  final double confianza;
  final EstadoAvistamiento estado;

  Avistamiento copyWith({EstadoAvistamiento? estado}) => Avistamiento(
    fecha: fecha,
    usuario: usuario,
    especie: especie,
    categoria: categoria,
    lugar: lugar,
    latitud: latitud,
    longitud: longitud,
    confianza: confianza,
    estado: estado ?? this.estado,
  );
}

enum EstadoAvistamiento { pendiente, validado, requiereRevision }

List<Avistamiento> crearAvistamientosDemo() {
  final ahora = DateTime.now();
  final diasAtras = [
    0, 0, 1, 2, 3, 5, 7, 9, 12, 16, 21, 27, 34, 42, 55, 68, 75, 90,
  ];
  final muestras = <(String, String, String, String, double, double, double)>[
    ('Ana Torres', 'Colibrí', 'Sendero Cajanuma', 'Fauna', .94, -4.1167, -79.1742),
    ('Luis Paredes', 'Rana de cristal', 'Quebrada El Carmen', 'Fauna', .63, -4.1181, -79.1693),
    ('María Cueva', 'Tángara', 'Mirador del bosque', 'Fauna', .87, -4.1124, -79.1810),
    ('Diego Ruiz', 'Oso de anteojos', 'Bosque nublado', 'Fauna', .72, -4.1212, -79.1775),
    ('Ana Torres', 'Colibrí', 'Sendero Cajanuma', 'Fauna', .91, -4.1148, -79.1724),
    ('Sofía León', 'Rana marsupial', 'Quebrada El Carmen', 'Fauna', .54, -4.1203, -79.1832),
    ('Luis Paredes', 'Tucán andino', 'Estación de control', 'Fauna', .82, -4.1095, -79.1681),
    ('María Cueva', 'Tángara', 'Mirador del bosque', 'Fauna', .89, -4.1157, -79.1799),
    ('Diego Ruiz', 'Ardilla', 'Sendero El Bosque', 'Fauna', .76, -4.1231, -79.1716),
    ('Ana Torres', 'Colibrí', 'Sendero Cajanuma', 'Fauna', .96, -4.1172, -79.1754),
    ('Sofía León', 'Rana de cristal', 'Quebrada El Carmen', 'Fauna', .48, -4.1194, -79.1851),
    ('Luis Paredes', 'Carpintero', 'Estación de control', 'Fauna', .84, -4.1118, -79.1738),
    ('Diego Ruiz', 'Oso de anteojos', 'Bosque nublado', 'Fauna', .77, -4.1261, -79.1804),
    ('María Cueva', 'Tucán andino', 'Mirador del bosque', 'Fauna', .92, -4.1087, -79.1761),
    ('Sofía León', 'Rana marsupial', 'Quebrada El Carmen', 'Fauna', .59, -4.1226, -79.1672),
    ('Ana Torres', 'Tángara', 'Sendero El Bosque', 'Fauna', .88, -4.1140, -79.1841),
    ('Ana Torres', 'Romerillo blanco', 'Sendero Cajanuma', 'Flora', .66, -4.1152, -79.1732),
    ('Luis Paredes', 'Cascarilla roja', 'Bosque nublado', 'Flora', .81, -4.1217, -79.1786),
  ];

  return [
    for (var i = 0; i < muestras.length; i++)
      Avistamiento(
        fecha: DateTime(ahora.year, ahora.month, ahora.day)
            .subtract(Duration(days: diasAtras[i]))
            .add(Duration(hours: 7 + (i * 2) % 12, minutes: (i * 13) % 60)),
        usuario: muestras[i].$1,
        especie: muestras[i].$2,
        lugar: muestras[i].$3,
        categoria: muestras[i].$4,
        confianza: muestras[i].$5,
        latitud: muestras[i].$6,
        longitud: muestras[i].$7,
        estado: muestras[i].$5 < .70
            ? EstadoAvistamiento.requiereRevision
            : EstadoAvistamiento.validado,
      ),
  ];
}
