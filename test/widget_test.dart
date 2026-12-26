import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tienda_app/main.dart';

void main() {
  testWidgets('el login valida y permite entrar', (tester) async {
    await tester.pumpWidget(const TiendaApp());

    await tester.ensureVisible(find.text('Entrar'));
    await tester.tap(find.text('Entrar'));
    await tester.pump();
    expect(find.text('Correo no válido'), findsOneWidget);

    await tester.enterText(find.byKey(const Key('correo')), 'ana@correo.com');
    await tester.enterText(find.byKey(const Key('clave')), '123456');
    await tester.ensureVisible(find.text('Entrar'));
    await tester.tap(find.text('Entrar'));
    await tester.pump(const Duration(seconds: 1));
    await tester.pump(const Duration(seconds: 1));

    expect(find.text('Mi Tienda'), findsOneWidget);
    expect(find.byType(NavigationBar), findsOneWidget);
  });
}
