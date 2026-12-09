import '../models/especie.dart';

enum TipoCatalogo { flora, fauna }

class FiltroEspecies {
  const FiltroEspecies({
    this.tipo = TipoCatalogo.fauna,
    this.grupo = 'Todos',
    this.familia = 'Todas',
    this.usoODieta = 'Todos',
    this.busqueda = '',
  });

  final TipoCatalogo tipo;
  final String grupo;
  final String familia;
  final String usoODieta;
  final String busqueda;

  bool coincide(Especie especie) {
    final consulta = busqueda.trim().toLowerCase();
    if (especie.esFlora != (tipo == TipoCatalogo.flora)) return false;
    if (grupo != 'Todos' && especie.categoria != grupo) return false;
    if (familia != 'Todas' && especie.familia != familia) return false;
    if (usoODieta != 'Todos') {
      if (tipo == TipoCatalogo.flora) {
        if (!especie.tipoFlora.split('|').contains(usoODieta)) return false;
      } else if (especie.dieta != usoODieta) {
        return false;
      }
    }
    if (consulta.isEmpty) return true;
    return [
      especie.nombre,
      especie.detalle,
      especie.nombreCientifico,
      especie.familia,
    ].any((valor) => valor.toLowerCase().contains(consulta));
  }

  FiltroEspecies copyWith({
    TipoCatalogo? tipo,
    String? grupo,
    String? familia,
    String? usoODieta,
    String? busqueda,
  }) => FiltroEspecies(
    tipo: tipo ?? this.tipo,
    grupo: grupo ?? this.grupo,
    familia: familia ?? this.familia,
    usoODieta: usoODieta ?? this.usoODieta,
    busqueda: busqueda ?? this.busqueda,
  );
}

List<Especie> aplicarFiltroEspecies(
  Iterable<Especie> especies,
  FiltroEspecies filtro,
) => especies.where(filtro.coincide).toList();
