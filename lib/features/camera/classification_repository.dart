import 'classifier.dart';

abstract interface class ClassificationRepository {
  Future<ResultadoClasificacion> classify(String rutaFoto);
}

class ClassifierClassificationRepository implements ClassificationRepository {
  const ClassifierClassificationRepository();

  @override
  Future<ResultadoClasificacion> classify(String rutaFoto) {
    return ClasificadorEspecies().clasificar(rutaFoto);
  }
}
