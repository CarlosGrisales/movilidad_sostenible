import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:appimotion_plus/services/maps/routes_services.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:http/http.dart' as http;
import '../../init_data.dart';
import 'routes_services_test.mocks.dart';

@GenerateMocks([http.Client])
void main() {
  late DetailsRoutesServices detailsRoutesServices;
  final mockHttpClient = MockClient();

  setUpAll(() {
    TestWidgetsFlutterBinding.ensureInitialized();
    iniDataTest();
  });

  setUp(() {
    detailsRoutesServices = DetailsRoutesServices(httpClient: mockHttpClient);
  });

  tearDown(() {
    reset(mockHttpClient);
  });

  test('instance creation', () {
    expect(DetailsRoutesServices(), isA<DetailsRoutesServices>());
  });

  group('getDetailRouteService', () {
    test('should return a successful response', () async {
      const responseBody =
          '{"routes": [{"duration": "10 mins", "distanceMeters": 5000}]}';

      // Configura el mock para simular una respuesta exitosa
      when(mockHttpClient.post(
        any,
        headers: anyNamed('headers'),
        body: anyNamed('body'),
      )).thenAnswer((_) async => http.Response(responseBody, 200));

      // Ejecuta el método
      final response = await detailsRoutesServices.getDetailRouteService(
        origin: const LatLng(37.7749, -122.4194),
        destination: const LatLng(37.7749, -122.4194),
        transportType: 'DRIVING',
      );

      // Verifica la respuesta
      expect(response.statusCode, 200);
      expect(jsonDecode(response.body)['routes'][0]['duration'], '10 mins');
      expect(jsonDecode(response.body)['routes'][0]['distanceMeters'], 5000);

      // Verifica que el método fue llamado
      verify(mockHttpClient.post(
        any,
        headers: anyNamed('headers'),
        body: anyNamed('body'),
      )).called(1);
    });

    test('should throw an exception on network error', () async {
      // Configura el mock para lanzar una excepción
      when(mockHttpClient.post(
        any,
        headers: anyNamed('headers'),
        body: anyNamed('body'),
      )).thenThrow(Exception('Network error'));

      // Verifica que se lance una excepción
      expect(
        () async => await detailsRoutesServices.getDetailRouteService(
          origin: const LatLng(37.7749, -122.4194),
          destination: const LatLng(37.7749, -122.4194),
          transportType: 'DRIVING',
        ),
        throwsA(isA<Exception>()),
      );
    });
  });

  group('getEmissionsService', () {
    test('should return a successful response', () async {
      const responseBody = '{"emissions": {"carbonFootprint": 20.5}}';

      // Configura el mock para simular una respuesta exitosa
      when(mockHttpClient.post(
        any,
        headers: anyNamed('headers'),
        body: anyNamed('body'),
      )).thenAnswer((_) async => http.Response(responseBody, 200));

      // Ejecuta el método
      final response = await detailsRoutesServices.getEmissionsService(
        kilometers: 100.0,
        transportType: 'CAR',
      );

      // Verifica la respuesta
      expect(response.statusCode, 200);
      expect(jsonDecode(response.body)['emissions']['carbonFootprint'], 20.5);

      // Verifica que el método fue llamado
      verify(mockHttpClient.post(
        any,
        headers: anyNamed('headers'),
        body: anyNamed('body'),
      )).called(1);
    });

    test('should throw an exception on network error', () async {
      // Configura el mock para lanzar una excepción
      when(mockHttpClient.post(
        any,
        headers: anyNamed('headers'),
        body: anyNamed('body'),
      )).thenThrow(Exception('Network error'));

      // Verifica que se lance una excepción
      expect(
        () async => await detailsRoutesServices.getEmissionsService(
          kilometers: 100.0,
          transportType: 'CAR',
        ),
        throwsA(isA<Exception>()),
      );
    });
  });
}
