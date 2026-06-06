// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
// Essa linha abaixo avisa ao teste onde o seu código principal está:
import 'package:praticando_widgets/main.dart'; 

void main() {
  testWidgets('Teste de clique no contador', (WidgetTester tester) async {
    // Carrega o nosso aplicativo estruturado em português
    await tester.pumpWidget(const MeuAplicativo());

    // Verifica se o contador começa em 0
    expect(find.text('0'), findsOneWidget);
    expect(find.text('1'), findsNothing);

    // Simula o clique no botão '+'
    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    // Verifica se o contador mudou para 1
    expect(find.text('0'), findsNothing);
    expect(find.text('1'), findsOneWidget);
  });
}