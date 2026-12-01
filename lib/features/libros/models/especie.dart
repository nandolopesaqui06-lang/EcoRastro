class Especie {
  const Especie({
    required this.nombre,
    required this.categoria,
    required this.detalle,
    required this.color,
    required this.descubierta,
  });

  final String nombre;
  final String categoria;
  final String detalle;
  final int color;
  final bool descubierta;
}