import '../domain/especie_repository.dart';
import '../models/especie.dart';
import 'csv_especies_loader.dart';

/// Implementación actual basada en assets. Puede sustituirse por una API o BD.
class AssetEspecieRepository implements EspecieRepository {
  const AssetEspecieRepository();

  @override
  Future<List<Especie>> obtenerTodas() => cargarEspeciesDesdeCsv();
}
