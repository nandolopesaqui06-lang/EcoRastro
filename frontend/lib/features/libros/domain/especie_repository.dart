import '../models/especie.dart';

/// Contrato del catálogo. La pantalla no depende de CSV, API ni base de datos.
abstract interface class EspecieRepository {
  Future<List<Especie>> obtenerTodas();
}
