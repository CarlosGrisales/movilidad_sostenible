import 'dart:convert';
import 'package:appimotion_plus/utils/endpoint.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:appimotion_plus/services/manegement/module_services.dart';
import 'package:http/http.dart' as http;

import '../../init_data.dart';
import 'module_services_test.mocks.dart';

@GenerateMocks([http.Client])
void main() {
  late ModuleServices moduleServices;
  final mockHttpClient = MockClient();

  setUpAll(() {
    TestWidgetsFlutterBinding.ensureInitialized();
    iniDataTest();
  });

  setUp(() {
    moduleServices = ModuleServices(httpClient: mockHttpClient);
  });

  tearDown(() {
    reset(mockHttpClient);
  });

  test('instance creation', () {
    expect(ModuleServices(), isA<ModuleServices>());
  });

  group('getmoduleInformationService', () {
    test('should return a successful response', () async {
      const responseBody = '{"data": [{"id": "1", "name": "Module 1"}]}';

      // Configura el mock para simular una respuesta exitosa
      when(mockHttpClient.get(
        Uri.parse(module),
        headers: anyNamed('headers'),
      )).thenAnswer((_) async => http.Response(responseBody, 200));

      // Ejecuta el método
      final response = await moduleServices.getmoduleInformationService();

      // Verifica la respuesta
      expect(response.statusCode, 200);
      expect(jsonDecode(response.body)['data'][0]['name'], 'Module 1');

      // Verifica que el método fue llamado
      verify(mockHttpClient.get(
        Uri.parse(module),
        headers: anyNamed('headers'),
      )).called(1);
    });

    test('should throw an exception on network error', () async {
      // Configura el mock para lanzar una excepción
      when(mockHttpClient.get(
        Uri.parse(module),
        headers: anyNamed('headers'),
      )).thenThrow(Exception('Network error'));

      // Verifica que se lance una excepción
      expect(() async => await moduleServices.getmoduleInformationService(),
          throwsA(isA<Exception>()));
    });
  });
}
