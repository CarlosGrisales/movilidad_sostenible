import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:appimotion_plus/models/routes/bussines_route.dart';
import 'package:appimotion_plus/ui/views/business_route/widgets/custom_route_tracking.dart';

class MockSvgPicture extends StatelessWidget {
  const MockSvgPicture({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      width: 15,
      height: 15,
      child: Placeholder(), // Simula el SVG con un widget de marcador
    );
  }
}

void main() {
  testWidgets('should render CustomRouteTracking correctly',
      (WidgetTester tester) async {
    // Datos de prueba
    final pointsLocation = [
      RelevantLocation(address: 'Start Point', latitude: 0.0, longitude: 0.0),
      RelevantLocation(address: 'End Point', latitude: 0.0, longitude: 0.0),
    ];

    final dataList = [
      LocationsPointsStopsRoute(
          pointName: 'Stop 1',
          address: '',
          latitude: 0.0,
          longitude: 0.0,
          timePassageBus: '',
          timeUntilNextStop: 10),
      LocationsPointsStopsRoute(
          pointName: 'Stop 2',
          address: '',
          latitude: 0.0,
          longitude: 0.0,
          timePassageBus: '',
          timeUntilNextStop: 10),
      LocationsPointsStopsRoute(
          pointName: 'Stop 3',
          address: '',
          latitude: 0.0,
          longitude: 0.0,
          timePassageBus: '',
          timeUntilNextStop: 10),
    ];

    // Renderizar el widget
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: CustomRouteTracking(
            pointsLocation: pointsLocation,
            dataList: dataList,
          ),
        ),
      ),
    );

    // Verificar que los puntos relevantes se renderizan correctamente
    expect(find.text('Start Point'), findsOneWidget);
    expect(find.text('End Point'), findsOneWidget);

    // Verificar que los puntos intermedios se renderizan correctamente
    expect(find.text('Stop 1'), findsOneWidget);
    expect(find.text('Stop 2'), findsOneWidget);
    expect(find.text('Stop 3'), findsOneWidget);

    // Verificar que los divisores se renderizan correctamente
    expect(find.byType(CustomPaint), findsWidgets);

    // Verificar que los íconos SVG se renderizan correctamente
    expect(find.byType(MockSvgPicture), findsWidgets);
  });

  testWidgets('should render CustomRouteTracking with empty dataList',
      (WidgetTester tester) async {
    // Datos de prueba
    final pointsLocation = [
      RelevantLocation(address: 'Start Point', latitude: 0.0, longitude: 0.0),
      RelevantLocation(address: 'End Point', latitude: 0.0, longitude: 0.0),
    ];

    // Renderizar el widget sin puntos intermedios
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: CustomRouteTracking(
            pointsLocation: pointsLocation,
            dataList: [],
          ),
        ),
      ),
    );

    // Verificar que los puntos relevantes se renderizan correctamente
    expect(find.text('Start Point'), findsOneWidget);
    expect(find.text('End Point'), findsOneWidget);

    // Verificar que no hay puntos intermedios
    expect(find.text('Stop 1'), findsNothing);
    expect(find.text('Stop 2'), findsNothing);
    expect(find.text('Stop 3'), findsNothing);

    // Verificar que los divisores no se renderizan
    expect(find.byType(CustomPaint), findsNothing);
  });
}
