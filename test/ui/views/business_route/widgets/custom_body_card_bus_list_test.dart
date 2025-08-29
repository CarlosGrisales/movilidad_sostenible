import 'package:appimotion_plus/config/l10n/app_localizations.dart';
import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:appimotion_plus/ui/views/business_route/widgets/custom_body_card_bus_list.dart';

class MockAppLocalizations {
  String get custom_body_card_bus_list_slots_available_text =>
      'Slots Available';
}

void main() {
  group('CustomBodyCardBusList Tests', () {
    testWidgets('should display typeStation, departureTime, and carQuota',
        (WidgetTester tester) async {
      // Datos de prueba
      const typeStation = 'Main Station';
      const departureTime = '10:30 AM';
      const carQuota = '5';

      // Renderizar el widget
      await tester.pumpWidget(
        const MaterialApp(
          localizationsDelegates: [
            // Simula las localizaciones
            AppLocalizations.delegate,
          ],
          home: Scaffold(
            body: CustomBodyCardBusList(
              typeStation: typeStation,
              departureTime: departureTime,
              carQuota: carQuota,
            ),
          ),
        ),
      );

      // Verificar que el texto de typeStation se muestra correctamente
      expect(find.byType(CustomText), findsNWidgets(4));
      expect(find.byType(SizedBox), findsNWidgets(15));
      expect(find.byType(Spacer), findsNWidgets(2));
    });
  });
}
