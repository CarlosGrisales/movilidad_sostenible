import 'dart:convert';
import 'package:appimotion_plus/utils/globals.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:appimotion_plus/services/maps/google_routes_service.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:http/http.dart' as http;
import '../../init_data.dart';
import 'google_routes_service_test.mocks.dart';

@GenerateMocks([http.Client])
void main() {
  late GoogleRoutesService googleRoutesService;
  final mockHttpClient = MockClient();

  setUpAll(() {
    TestWidgetsFlutterBinding.ensureInitialized();
    iniDataTest();
    deviceLanguage = 'en'; // Inicializa `deviceLanguage` para evitar el error
  });

  setUp(() {
    googleRoutesService = GoogleRoutesService(httpClient: mockHttpClient);
  });

  tearDown(() {
    reset(mockHttpClient);
  });

  test('instance creation', () {
    expect(GoogleRoutesService(), isA<GoogleRoutesService>());
  });

  group('getRouteInfoService', () {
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
      final response = await googleRoutesService.getRouteInfoService(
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
        () async => await googleRoutesService.getRouteInfoService(
          origin: const LatLng(37.7749, -122.4194),
          destination: const LatLng(37.7749, -122.4194),
          transportType: 'DRIVING',
        ),
        throwsA(isA<Exception>()),
      );

      // Verifica que el método fue llamado
      verify(mockHttpClient.post(
        any,
        headers: anyNamed('headers'),
        body: anyNamed('body'),
      )).called(1);
    });
  });
}
