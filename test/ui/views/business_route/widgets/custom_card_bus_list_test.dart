import 'package:appimotion_plus/config/l10n/app_localizations.dart';
import 'package:appimotion_plus/controllers/routes/trip_business_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:appimotion_plus/ui/views/business_route/widgets/custom_card_bus_list.dart';

class MockBussinesTripController extends Mock
    implements BussinesTripController {
  @override
  Future<bool> reserveBussinesRouteController(String reservationId) async {
    return true;
  }
}

final mockBussinesTripControllerProvider =
    Provider<MockBussinesTripController>((ref) => MockBussinesTripController());

void main() {
  group('CustomCardBusList Tests', () {
    testWidgets('should render header, body, and details widgets',
        (WidgetTester tester) async {
      // Datos de prueba
      const header = Text('Header');
      const body = Text('Body');
      const details = Text('Details');
      const reservationId = '123';

      // Renderizar el widget envuelto en ProviderScope y MaterialApp con localizaciones
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            businnesTripControllerProvider
                .overrideWithValue(MockBussinesTripController()),
          ],
          child: MaterialApp(
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            locale: const Locale('en'),
            home: Scaffold(
              body: CustomCardBusList(
                header: header,
                body: body,
                details: details,
                detailsSize: 1,
                reservationId: reservationId,
                onPressedShowRoute: () {},
              ),
            ),
          ),
        ),
      );

      // Verificar que los widgets se renderizan correctamente
      expect(find.byType(Text), findsNWidgets(2)); // Header, Body, Details
      expect(find.byType(Card), findsOneWidget);
      expect(find.byType(Column), findsNWidgets(2)); // Principal y detalles
      expect(find.byType(Row), findsNWidgets(1)); // Botones y detalles
    });

    testWidgets('should expand and collapse details when tapped',
        (WidgetTester tester) async {
      // Datos de prueba
      const header = Text('Header');
      const body = Text('Body');
      const details = Text('Details');
      const reservationId = '123';

      // Renderizar el widget envuelto en ProviderScope y MaterialApp con localizaciones
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            businnesTripControllerProvider
                .overrideWithValue(MockBussinesTripController()),
          ],
          child: MaterialApp(
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            locale: const Locale('en'),
            home: Scaffold(
              body: CustomCardBusList(
                header: header,
                body: body,
                details: details,
                detailsSize: 1,
                reservationId: reservationId,
                onPressedShowRoute: () {},
              ),
            ),
          ),
        ),
      );

      // Verificar que los detalles no se muestran inicialmente
      expect(
          find
              .byType(Text)
              .evaluate()
              .any((element) => element.widget == details),
          isFalse);

      // Tocar para expandir los detalles
      await tester.tap(find.byType(GestureDetector));
      await tester
          .pump(const Duration(milliseconds: 30)); // Espera al Future.delayed
      await tester.pumpAndSettle();

      // Verificar que los detalles se muestran después de expandir
      expect(
          find
              .byType(Text)
              .evaluate()
              .any((element) => element.widget == details),
          isTrue);

      // Tocar para colapsar los detalles
      await tester.tap(find.byType(GestureDetector));
      await tester.pumpAndSettle();

      // Verificar que los detalles ya no se muestran
      expect(
          find
              .byType(Text)
              .evaluate()
              .any((element) => element.widget == details),
          isFalse);
    });
  });
}
