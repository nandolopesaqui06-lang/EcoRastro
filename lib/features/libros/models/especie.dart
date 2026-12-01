class Especie {
  const Especie({
    required this.nombre,
    required this.categoria,
    required this.detalle,
    required this.color,
    required this.descubierta,
    this.favorita = false,
  });

  final String nombre;
  final String categoria;
  final String detalle;
  final int color;
  final bool descubierta;
  final bool favorita;

  Especie copyWith({bool? favorita}) => Especie(
    nombre: nombre,
    categoria: categoria,
    detalle: detalle,
    color: color,
    descubierta: descubierta,
    favorita: favorita ?? this.favorita,
  );
}
