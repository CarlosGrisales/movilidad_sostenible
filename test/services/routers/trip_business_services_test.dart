import 'package:http/http.dart' as http;
import 'package:mockito/mockito.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:appimotion_plus/services/routes/trip_business_services.dart';

import '../../init_data.dart';
import 'trip_business_services_test.mocks.dart';

@GenerateMocks([http.Client])
void main() {
  late MockClient mockHttpClient;
  late BusinessService businessService;
  setUp(() {
    iniDataTest();
    TestWidgetsFlutterBinding.ensureInitialized();
    mockHttpClient = MockClient();
    businessService = BusinessService(httpClient: mockHttpClient);
  });

  test('instance creation', () {
    expect(BusinessService(), isA<BusinessService>());
  });

  group('cancelReservationServices', () {
    test('returns a response', () async {
      const reservationId = '12345';
      when(mockHttpClient.put(any, headers: anyNamed('headers')))
          .thenAnswer((_) async => http.Response('ok', 200));
      final response =
          await businessService.cancelReservationServices(reservationId);
      expect(response.statusCode, 200);
      expect(response.body, 'ok');
    });
    test('throws an exception on error', () async {
      const reservationId = '12345';
      when(mockHttpClient.put(any, headers: anyNamed('headers')))
          .thenThrow(Exception('Error en el servicio'));
      expect(
        () async =>
            await businessService.cancelReservationServices(reservationId),
        throwsA(isA<Exception>()),
      );
    });
  });

  group('reserveBussinesRouteServices', () {
    test('returns a response', () async {
      const reservetionId = '12345';
      when(mockHttpClient.post(any, headers: anyNamed('headers')))
          .thenAnswer((_) async => http.Response('ok', 200));
      final response =
          await businessService.reserveBussinesRouteServices(reservetionId);
      expect(response.statusCode, 200);
      expect(response.body, 'ok');
    });
    test('throws an exception on error', () async {
      const reservetionId = '12345';
      when(mockHttpClient.post(any, headers: anyNamed('headers')))
          .thenThrow(Exception('Error en el servicio'));
      expect(
        () async =>
            await businessService.reserveBussinesRouteServices(reservetionId),
        throwsA(isA<Exception>()),
      );
    });
  });

  group('getReservationOfUserServices', () {
    test('returns a response', () async {
      when(mockHttpClient.get(any, headers: anyNamed('headers')))
          .thenAnswer((_) async => http.Response('ok', 200));
      final response = await businessService.getReservationOfUserServices();
      expect(response.statusCode, 200);
      expect(response.body, 'ok');
    });
    test('throws an exception on error', () async {
      when(mockHttpClient.get(any, headers: anyNamed('headers')))
          .thenThrow(Exception('Error en el servicio'));
      expect(
        () async => await businessService.getReservationOfUserServices(),
        throwsA(isA<Exception>()),
      );
    });
  });

  group('getReservationsOfClientServices', () {
    test('returns a response', () async {
      when(mockHttpClient.get(any, headers: anyNamed('headers')))
          .thenAnswer((_) async => http.Response('ok', 200));
      final response = await businessService.getReservationsOfClientServices();
      expect(response.statusCode, 200);
      expect(response.body, 'ok');
    });
    test('throws an exception on error', () async {
      when(mockHttpClient.get(any, headers: anyNamed('headers')))
          .thenThrow(Exception('Error en el servicio'));
      expect(
        () async => await businessService.getReservationsOfClientServices(),
        throwsA(isA<Exception>()),
      );
    });
  });
}
