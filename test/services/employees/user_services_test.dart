import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:http/http.dart' as http;
import 'package:appimotion_plus/services/employes/user_services.dart';

import '../../init_data.dart';
import 'user_services_test.mocks.dart';

@GenerateMocks([http.Client])
void main() {
  late MockClient mockClient;
  late RegisterUserServices registerUserService;

  setUpAll(() {
    TestWidgetsFlutterBinding.ensureInitialized();
    iniDataTest();
  });

  setUp(() {
    mockClient = MockClient();
    registerUserService = RegisterUserServices(httpClient: mockClient);
  });

  tearDown(() {
    reset(mockClient);
  });

  test('instance creation', () {
    expect(RegisterUserServices(), isA<RegisterUserServices>());
  });

  group('createUserService', () {
    test('returns response on success', () async {
      final mockResponse = http.Response('{"success":true}', 200);

      when(mockClient.post(
        any,
        headers: anyNamed('headers'),
        body: anyNamed('body'),
      )).thenAnswer((_) async => mockResponse);

      final response = await registerUserService.createUserService(
          email: 'test@example.com');

      expect(response.statusCode, 200);
      expect(response.body, contains('success'));
    });

    test('throws Exception on error', () async {
      when(mockClient.post(
        any,
        headers: anyNamed('headers'),
        body: anyNamed('body'),
      )).thenThrow(Exception('Network error'));

      expect(
        () async => await registerUserService.createUserService(
            email: 'test@example.com'),
        throwsA(isA<Exception>()),
      );
    });
  });

  group('deleteUserService', () {
    test('returns response on success', () async {
      final mockResponse = http.Response('{"success":true}', 200);

      when(mockClient.delete(
        any,
        headers: anyNamed('headers'),
        body: anyNamed('body'),
      )).thenAnswer((_) async => mockResponse);

      final response =
          await registerUserService.deleteUserService(id: 'user123');

      expect(response.statusCode, 200);
      expect(response.body, contains('success'));
    });

    test('throws Exception on error', () async {
      when(mockClient.delete(
        any,
        headers: anyNamed('headers'),
        body: anyNamed('body'),
      )).thenThrow(Exception('Network error'));

      expect(
        () async => await registerUserService.deleteUserService(id: 'user123'),
        throwsA(isA<Exception>()),
      );
    });
  });

  group('getUserByEmailService', () {
    test('returns response on success', () async {
      final mockResponse = http.Response('{"email":"test@example.com"}', 200);

      when(mockClient.get(
        any,
        headers: anyNamed('headers'),
      )).thenAnswer((_) async => mockResponse);

      final response = await registerUserService.getUserByEmailService(
          email: 'test@example.com');

      expect(response.statusCode, 200);
      expect(response.body, contains('test@example.com'));
    });

    test('throws Exception on error', () async {
      when(mockClient.get(
        any,
        headers: anyNamed('headers'),
      )).thenThrow(Exception('Network error'));

      expect(
        () async => await registerUserService.getUserByEmailService(
            email: 'test@example.com'),
        throwsA(isA<Exception>()),
      );
    });
  });

  group('getUserByTokenService', () {
    test('returns response on success', () async {
      final mockResponse = http.Response('{"email":"test@example.com"}', 200);

      when(mockClient.get(
        any,
        headers: anyNamed('headers'),
      )).thenAnswer((_) async => mockResponse);

      final response = await registerUserService.getUserByTokenService();

      expect(response.statusCode, 200);
      expect(response.body, contains('test@example.com'));
    });

    test('throws Exception on error', () async {
      when(mockClient.get(
        any,
        headers: anyNamed('headers'),
      )).thenThrow(Exception('Network error'));

      expect(
        () async => await registerUserService.getUserByTokenService(),
        throwsA(isA<Exception>()),
      );
    });
  });

  group('getUserProfileMobileService', () {
    test('returns response on success', () async {
      final mockResponse = http.Response('{"profile":"mobile"}', 200);

      when(mockClient.get(
        any,
        headers: anyNamed('headers'),
      )).thenAnswer((_) async => mockResponse);

      final response = await registerUserService.getUserProfileMobileService();

      expect(response.statusCode, 200);
      expect(response.body, contains('mobile'));
    });

    test('throws Exception on error', () async {
      when(mockClient.get(
        any,
        headers: anyNamed('headers'),
      )).thenThrow(Exception('Network error'));

      expect(
        () async => await registerUserService.getUserProfileMobileService(),
        throwsA(isA<Exception>()),
      );
    });
  });

  group('registerFinalUserService', () {
    test('returns response on success', () async {
      final mockResponse = http.Response('{"success":true}', 200);

      when(mockClient.put(
        any,
        headers: anyNamed('headers'),
        body: anyNamed('body'),
      )).thenAnswer((_) async => mockResponse);

      final response = await registerUserService.registerFinalUserService(
        userId: 'user123',
        clientId: 'client123',
        name: 'John',
        lastName: 'Doe',
        birthDate: '1990-01-01',
        prefix: '+1',
        phone: '1234567890',
        genderId: 'male',
        direccion: '123 Main St',
        sedeId: 'sede123',
        dependenciaId: 'dep123',
        worksDays: ['Monday', 'Tuesday'],
        terminos: true,
        datosPersonles: true,
        usualTranportationId: 'transport123',
        codigo: 'code123',
      );

      expect(response.statusCode, 200);
      expect(response.body, contains('success'));
    });

    test('throws Exception on error', () async {
      when(mockClient.post(
        any,
        headers: anyNamed('headers'),
        body: anyNamed('body'),
      )).thenThrow(Exception('Network error'));

      expect(
        () async => await registerUserService.registerFinalUserService(
          userId: 'user123',
          clientId: 'client123',
          name: 'John',
          lastName: 'Doe',
          birthDate: '1990-01-01',
          prefix: '+1',
          phone: '1234567890',
          genderId: 'male',
          direccion: '123 Main St',
          sedeId: 'sede123',
          dependenciaId: 'dep123',
          worksDays: ['Monday', 'Tuesday'],
          terminos: true,
          datosPersonles: true,
          usualTranportationId: 'transport123',
          codigo: 'code123',
        ),
        throwsA(isA<Exception>()),
      );
    });
  });

  group('updateUserProfileService', () {
    test('returns response on success', () async {
      final mockResponse = http.Response('{"success":true}', 200);

      when(mockClient.put(
        any,
        headers: anyNamed('headers'),
        body: anyNamed('body'),
      )).thenAnswer((_) async => mockResponse);

      final response = await registerUserService.updateUserProfileService(
        userId: 'user123',
        name: 'John',
        lastName: 'Doe',
        phone: '1234567890',
        birthDate: '',
        prefix: '',
        genderId: '',
        address: '',
        sedeId: '',
        dependenciaId: '',
        worksDays: [],
      );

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
        () async => await registerUserService.updateUserProfileService(
            userId: 'user123',
            name: 'John',
            lastName: 'Doe',
            phone: '1234567890',
            birthDate: '',
            prefix: '',
            genderId: '',
            address: '',
            sedeId: '',
            dependenciaId: '',
            worksDays: []),
        throwsA(isA<Exception>()),
      );
    });
  });

  group('updateFirebaseTokenService', () {
    test('returns response on success', () async {
      final mockResponse = http.Response('{"success":true}', 200);

      when(mockClient.put(
        any,
        headers: anyNamed('headers'),
        body: anyNamed('body'),
      )).thenAnswer((_) async => mockResponse);

      final response = await registerUserService.updateFirebaseTokenService(
          deviceId: 'user123', deviceType: 'mobile', osVersion: '1.0');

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
        () async => await registerUserService.updateFirebaseTokenService(
            deviceId: 'user123', deviceType: 'mobile', osVersion: '1.0'),
        throwsA(isA<Exception>()),
      );
    });
  });

  group('deleteFirebaseTokenService', () {
    test('returns response on success', () async {
      final mockResponse = http.Response('{"success":true}', 200);

      when(mockClient.delete(
        any,
        headers: anyNamed('headers'),
      )).thenAnswer((_) async => mockResponse);

      final response = await registerUserService.deleteFirebaseTokenService();

      expect(response.statusCode, 200);
      expect(response.body, contains('success'));
    });

    test('throws Exception on error', () async {
      when(mockClient.delete(
        any,
        headers: anyNamed('headers'),
      )).thenThrow(Exception('Network error'));

      expect(
        () async => await registerUserService.deleteFirebaseTokenService(),
        throwsA(isA<Exception>()),
      );
    });
  });
}
