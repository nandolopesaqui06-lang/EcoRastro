// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';

import 'package:ecorastro/main.dart';

void main() {
  testWidgets('EcoRastro muestra la pantalla de inicio', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const EcoRastroApp());

    expect(find.text('EcoRastro'), findsOneWidget);
    expect(find.text('Identificar especie'), findsOneWidget);
    expect(find.text('Sector Cajanuma'), findsOneWidget);
  });
}
