import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';
import 'package:appimotion_plus/ui/views/menu/widgets/custom_cardlocations.dart';

void main() {
  Widget makeTestableWidget({required Widget child}) {
    return MaterialApp(
      home: Scaffold(body: child),
    );
  }

  testWidgets('CustomCardlocations renders correctly',
      (WidgetTester tester) async {
    // Datos de prueba
    const ruta = 'Main Route';
    const adress = '123 Main Street';

    // Renderizar el widget
    await tester.pumpWidget(makeTestableWidget(
      child: const CustomCardlocations(
        ruta: ruta,
        adress: adress,
      ),
    ));

    // Verificar que el widget `Card` se renderiza correctamente
    expect(find.byType(Card), findsOneWidget);

    // Verificar que los widgets `CustomText` se renderizan correctamente
    expect(find.byType(CustomText), findsNWidgets(2)); // Ruta y dirección

    // Verificar que el ícono de ubicación se renderiza correctamente
    expect(find.byIcon(Icons.location_on), findsOneWidget);
  });
}
