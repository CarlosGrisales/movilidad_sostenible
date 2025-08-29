import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:appimotion_plus/services/notification/notification_service.dart';
import 'package:http/http.dart' as http;

import '../../init_data.dart';
import 'notification_service_test.mocks.dart';

@GenerateMocks([http.Client])
void main() {
  late NotificationService notificationService;
  final mockHttpClient = MockClient();

  setUpAll(() {
    TestWidgetsFlutterBinding.ensureInitialized();
    iniDataTest();
  });

  setUp(() {
    notificationService = NotificationService(httpClient: mockHttpClient);
  });

  tearDown(() {
    reset(mockHttpClient);
  });

  test('instance creation', () {
    expect(NotificationService(), isA<NotificationService>());
  });

  group('getNotificationsOfUser', () {
    test('should return a successful response', () async {
      const responseBody =
          '{"notifications": [{"id": "1", "message": "Test notification"}]}';

      // Configura el mock para simular una respuesta exitosa
      when(mockHttpClient.get(
        any,
        headers: anyNamed('headers'),
      )).thenAnswer((_) async => http.Response(responseBody, 200));

      // Ejecuta el método
      final response = await notificationService.getNotificationsOfUser();

      // Verifica la respuesta
      expect(response.statusCode, 200);
      expect(jsonDecode(response.body)['notifications'][0]['message'],
          'Test notification');
    });

    test('should throw an exception on network error', () async {
      // Configura el mock para lanzar una excepción
      when(mockHttpClient.get(
        any,
        headers: anyNamed('headers'),
      )).thenThrow(Exception('Network error'));

      // Verifica que se lance una excepción
      expect(
        () async => await notificationService.getNotificationsOfUser(),
        throwsA(isA<Exception>()),
      );
    });
  });

  group('getTripSharedId', () {
    test('should return a successful response', () async {
      const responseBody = '{"tripSharedId": "12345"}';

      // Configura el mock para simular una respuesta exitosa
      when(mockHttpClient.get(
        any,
        headers: anyNamed('headers'),
      )).thenAnswer((_) async => http.Response(responseBody, 200));

      // Ejecuta el método
      final response = await notificationService.getTripSharedId();

      // Verifica la respuesta
      expect(response.statusCode, 200);
      expect(jsonDecode(response.body)['tripSharedId'], '12345');
    });

    test('should throw an exception on network error', () async {
      // Configura el mock para lanzar una excepción
      when(mockHttpClient.get(
        any,
        headers: anyNamed('headers'),
      )).thenThrow(Exception('Network error'));

      // Verifica que se lance una excepción
      expect(
        () async => await notificationService.getTripSharedId(),
        throwsA(isA<Exception>()),
      );
    });
  });
}
