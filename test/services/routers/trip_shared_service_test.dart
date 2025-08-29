import 'package:appimotion_plus/models/super_admin/zone_model.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'package:mockito/mockito.dart';
import 'package:mockito/annotations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:appimotion_plus/models/trips/trip_shared.dart';
import 'package:appimotion_plus/models/trips/trip_zone_model.dart';
import 'package:appimotion_plus/services/routes/trip_shared_service.dart';
import '../../init_data.dart';

import 'trip_shared_service_test.mocks.dart';

@GenerateMocks([http.Client])
void main() {
  late MockClient mockHttpClient;
  late SharedService tripSharedService;
  late TripSharedUser tripSharedUser;
  late TripZone tripZone;
  const channel = MethodChannel('flutter_timezone');

  setUp(() {
    iniDataTest();
    TestWidgetsFlutterBinding.ensureInitialized();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
      channel,
      (methodCall) async =>
          methodCall.method == 'getLocalTimezone' ? '42' : null,
    );
    tripSharedUser = TripSharedUser(
        currentTripLocation:
            TripLocation(adress: '', latitude: 0, longitude: 0));
    tripZone = TripZone(
        zoneId: 'zoneId',
        country: 'Country',
        countryState: CountryState(
            stateId: 'stateId',
            state: 'State',
            city: City(cityId: 'cityId', cityName: 'City')));

    mockHttpClient = MockClient();
    tripSharedService = SharedService(httpClient: mockHttpClient);
  });

  test('instance creation', () {
    expect(SharedService(), isA<SharedService>());
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, null);
  });

  group('getTripSharedService', () {
    test('returns a response', () async {
      when(mockHttpClient.get(any, headers: anyNamed('headers')))
          .thenAnswer((_) async => http.Response('ok', 200));
      final response = await tripSharedService.getTripSharedService(
          'driverName', DateTime.now(), tripZone);
      expect(response.statusCode, 200);
      expect(response.body, 'ok');
    });

    test('throws an exception on error', () async {
      when(mockHttpClient.get(any, headers: anyNamed('headers')))
          .thenThrow(Exception('Error en el servicio'));
      expect(
        () async => await tripSharedService.getTripSharedService(
            'driverName', DateTime.now(), tripZone),
        throwsA(isA<Exception>()),
      );
    });
  });

  group('createRequestTripSharedServiceController', () {
    test('returns a response', () async {
      when(mockHttpClient.put(any,
              headers: anyNamed('headers'), body: anyNamed('body')))
          .thenAnswer((_) async => http.Response('ok', 200));
      final response = await tripSharedService
          .createRequestTripSharedServiceController(tripSharedUser);
      expect(response.statusCode, 200);
      expect(response.body, 'ok');
    });

    test('throws an exception on error', () async {
      when(mockHttpClient.put(any,
              headers: anyNamed('headers'), body: anyNamed('body')))
          .thenThrow(Exception('Error en el servicio'));
      expect(
        () async => await tripSharedService
            .createRequestTripSharedServiceController(tripSharedUser),
        throwsA(isA<Exception>()),
      );
    });
  });

  group('userCancelRequestServiceController', () {
    test('returns a response', () async {
      when(mockHttpClient.put(any,
              headers: anyNamed('headers'), body: anyNamed('body')))
          .thenAnswer((_) async => http.Response('ok', 200));
      final response = await tripSharedService
          .userCancelRequestServiceController('tripSharedId');
      expect(response.statusCode, 200);
      expect(response.body, 'ok');
    });

    test('throws an exception on error', () async {
      when(mockHttpClient.put(any,
              headers: anyNamed('headers'), body: anyNamed('body')))
          .thenThrow(Exception('Error en el servicio'));
      expect(
          () async => await tripSharedService
              .userCancelRequestServiceController('tripSharedId'),
          throwsA(isA<Exception>()));
    });
  });

  group('acceptuserrequestServiceController', () {
    test('returns a response', () async {
      when(mockHttpClient.put(any,
              headers: anyNamed('headers'), body: anyNamed('body')))
          .thenAnswer((_) async => http.Response('ok', 200));
      final response = await tripSharedService
          .acceptuserrequestServiceController('tripSharedId', 'userId');
      expect(response.statusCode, 200);
      expect(response.body, 'ok');
    });

    test('throws an exception on error', () async {
      when(mockHttpClient.put(any,
              headers: anyNamed('headers'), body: anyNamed('body')))
          .thenThrow(Exception('Error en el servicio'));
      expect(
          () async => await tripSharedService
              .acceptuserrequestServiceController('tripSharedId', 'userId'),
          throwsA(isA<Exception>()));
    });
  });

  group('rejectUserRequestServicer', () {
    test('returns a response', () async {
      when(mockHttpClient.put(any,
              headers: anyNamed('headers'), body: anyNamed('body')))
          .thenAnswer((_) async => http.Response('ok', 200));
      final response =
          await tripSharedService.rejectUserRequestService(tripSharedUser);
      expect(response.statusCode, 200);
      expect(response.body, 'ok');
    });

    test('throws an exception on error', () async {
      when(mockHttpClient.put(any,
              headers: anyNamed('headers'), body: anyNamed('body')))
          .thenThrow(Exception('Error en el servicio'));
      expect(
          () async =>
              await tripSharedService.rejectUserRequestService(tripSharedUser),
          throwsA(isA<Exception>()));
    });
  });

  group('registerTripSharedService', () {
    test('returns a response', () async {
      when(mockHttpClient.post(any,
              headers: anyNamed('headers'), body: anyNamed('body')))
          .thenAnswer((_) async => http.Response('ok', 200));
      final response = await tripSharedService.registerTripSharedService(
          currentAddress: '',
          currentLatitude: 0,
          currentLongitude: 0,
          finalAddress: '',
          finalLatitude: 0,
          finalLongitude: 0,
          finalZone: tripZone,
          initialZone: tripZone,
          kilometres: 0,
          scheduleDate: [],
          spaceAvailable: 0,
          tripDuration: 0,
          vehicleId: '');
      expect(response.statusCode, 200);
      expect(response.body, 'ok');
    });

    test('throws an exception on error', () async {
      when(mockHttpClient.post(any, headers: anyNamed('headers')))
          .thenThrow(Exception('Error en el servicio'));
      expect(
          () async => await tripSharedService.registerTripSharedService(
              currentAddress: '',
              currentLatitude: 0,
              currentLongitude: 0,
              finalAddress: '',
              finalLatitude: 0,
              finalLongitude: 0,
              finalZone: tripZone,
              initialZone: tripZone,
              kilometres: 0,
              scheduleDate: [],
              spaceAvailable: 0,
              tripDuration: 0,
              vehicleId: ''),
          throwsA(isA<Exception>()));
    });
  });

  group('startCarpoolingTripService', () {
    test('returns a response', () async {
      when(mockHttpClient.post(any,
              headers: anyNamed('headers'), body: anyNamed('body')))
          .thenAnswer((_) async => http.Response('ok', 200));
      final response = await tripSharedService.startCarpoolingTripService(
          timeZone: '', tripSharedId: '');
      expect(response.statusCode, 200);
      expect(response.body, 'ok');
    });

    test('throws an exception on error', () async {
      when(mockHttpClient.post(any,
              headers: anyNamed('headers'), body: anyNamed('body')))
          .thenThrow(Exception('Error en el servicio'));
      expect(
          () async => await tripSharedService.startCarpoolingTripService(
              timeZone: '', tripSharedId: ''),
          throwsA(isA<Exception>()));
    });
  });

  group('cancelCarpoolingTripService', () {
    test('returns a response', () async {
      when(mockHttpClient.delete(any, headers: anyNamed('headers')))
          .thenAnswer((_) async => http.Response('ok', 200));
      final response =
          await tripSharedService.cancelCarpoolingTripService(tripSharedId: '');
      expect(response.statusCode, 200);
      expect(response.body, 'ok');
    });

    test('throws an exception on error', () async {
      when(mockHttpClient.put(any, headers: anyNamed('headers')))
          .thenThrow(Exception('Error en el servicio'));
      expect(
          () async => await tripSharedService.cancelCarpoolingTripService(
              tripSharedId: ''),
          throwsA(isA<Exception>()));
    });
  });

  group('getallusersapplicantsService', () {
    test('returns a response', () async {
      when(mockHttpClient.get(any, headers: anyNamed('headers')))
          .thenAnswer((_) async => http.Response('ok', 200));
      final response = await tripSharedService.getallusersapplicantsService(
          tripSharedId: '');
      expect(response.statusCode, 200);
      expect(response.body, 'ok');
    });

    test('throws an exception on error', () async {
      when(mockHttpClient.get(any, headers: anyNamed('headers')))
          .thenThrow(Exception('Error en el servicio'));
      expect(
          () async => await tripSharedService.getallusersapplicantsService(
              tripSharedId: ''),
          throwsA(isA<Exception>()));
    });
  });

  group('getTripDetailsService', () {
    test('returns a response', () async {
      when(mockHttpClient.get(any, headers: anyNamed('headers')))
          .thenAnswer((_) async => http.Response('ok', 200));
      final response = await tripSharedService.getTripDetailsService();
      expect(response.statusCode, 200);
      expect(response.body, 'ok');
    });

    test('throws an exception on error', () async {
      when(mockHttpClient.get(any, headers: anyNamed('headers')))
          .thenThrow(Exception('Error en el servicio'));
      expect(() async => await tripSharedService.getTripDetailsService(),
          throwsA(isA<Exception>()));
    });
  });

  group('getAllTripsPendingService', () {
    test('returns a response', () async {
      when(mockHttpClient.get(any, headers: anyNamed('headers')))
          .thenAnswer((_) async => http.Response('ok', 200));
      final response = await tripSharedService.getAllTripsPendingService();
      expect(response.statusCode, 200);
      expect(response.body, 'ok');
    });

    test('throws an exception on error', () async {
      when(mockHttpClient.get(any, headers: anyNamed('headers')))
          .thenThrow(Exception('Error en el servicio'));
      expect(() async => await tripSharedService.getAllTripsPendingService(),
          throwsA(isA<Exception>()));
    });
  });
  group('getTripSharedUsersApplicantsService', () {
    test('returns a response', () async {
      when(mockHttpClient.get(any, headers: anyNamed('headers')))
          .thenAnswer((_) async => http.Response('ok', 200));
      final response =
          await tripSharedService.getTripSharedUsersApplicantsService();
      expect(response.statusCode, 200);
      expect(response.body, 'ok');
    });

    test('throws an exception on error', () async {
      when(mockHttpClient.get(any, headers: anyNamed('headers')))
          .thenThrow(Exception('Error en el servicio'));
      expect(
          () async =>
              await tripSharedService.getTripSharedUsersApplicantsService(),
          throwsA(isA<Exception>()));
    });
  });
}
