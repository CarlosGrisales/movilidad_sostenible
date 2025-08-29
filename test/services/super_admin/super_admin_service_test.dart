import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:appimotion_plus/services/super_admin/super_admin_service.dart';
import 'package:http/http.dart' as http;

import '../../init_data.dart';
import 'super_admin_service_test.mocks.dart';

@GenerateMocks([http.Client])
void main() {
  late SuperAdminServices superAdminServices;
  final mockHttpClient = MockClient();

  setUpAll(() {
    TestWidgetsFlutterBinding.ensureInitialized();
    iniDataTest();
  });

  setUp(() {
    superAdminServices = SuperAdminServices(httpClient: mockHttpClient);
  });

  tearDown(() {
    reset(mockHttpClient);
  });

  test('instance creation', () {
    expect(SuperAdminServices(), isA<SuperAdminServices>());
  });

  group('getGenderService', () {
    test('should return a successful response', () async {
      const responseBody = '{"genders": [{"id": "1", "name": "Male"}]}';

      // Configura el mock para simular una respuesta exitosa
      when(mockHttpClient.get(
        any,
        headers: anyNamed('headers'),
      )).thenAnswer((_) async => http.Response(responseBody, 200));

      // Ejecuta el método
      final response = await superAdminServices.getGenderService();

      // Verifica la respuesta
      expect(response.statusCode, 200);
      expect(jsonDecode(response.body)['genders'][0]['name'], 'Male');
    });

    test('should throw an exception on network error', () async {
      // Configura el mock para lanzar una excepción
      when(mockHttpClient.get(
        any,
        headers: anyNamed('headers'),
      )).thenThrow(Exception('Network error'));

      // Verifica que se lance una excepción
      expect(
        () async => await superAdminServices.getGenderService(),
        throwsA(isA<Exception>()),
      );
    });
  });

  group('getPrefixService', () {
    test('should return a successful response', () async {
      const responseBody = '{"prefixes": [{"id": "1", "prefix": "+1"}]}';

      // Configura el mock para simular una respuesta exitosa
      when(mockHttpClient.get(
        any,
        headers: anyNamed('headers'),
      )).thenAnswer((_) async => http.Response(responseBody, 200));

      // Ejecuta el método
      final response = await superAdminServices.getPrefixService();

      // Verifica la respuesta
      expect(response.statusCode, 200);
      expect(jsonDecode(response.body)['prefixes'][0]['prefix'], '+1');
    });

    test('should throw an exception on network error', () async {
      // Configura el mock para lanzar una excepción
      when(mockHttpClient.get(
        any,
        headers: anyNamed('headers'),
      )).thenThrow(Exception('Network error'));

      // Verifica que se lance una excepción
      expect(
        () async => await superAdminServices.getPrefixService(),
        throwsA(isA<Exception>()),
      );
    });
  });

  group('maintenanceWindowService', () {
    test('should return a successful response', () async {
      const responseBody = '{"maintenance": {"status": "active"}}';

      // Configura el mock para simular una respuesta exitosa
      when(mockHttpClient.get(
        any,
        headers: anyNamed('headers'),
      )).thenAnswer((_) async => http.Response(responseBody, 200));

      // Ejecuta el método
      final response = await superAdminServices.maintenanceWindowService();

      // Verifica la respuesta
      expect(response.statusCode, 200);
      expect(jsonDecode(response.body)['maintenance']['status'], 'active');
    });

    test('should throw an exception on network error', () async {
      // Configura el mock para lanzar una excepción
      when(mockHttpClient.get(
        any,
        headers: anyNamed('headers'),
      )).thenThrow(Exception('Network error'));

      // Verifica que se lance una excepción
      expect(
        () async => await superAdminServices.maintenanceWindowService(),
        throwsA(isA<Exception>()),
      );
    });
  });

  group('getZonesService', () {
    test('should return a successful response', () async {
      const responseBody = '{"zones": [{"id": "1", "name": "Zone 1"}]}';

      // Configura el mock para simular una respuesta exitosa
      when(mockHttpClient.get(
        any,
        headers: anyNamed('headers'),
      )).thenAnswer((_) async => http.Response(responseBody, 200));

      // Ejecuta el método
      final response = await superAdminServices.getZonesService(
        country: 'US',
        state: 'CA',
        city: 'San Francisco',
      );

      // Verifica la respuesta
      expect(response.statusCode, 200);
      expect(jsonDecode(response.body)['zones'][0]['name'], 'Zone 1');
    });

    test('should throw an exception on network error', () async {
      // Configura el mock para lanzar una excepción
      when(mockHttpClient.get(
        any,
        headers: anyNamed('headers'),
      )).thenThrow(Exception('Network error'));

      // Verifica que se lance una excepción
      expect(
        () async => await superAdminServices.getZonesService(
          country: 'US',
          state: 'CA',
          city: 'San Francisco',
        ),
        throwsA(isA<Exception>()),
      );
    });
  });
}
