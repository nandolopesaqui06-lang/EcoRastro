import '../libros/data/especies_data.dart';
import '../libros/models/especie.dart';

class ResultadoClasificacion {
  final Especie especie;
  final double confianza; // entre 0 y 1
  final bool simulada;

  const ResultadoClasificacion(
    this.especie,
    this.confianza, {
    this.simulada = false,
  });
}

class ClasificadorEspecies {
  Future<ResultadoClasificacion> clasificar(String rutaFoto) async {
    // TODO: reemplazar por el modelo TFLite real
    await Future.delayed(const Duration(milliseconds: 800));
    final colibri = kEspecies.firstWhere((item) => item.nombre == 'Colibrí');
    return ResultadoClasificacion(colibri, 0.88, simulada: true);
  }
}
