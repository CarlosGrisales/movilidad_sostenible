import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:appimotion_plus/config/l10n/app_localizations.dart';
import 'package:appimotion_plus/models/routes/bussines_route.dart';
import 'package:appimotion_plus/ui/views/business_route/widgets/custom_details_card_reservation_details.dart';
import 'package:appimotion_plus/ui/views/business_route/widgets/custom_route_tracking.dart';

void main() {
  Widget appMock({Widget? child}) {
    return MaterialApp(
      title: 'Appimotion Plus',
      locale: const Locale('en'),
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      home: child,
    );
  }

  group('CustomDetailsCardReservationDetails Tests', () {
    testWidgets('should render points and global points text',
        (WidgetTester tester) async {
      // Datos de prueba
      const points = '100';
      final dataList = <LocationsPointsStopsRoute>[
        LocationsPointsStopsRoute(
            pointName: '',
            address: '',
            latitude: 0.0,
            longitude: 0.0,
            timePassageBus: '',
            timeUntilNextStop: 10),
      ];
      final pointsLocation = <RelevantLocation>[
        RelevantLocation(address: '', latitude: 0.0, longitude: 0.0),
      ];
      final timeForTravel = <String>['10 min'];

      // Renderizar el widget envuelto en Localizations
      await tester.pumpWidget(appMock(
        child: CustomDetailsCardReservationDetails(
          points: points,
          dataList: dataList,
          pointsLocation: pointsLocation,
          timeForTravel: timeForTravel,
        ),
      ));

      // Verificar que los puntos se renderizan correctamente
      expect(find.text('+ $points'), findsOneWidget);
    });

    testWidgets('should render CustomRouteTracking widget when data is valid',
        (WidgetTester tester) async {
      // Datos de prueba
      const points = '100';
      final dataList = <LocationsPointsStopsRoute>[
        LocationsPointsStopsRoute(
            timeUntilNextStop: 10,
            pointName: '',
            address: '',
            latitude: 0.0,
            longitude: 0.0,
            timePassageBus: ''),
      ];
      final pointsLocation = <RelevantLocation>[
        RelevantLocation(address: '', latitude: 0.0, longitude: 0.0),
      ];
      final timeForTravel = <String>['10 min'];

      // Renderizar el widget
      await tester.pumpWidget(appMock(
        child: CustomDetailsCardReservationDetails(
          points: points,
          dataList: dataList,
          pointsLocation: pointsLocation,
          timeForTravel: timeForTravel,
        ),
      ));

      // Verificar que el widget CustomRouteTracking se renderiza correctamente
      expect(find.byType(CustomRouteTracking), findsOneWidget);
    });

    testWidgets('should show fallback text when data is invalid',
        (WidgetTester tester) async {
      // Datos de prueba
      const points = '100';
      final dataList = <LocationsPointsStopsRoute>[];
      final pointsLocation = <RelevantLocation>[];
      final timeForTravel = <String>[];

      // Renderizar el widget
      await tester.pumpWidget(appMock(
        child: CustomDetailsCardReservationDetails(
          points: points,
          dataList: dataList,
          pointsLocation: pointsLocation,
          timeForTravel: timeForTravel,
        ),
      ));

      // Verificar que se muestra el texto de fallback
      expect(find.text('No data available for route tracking'), findsOneWidget);
    });
  });
}
