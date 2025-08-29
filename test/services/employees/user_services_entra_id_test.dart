import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:http/http.dart' as http;
import 'package:appimotion_plus/services/employes/user_services_entra_id.dart';

import '../../init_data.dart';
import 'user_services_entra_id_test.mocks.dart';

@GenerateMocks([http.Client])
void main() {
  late MockClient mockClient;
  late UserServicesEntraId userServicesEntraId;

  setUpAll(() {
    TestWidgetsFlutterBinding.ensureInitialized();
    iniDataTest();
  });

  setUp(() {
    mockClient = MockClient();
    userServicesEntraId = UserServicesEntraId(httpClient: mockClient);
  });

  tearDown(() {
    reset(mockClient);
  });

  test('instance creation', () {
    expect(UserServicesEntraId(), isA<UserServicesEntraId>());
  });

  group('getUserByEmail', () {
    test('returns response on success', () async {
      final mockResponse = http.Response('{"success":true}', 200);

      when(mockClient.get(
        any,
        headers: anyNamed('headers'),
      )).thenAnswer((_) async => mockResponse);

      final response =
          await userServicesEntraId.getUserByEmail(email: 'test@example.com');

      expect(response.statusCode, 200);
      expect(response.body, contains('success'));
    });

    test('throws Exception on error', () async {
      when(mockClient.get(
        any,
        headers: anyNamed('headers'),
      )).thenThrow(Exception('Network error'));

      expect(
        () async =>
            await userServicesEntraId.getUserByEmail(email: 'test@example.com'),
        throwsA(isA<Exception>()),
      );
    });
  });

  group('registerFinalUser', () {
    test('returns response on success', () async {
      final mockResponse = http.Response('{"success":true}', 200);

      when(mockClient.put(
        any,
        headers: anyNamed('headers'),
        body: anyNamed('body'),
      )).thenAnswer((_) async => mockResponse);

      final response = await userServicesEntraId.registerFinalUser(
          userId: 'user123',
          name: 'John',
          lastName: 'Doe',
          birthDate: '1990-01-01',
          prefix: '+1',
          phone: '1234567890',
          genderId: 'male',
          direccion: '123 Main St',
          sedeId: 'sede123',
          zoneId: 'zone123',
          dependenciaId: 'dependencia123',
          estadoId: 'estado123',
          ciudadId: 'ciudad123',
          worksDays: ['Monday', 'Tuesday'],
          terminos: true,
          datosPersonles: true,
          usualTranportationId: 'transport');
      expect(response.statusCode, 200);
      expect(response.body, contains('success'));
    });

    test('throws Exception on error', () async {
      when(mockClient.put(
        any,
        headers: anyNamed('headers'),
        body: anyNamed('body'),
      )).thenThrow(Exception('Network error'));

      expect(
        () async => await userServicesEntraId.registerFinalUser(
            userId: 'user123',
            name: 'John',
            lastName: 'Doe',
            birthDate: '1990-01-01',
            prefix: '+1',
            phone: '1234567890',
            genderId: 'male',
            direccion: '123 Main St',
            sedeId: 'sede123',
            zoneId: 'zone123',
            dependenciaId: 'dependencia123',
            estadoId: 'estado123',
            ciudadId: 'ciudad123',
            worksDays: ['Monday', 'Tuesday'],
            terminos: true,
            datosPersonles: true,
            usualTranportationId: 'transport'),
        throwsA(isA<Exception>()),
      );
    });
  });
}
