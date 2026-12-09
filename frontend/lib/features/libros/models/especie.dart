class Especie {
  const Especie({
    required this.nombre,
    required this.categoria,
    required this.detalle,
    required this.color,
    required this.descubierta,
    this.favorita = false,
    this.nombreCientifico = 'Pendiente de confirmar',
    this.familia = 'Pendiente de confirmar',
    this.orden = 'Pendiente de confirmar',
    this.descripcion = 'Información de la especie pendiente de validar.',
    this.comestible = 'Sin dato verificado',
    this.medicinal = 'Sin dato verificado',
    this.venenosa = 'Sin dato verificado',
  });

  final String nombre;
  final String categoria;
  final String detalle;
  final int color;
  final bool descubierta;
  final bool favorita;
  final String nombreCientifico;
  final String familia;
  final String orden;
  final String descripcion;
  final String comestible;
  final String medicinal;
  final String venenosa;

  Especie copyWith({bool? favorita}) => Especie(
    nombre: nombre,
    categoria: categoria,
    detalle: detalle,
    color: color,
    descubierta: descubierta,
    favorita: favorita ?? this.favorita,
    nombreCientifico: nombreCientifico,
    familia: familia,
    orden: orden,
    descripcion: descripcion,
    comestible: comestible,
    medicinal: medicinal,
    venenosa: venenosa,
  );
}
