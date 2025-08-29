import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'package:mockito/mockito.dart';
import 'package:mockito/annotations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:appimotion_plus/models/trips/trip.dart';
import 'package:appimotion_plus/models/trips/end_trip_model.dart';
import 'package:appimotion_plus/services/routes/trip_service.dart';
import '../../init_data.dart';
import 'trip_service_test.mocks.dart';

@GenerateMocks([http.Client])
void main() {
  late TripService tripService;
  late MockClient mockHttpClient;
  const channel = MethodChannel('flutter_timezone');

  setUp(() {
    TestWidgetsFlutterBinding.ensureInitialized();
    iniDataTest();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
      channel,
      (methodCall) async =>
          methodCall.method == 'getLocalTimezone' ? '42' : null,
    );

    mockHttpClient = MockClient();
    tripService = TripService(httpClient: mockHttpClient);
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, null);
  });

  test('instance creation', () {
    expect(TripService(), isA<TripService>());
  });

  group('createTripService', () {
    final trip = CreateTripModel(
        tripDuration: 0,
        tripType: 0,
        dateTimeEnd: '',
        dateTimeStart: '',
        timeZone: '');
    test('createTripService returns http.Response on success', () async {
      when(mockHttpClient.post(
        any,
        headers: anyNamed('headers'),
        body: anyNamed('body'),
      )).thenAnswer((_) async => http.Response('ok', 200));
      final response = await tripService.createTripService(trip);
      expect(response.statusCode, 200);
    });
    test('createTripService throws an exception on error', () async {
      when(mockHttpClient.post(
        any,
        headers: anyNamed('headers'),
        body: anyNamed('body'),
      )).thenThrow(Exception('Error en el servicio'));
      expect(
        () async => await tripService.createTripService(trip),
        throwsA(isA<Exception>()),
      );
    });
  });

  group('finishTripService', () {
    final endTrip = EndTrip(
      tripId: '123',
      type: 0,
      points: 0,
      kilometres: 0,
      dataTracking: [],
    );
    test('finishTripService returns http.Response on success', () async {
      when(mockHttpClient.put(
        any,
        headers: anyNamed('headers'),
        body: anyNamed('body'),
      )).thenAnswer((_) async => http.Response('ok', 200));
      final response =
          await tripService.finishTripService(endTripData: endTrip);
      expect(response.statusCode, 200);
      expect(response.body, 'ok');
    });

    test('finishTripService throws an exception on error', () async {
      when(mockHttpClient.put(
        any,
        headers: anyNamed('headers'),
        body: anyNamed('body'),
      )).thenThrow(Exception('Error en el servicio'));
      expect(
        () async => await tripService.finishTripService(endTripData: endTrip),
        throwsA(isA<Exception>()),
      );
    });
  });

  group('tripHistoryService', () {
    test('tripHistoryService returns http.Response on success', () async {
      when(mockHttpClient.get(
        any,
        headers: anyNamed('headers'),
      )).thenAnswer((_) async => http.Response('ok', 200));
      final response = await tripService.tripHistoryService();
      expect(response.statusCode, 200);
      expect(response.body, 'ok');
    });

    test('tripHistoryService throws an exception on error', () async {
      when(mockHttpClient.get(
        any,
        headers: anyNamed('headers'),
      )).thenThrow(Exception('Error en el servicio'));
      expect(
        () async => await tripService.tripHistoryService(),
        throwsA(isA<Exception>()),
      );
    });
  });

  group('recentPlacesService', () {
    test('recentPlacesService returns http.Response on success', () async {
      when(mockHttpClient.get(
        any,
        headers: anyNamed('headers'),
      )).thenAnswer((_) async => http.Response('ok', 200));
      final response = await tripService.recentPlacesService(5);
      expect(response.statusCode, 200);
      expect(response.body, 'ok');
    });

    test('recentPlacesService throws an exception on error', () async {
      when(mockHttpClient.get(
        any,
        headers: anyNamed('headers'),
      )).thenThrow(Exception('Error en el servicio'));
      expect(
        () async => await tripService.recentPlacesService(5),
        throwsA(isA<Exception>()),
      );
    });
  });

  group('lastTripService', () {
    test('lastTripService returns http.Response on success', () async {
      when(mockHttpClient.get(
        any,
        headers: anyNamed('headers'),
      )).thenAnswer((_) async => http.Response('ok', 200));
      final response = await tripService.lastTripService();
      expect(response.statusCode, 200);
      expect(response.body, 'ok');
    });

    test('lastTripService throws an exception on error', () async {
      when(mockHttpClient.get(
        any,
        headers: anyNamed('headers'),
      )).thenThrow(Exception('Error en el servicio'));
      expect(
        () async => await tripService.lastTripService(),
        throwsA(isA<Exception>()),
      );
    });
  });
}
