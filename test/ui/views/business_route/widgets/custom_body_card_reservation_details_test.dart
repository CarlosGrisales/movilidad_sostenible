import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:appimotion_plus/ui/views/business_route/widgets/custom_body_card_reservation_details.dart';
import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';

void main() {
  group('Custom_body_card_reservation_details Tests', () {
    testWidgets('should render all widgets correctly',
        (WidgetTester tester) async {
      // Datos de prueba
      const routeName = 'Route A';
      const date = '2023-09-15';
      const hora = '10:30 AM';

      // Renderizar el widget
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: Custom_body_card_reservation_details(
              routeName: routeName,
              date: date,
              hora: hora,
            ),
          ),
        ),
      );

      // Verificar que el widget Padding se renderiza correctamente
      expect(find.byType(Padding), findsOneWidget);

      // Verificar que el widget Column se renderiza correctamente
      expect(find.byType(Column), findsNWidgets(3)); // 1 principal, 2 internos

      // Verificar que el widget Row se renderiza correctamente
      expect(find.byType(Row), findsOneWidget);

      // Verificar que el widget CustomText se renderiza correctamente
      expect(find.byType(CustomText), findsNWidgets(3));
    });
  });
}
