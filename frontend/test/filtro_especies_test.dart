import 'package:flutter_test/flutter_test.dart';

import 'package:ecorastro/features/libros/domain/filtro_especies.dart';
import 'package:ecorastro/features/libros/models/especie.dart';

void main() {
  final especies = [
    const Especie(
      nombre: 'Puma',
      categoria: 'Mamífero',
      familia: 'Felidae',
      detalle: 'Felino carnívoro',
      dieta: 'Carnívoro',
      color: 0,
      descubierta: true,
    ),
    const Especie(
      nombre: 'Rana',
      categoria: 'Anfibio',
      familia: 'Hylidae',
      detalle: 'Especie de bosque',
      color: 0,
      descubierta: true,
    ),
  ];

  test('filtra fauna por grupo y dieta', () {
    final resultado = aplicarFiltroEspecies(
      especies,
      const FiltroEspecies(grupo: 'Mamífero', usoODieta: 'Carnívoro'),
    );

    expect(resultado.map((especie) => especie.nombre), ['Puma']);
  });

  test('filtra por búsqueda sin depender de la pantalla', () {
    final resultado = aplicarFiltroEspecies(
      especies,
      const FiltroEspecies(busqueda: 'felidae'),
    );

    expect(resultado.single.nombre, 'Puma');
  });
}
