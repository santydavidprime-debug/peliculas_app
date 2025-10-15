import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:peliculas_app/main.dart';

void main() {
  testWidgets('Counter increments smoke test', (WidgetTester tester) async {
    // Construir la app
    await tester.pumpWidget(PeliculasApp());

    // Verificar que el contador empiece en 0
    expect(find.text('0'), findsOneWidget);
    expect(find.text('1'), findsNothing);

    // Pulsar el icono de '+'
    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    // Verificar que el contador se incrementa
    expect(find.text('0'), findsNothing);
    expect(find.text('1'), findsOneWidget);
  });
}
