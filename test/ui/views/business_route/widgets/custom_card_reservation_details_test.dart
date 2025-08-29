import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mockito/mockito.dart';
import 'package:appimotion_plus/config/l10n/app_localizations.dart';
import 'package:appimotion_plus/ui/views/business_route/widgets/custom_card_reservation_details.dart';
import 'package:appimotion_plus/ui/widgets/custom_icon_button_img.dart';

class MockVoidCallback extends Mock {
  void call();
}

void main() {
  group('CustomCardReservationDetails Tests', () {
    late MockVoidCallback mockOnPress;
    late MockVoidCallback mockOnDelete;

    setUp(() {
      mockOnPress = MockVoidCallback();
      mockOnDelete = MockVoidCallback();
    });

    testWidgets('should render header, body, and details widgets',
        (WidgetTester tester) async {
      // Datos de prueba
      const header = Text('Header');
      const body = Text('Body');
      const details = Text('Details');
      const reserveid = '123';
      const endDate = '2023-09-15';

      // Renderizar el widget envuelto en ProviderScope y MaterialApp con localizaciones
      await tester.pumpWidget(
        ProviderScope(
          child: MaterialApp(
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            locale: const Locale('en'),
            home: Scaffold(
              body: CustomCardReservationDetails(
                header: header,
                body: body,
                details: details,
                reserveid: reserveid,
                endDate: endDate,
                onPress: mockOnPress,
                onDelete: mockOnDelete,
              ),
            ),
          ),
        ),
      );

      // Verificar que los widgets se renderizan correctamente
      expect(find.byType(Text), findsNWidgets(2)); // Header, Body, Details
      expect(find.byType(Card), findsOneWidget);
      expect(find.byType(Column), findsNWidgets(2)); // Principal y detalles
      expect(find.byType(Row), findsNWidgets(2)); // Botones y detalles
    });

    testWidgets('should expand and collapse details when tapped',
        (WidgetTester tester) async {
      // Datos de prueba
      const header = Text('Header');
      const body = Text('Body');
      const details = Text('Details');
      const reserveid = '123';
      const endDate = '2023-09-15';

      // Renderizar el widget envuelto en ProviderScope y MaterialApp con localizaciones
      await tester.pumpWidget(
        ProviderScope(
          child: MaterialApp(
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            locale: const Locale('en'),
            home: Scaffold(
              body: CustomCardReservationDetails(
                header: header,
                body: body,
                details: details,
                reserveid: reserveid,
                endDate: endDate,
                onPress: () {},
                onDelete: () {},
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
      await tester.tap(find.byKey(const Key('expandDetailsGesture')));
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
      await tester.tap(find.byKey(const Key('expandDetailsGesture')));
      await tester.pumpAndSettle();

      // Verificar que los detalles ya no se muestran
      expect(
          find
              .byType(Text)
              .evaluate()
              .any((element) => element.widget == details),
          isFalse);
    });

    testWidgets('should call onPress when confirm button is pressed',
        (WidgetTester tester) async {
      // Datos de prueba
      const header = Text('Header');
      const body = Text('Body');
      const details = Text('Details');
      const reserveid = '123';
      const endDate = '2023-09-15';

      // Renderizar el widget envuelto en ProviderScope y MaterialApp con localizaciones
      await tester.pumpWidget(
        ProviderScope(
          child: MaterialApp(
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            locale: const Locale('en'),
            home: Scaffold(
              body: CustomCardReservationDetails(
                header: header,
                body: body,
                details: details,
                reserveid: reserveid,
                endDate: endDate,
                onPress: mockOnPress,
                onDelete: mockOnDelete,
              ),
            ),
          ),
        ),
      );

      // Tocar el botón de confirmar
      await tester.tap(find.byType(CustomIconButtonImg).at(1));
      await tester.pumpAndSettle();

      // Verificar que se llamó a la acción de confirmar
      verify(mockOnPress()).called(1);
    });

    testWidgets('should call onDelete when delete button is pressed',
        (WidgetTester tester) async {
      // Datos de prueba
      const header = Text('Header');
      const body = Text('Body');
      const details = Text('Details');
      const reserveid = '123';
      const endDate = '2023-09-15';

      // Renderizar el widget envuelto en ProviderScope y MaterialApp con localizaciones
      await tester.pumpWidget(
        ProviderScope(
          child: MaterialApp(
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            locale: const Locale('en'),
            home: Scaffold(
              body: CustomCardReservationDetails(
                header: header,
                body: body,
                details: details,
                reserveid: reserveid,
                endDate: endDate,
                onPress: mockOnPress,
                onDelete: mockOnDelete,
              ),
            ),
          ),
        ),
      );

      // Tocar el botón de eliminar
      await tester.tap(find.byType(CustomIconButtonImg).at(0));
      await tester.pumpAndSettle();

      // Verificar que se llamó a la acción de eliminar
      verify(mockOnDelete()).called(1);
    });
  });
}
