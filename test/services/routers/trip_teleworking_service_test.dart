import 'package:appimotion_plus/models/trips/trip_teletrabajo_model.dart';
import 'package:appimotion_plus/services/routes/trip_teleworking_service.dart';
import 'package:http/http.dart' as http;
import 'package:mockito/mockito.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';

import '../../init_data.dart';
import 'trip_teleworking_service_test.mocks.dart';

@GenerateMocks([http.Client])
void main() {
  late MockClient mockHttpClient;
  late TeleworkingService teleworkingService;

  setUp(() {
    iniDataTest();
    TestWidgetsFlutterBinding.ensureInitialized();
    mockHttpClient = MockClient();
    teleworkingService = TeleworkingService(httpClient: mockHttpClient);
  });

  test('instance creation', () {
    expect(TeleworkingService(), isA<TeleworkingService>());
  });

  group('getListTeleworkingservices', () {
    test('returns a successful response', () async {
      when(mockHttpClient.get(any, headers: anyNamed('headers')))
          .thenAnswer((_) async => http.Response('{"trips": []}', 200));

      final response = await teleworkingService.getListTeleworkingservices();

      expect(response.statusCode, 200);
      verify(mockHttpClient.get(any, headers: anyNamed('headers')));
    });

    test('throws an exception on error', () {
      when(mockHttpClient.get(any, headers: anyNamed('headers')))
          .thenThrow(Exception('Error fetching trips'));

      expect(
        teleworkingService.getListTeleworkingservices(),
        throwsA(isA<Exception>()),
      );
    });
  });

  group('cancelTeleworkingSevices', () {
    test('returns a successful response', () async {
      when(mockHttpClient.delete(any, headers: anyNamed('headers')))
          .thenAnswer((_) async => http.Response('', 200));

      final response = await teleworkingService.cancelTeleworkingSevices('123');

      expect(response.statusCode, 200);
      verify(mockHttpClient.delete(any, headers: anyNamed('headers')));
    });

    test('throws an exception on error', () {
      when(mockHttpClient.delete(any, headers: anyNamed('headers')))
          .thenThrow(Exception('Error cancelling trip'));

      expect(
        teleworkingService.cancelTeleworkingSevices('123'),
        throwsA(isA<Exception>()),
      );
    });
  });

  group('finishTeleworkingServices', () {
    final trip = TripTeletrabajoModel(points: 0, tripId: '', type: 0);
    test('returns a successful response', () async {
      when(mockHttpClient.put(any,
              headers: anyNamed('headers'), body: anyNamed('body')))
          .thenAnswer((_) async => http.Response('', 200));

      final response = await teleworkingService.finishTeleworkingServices(trip);

      expect(response.statusCode, 200);
      verify(mockHttpClient.put(any,
          headers: anyNamed('headers'), body: anyNamed('body')));
    });

    test('throws an exception on error', () {
      when(mockHttpClient.put(any,
              headers: anyNamed('headers'), body: anyNamed('body')))
          .thenThrow(Exception('Error finishing trip'));

      expect(
        teleworkingService.finishTeleworkingServices(trip),
        throwsA(isA<Exception>()),
      );
    });
  });

  group('getPointsTeleworkingService', () {
    test('returns a successful response', () async {
      when(mockHttpClient.get(any, headers: anyNamed('headers')))
          .thenAnswer((_) async => http.Response('', 200));

      final response = await teleworkingService.getPointsTeleworkingService();

      expect(response.statusCode, 200);
      verify(mockHttpClient.get(any, headers: anyNamed('headers')));
    });

    test('throws an exception on error', () async {
      when(mockHttpClient.get(any, headers: anyNamed('headers')))
          .thenThrow(Exception('Error fetching points'));

      expect(
        teleworkingService.getPointsTeleworkingService(),
        throwsA(isA<Exception>()),
      );
    });
  });
}
