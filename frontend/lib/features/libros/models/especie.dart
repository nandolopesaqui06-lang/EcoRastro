class Especie {
  const Especie({
    required this.nombre,
    required this.categoria,
    required this.detalle,
    required this.color,
    required this.descubierta,
    this.favorita = false,
    this.nombreCientifico = '',
    this.familia = '',
    this.orden = '',
    this.descripcion = '',
    this.estadoConservacion = '',
    this.frecuencia = '',
    this.dondeAparece = '',
    this.tipoFlora = '',
    this.dieta = '',
    this.esFlora = false,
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
  final String estadoConservacion;
  final String frecuencia;
  final String dondeAparece;
  final String tipoFlora;
  final String dieta;
  final bool esFlora;
  final String comestible;
  final String medicinal;
  final String venenosa;

  Especie copyWith({
    bool? favorita,
  }) => Especie(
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
    estadoConservacion: estadoConservacion,
    frecuencia: frecuencia,
    dondeAparece: dondeAparece,
    tipoFlora: tipoFlora,
    dieta: dieta,
    esFlora: esFlora,
    comestible: comestible,
    medicinal: medicinal,
    venenosa: venenosa,
  );
}