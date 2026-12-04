import 'classification_repository.dart';
import 'classifier.dart';

class ClassificationViewModel {
  ClassificationViewModel(this._repository);

  final ClassificationRepository _repository;

  Future<ResultadoClasificacion> classify(String rutaFoto) {
    return _repository.classify(rutaFoto);
  }
}
