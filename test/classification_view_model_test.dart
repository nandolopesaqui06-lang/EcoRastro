import 'package:flutter_test/flutter_test.dart';
import 'package:ecorastro/features/camera/classification_repository.dart';
import 'package:ecorastro/features/camera/classification_view_model.dart';
import 'package:ecorastro/features/camera/classifier.dart';

class FakeClassificationRepository implements ClassificationRepository {
  FakeClassificationRepository(this.result);

  final ResultadoClasificacion result;
  String? requestedPath;

  @override
  Future<ResultadoClasificacion> classify(String rutaFoto) async {
    requestedPath = rutaFoto;
    return result;
  }
}

void main() {
  test('el view model delega la clasificación al repositorio falso', () async {
    const expected = ResultadoClasificacion('Colibrí', 0.88);
    final repository = FakeClassificationRepository(expected);
    final viewModel = ClassificationViewModel(repository);

    final result = await viewModel.classify('/tmp/foto.jpg');

    expect(result.especie, expected.especie);
    expect(result.confianza, expected.confianza);
    expect(repository.requestedPath, '/tmp/foto.jpg');
  });
}
