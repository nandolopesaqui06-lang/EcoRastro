class ResultadoClasificacion {
  final String especie;
  final double confianza; // entre 0 y 1
  const ResultadoClasificacion(this.especie, this.confianza);
}

class ClasificadorEspecies {
  Future<ResultadoClasificacion> clasificar(String rutaFoto) async {
    // TODO: reemplazar por el modelo TFLite real
    await Future.delayed(const Duration(milliseconds: 800));
    return const ResultadoClasificacion('Colibrí (simulado)', 0.88);
  }
}
