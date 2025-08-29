import 'dart:convert';

import 'package:appimotion_plus/config/providers/app_localizations_provider.dart';
import 'package:appimotion_plus/controllers/routes/trip_controller.dart';
import 'package:appimotion_plus/models/trips/end_trip_model.dart';
import 'package:appimotion_plus/services/local_storage/travel_service.dart';
import 'package:appimotion_plus/services/routes/trip_service.dart';
import 'package:appimotion_plus/ui/widgets/providers/dialgos_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';

import '../../init_data.dart';
import '../../mocks/config/l10n/app_localizations_mock.dart';
import '../../mocks/path_provider_mock.dart';
import '../../mocks/ui/widgets/custom_dialogs.dart';

import 'trip_controller_test.mocks.dart';

@GenerateMocks([TripService, TravelService])
void main() {
  final customDialogs = CustomDialogsTesting.customDialogsProvider;
  final customSessionDialogs =
      CustomDialogsTesting.customSessionDialogsProvider;
  final customProgressDialog =
      CustomDialogsTesting.customProgressDialogProvider;
  final appLocalizations = MockAppLocalizations();
  final tripService = MockTripService();
  final travelService = MockTravelService();
  late RegularTripController tripController;

  setUpAll(() async {
    PathProviderPlatform.instance = FakePathProvider();
    TestWidgetsFlutterBinding.ensureInitialized();
    iniDataTest();
  });

  setUp(() async {
    when(customProgressDialog.show()).thenAnswer((_) {});
    when(customProgressDialog.dissmiss()).thenAnswer((_) {});
    when(customSessionDialogs.showSessionExpiredDialog()).thenAnswer((_) {});
    when(customDialogs.approvedAlert(description: anyNamed('description')))
        .thenAnswer((_) {});
    when(customDialogs.errorAlert(
            title: anyNamed('title'), description: anyNamed('description')))
        .thenAnswer((_) {});
    tripController = RegularTripController(
      tripService,
      customDialogs,
      customSessionDialogs,
      customProgressDialog,
      travelService,
      appLocalizations,
    );
  });
  tearDown(() {
    reset(customDialogs);
    reset(customSessionDialogs);
    reset(customProgressDialog);
    reset(appLocalizations);
    reset(travelService);
    reset(tripService);
  });

  test('init provider', () {
    final container = ProviderContainer(overrides: [
      customDialogsProvider.overrideWithValue(customDialogs),
      customSessionDialogsProvider.overrideWithValue(customSessionDialogs),
      customProgressDialogProvider.overrideWithValue(customProgressDialog),
      appLocalizationsProvider.overrideWithValue(appLocalizations),
    ]);

    final tripController = container.read(regularTripControllerProvider);
    expect(tripController, isA<RegularTripController>());
  });

  group('startTripController', () {
    test('starts a trip successfully', () async {
      when(tripService.lastTripService())
          .thenAnswer((_) async => Response('{"msj":"ok"}', 200));
      when(tripService.createTripService(any)).thenAnswer((_) async => Response(
          jsonEncode({
            'data': {
              'id': 'trip123',
              'currentTripLocation': {'latitude': 4.711, 'longitude': -74.0721}
            }
          }),
          200));

      final result = await tripController.startTripController(
          tripDuration: 0,
          dateTimeEnd: '',
          vehicleTypeId: '',
          tripType: 0,
          timeZone: '',
          direccionOrigen: '',
          latitudOrigen: 0,
          longitudOrigen: 0,
          direccionDestino: '',
          latitudDestino: 0,
          longitudDestino: 0);
      expect(result, isNotNull);
      expect(result, 'trip123');
      verify(customProgressDialog.show()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
    });

    test('starts a trip with error', () async {
      when(tripService.lastTripService())
          .thenAnswer((_) async => Response('{"Message":"Error"}', 409));

      final result = await tripController.startTripController(
          tripDuration: 0,
          dateTimeEnd: '',
          vehicleTypeId: '',
          tripType: 0,
          timeZone: '',
          direccionOrigen: '',
          latitudOrigen: 0,
          longitudOrigen: 0,
          direccionDestino: '',
          latitudDestino: 0,
          longitudDestino: 0);
      expect(result, isNull);

      verify(customProgressDialog.show()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
      verify(customDialogs.errorAlert(
        title: anyNamed('title'),
        description: 'Error',
      )).called(1);
    });

    test('handles unauthorized error', () async {
      when(tripService.lastTripService())
          .thenAnswer((_) async => Response('{"msj":"ok"}', 200));
      when(tripService.createTripService(any))
          .thenAnswer((_) async => Response('No authorization', 401));
      final result = await tripController.startTripController(
          tripDuration: 0,
          dateTimeEnd: '',
          vehicleTypeId: '',
          tripType: 0,
          timeZone: '',
          direccionOrigen: '',
          latitudOrigen: 0,
          longitudOrigen: 0,
          direccionDestino: '',
          latitudDestino: 0,
          longitudDestino: 0);
      expect(result, isNull);

      verify(customProgressDialog.show()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
      verify(customSessionDialogs.showSessionExpiredDialog()).called(1);
    });

    test('handles internal error', () async {
      when(tripService.lastTripService()).thenThrow(Exception('Network error'));
      final result = await tripController.startTripController(
          tripDuration: 0,
          dateTimeEnd: '',
          vehicleTypeId: '',
          tripType: 0,
          timeZone: '',
          direccionOrigen: '',
          latitudOrigen: 0,
          longitudOrigen: 0,
          direccionDestino: '',
          latitudDestino: 0,
          longitudDestino: 0);
      expect(result, isNull);
      verify(customProgressDialog.show()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
      verify(customDialogs.errorAlert(
        title: anyNamed('title'),
        description: anyNamed('description'),
      )).called(1);
    });
  });

  group('endTripController', () {
    final jsonMap = {
      "data": {
        "tripDuration": 120,
        "points": 85.5,
        "kilometres": 15.2,
        "co2": 2.3,
        "cost": 10.5,
        "fuel": 1.2,
        "pm25": 0.05,
        "nox": 0.01,
        "tripValidated": true,
        "tripType": "business"
      },
      "message": "Trip indicators fetched successfully"
    };
    test('ends a trip successfully', () async {
      when(tripService.finishTripService(endTripData: anyNamed('endTripData')))
          .thenAnswer((_) async => Response(jsonEncode(jsonMap), 200));
      when(travelService.clearTable()).thenAnswer((_) async => {});

      final result = await tripController.endTripController(
          endTrip: EndTrip(
              tripId: 'trip123',
              type: 1,
              points: 10,
              kilometres: 5,
              dataTracking: []));
      expect(result, isNotNull);
      verify(customProgressDialog.show()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
    });

    test('ends a trip with error', () async {
      when(tripService.finishTripService(endTripData: anyNamed('endTripData')))
          .thenAnswer((_) async => Response('{"message":"Error"}', 400));

      final result = await tripController.endTripController(
          endTrip: EndTrip(
              tripId: 'trip123',
              type: 1,
              points: 10,
              kilometres: 5,
              dataTracking: []));
      expect(result, isNull);

      verify(customProgressDialog.show()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
      verify(customDialogs.errorAlert(
        title: anyNamed('title'),
        description: anyNamed('description'),
      )).called(1);
    });

    test('handles unauthorized error on end trip', () async {
      when(tripService.finishTripService(endTripData: anyNamed('endTripData')))
          .thenAnswer((_) async => Response('No authorization', 401));

      final result = await tripController.endTripController(
          endTrip: EndTrip(
              tripId: 'trip123',
              type: 1,
              points: 10,
              kilometres: 5,
              dataTracking: []));
      expect(result, isNull);

      verify(customProgressDialog.show()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
      verify(customSessionDialogs.showSessionExpiredDialog()).called(1);
    });

    test('handles internal error on end trip', () async {
      when(tripService.finishTripService(endTripData: anyNamed('endTripData')))
          .thenThrow(Exception('Network error'));

      final result = await tripController.endTripController(
          endTrip: EndTrip(
              tripId: 'trip123',
              type: 1,
              points: 10,
              kilometres: 5,
              dataTracking: []));
      expect(result, isNull);

      verify(customProgressDialog.show()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
    });
  });

  group('getTripHistoryController', () {
    test('fetches trip history successfully', () async {
      when(tripService.tripHistoryService())
          .thenAnswer((_) async => Response('{"data": []}', 200));
      final result = await tripController.getTripHistoryController();
      expect(result, isNotNull);
    });

    test('handles error when fetching trip history', () async {
      when(tripService.tripHistoryService())
          .thenAnswer((_) async => Response('{"message":"Error"}', 500));

      final result = await tripController.getTripHistoryController();
      expect(result, isEmpty);
    });

    test('handles exception when fetching trip history', () async {
      when(tripService.tripHistoryService())
          .thenThrow(Exception('Network error'));

      final result = await tripController.getTripHistoryController();
      expect(result, isEmpty);

      verify(customDialogs.errorAlert(
        title: anyNamed('title'),
        description: anyNamed('description'),
      )).called(1);
    });
  });

  group('getRecentPlacesController', () {
    test('fetches recent places successfully', () async {
      when(tripService.recentPlacesService(any)).thenAnswer((_) async => Response(
          '{"data": [{"id": 1, "latitude": 4.711, "longitude": -74.0721, "adress": "Test Place"}]}',
          200));
      final result = await tripController.getRecentPlacesController(1);
      expect(result, isNotEmpty);
    });

    test('handles error when fetching recent places with specific amount',
        () async {
      when(tripService.recentPlacesService(any))
          .thenAnswer((_) async => Response('{"message":"Error"}', 403));

      final result = await tripController.getRecentPlacesController(5);
      expect(result, isEmpty);
    });
    test('handles exception when fetching recent places with specific amount',
        () async {
      when(tripService.recentPlacesService(any))
          .thenThrow(Exception('Network error'));

      final result = await tripController.getRecentPlacesController(5);
      expect(result, isEmpty);

      verify(customDialogs.errorAlert(
        title: anyNamed('title'),
        description: anyNamed('description'),
      )).called(1);
    });
  });

  group('getLastTripController', () {
    final jsonData = {
      "statusCode": 200,
      "message": "Last trip fetched successfully",
      "isSuccess": true,
      "data": {
        "dataDto": {
          "routeInformation": {
            "userId": "user123",
            "email": "user@example.com"
          },
          "dateTimeStart": "2024-06-01T10:00:00Z",
          "dateTimeEnd": "2024-06-01T12:00:00Z",
          "tripValidated": true,
          "tripType": "business",
          "carpooling": {"tripSharedId": "carpool123"},
          "vehicleType": {
            "vehicleTypeId": "veh1",
            "transportationName": "Car",
            "transportationPoints": 10.5
          },
          "currentTripLocation": {
            "latitude": 40.7128,
            "longitude": -74.0060,
            "adress": "Start Address"
          },
          "finalTripLocation": {
            "latitude": 40.7306,
            "longitude": -73.9352,
            "adress": "End Address"
          },
          "id": "trip123"
        }
      }
    };
    test('fetches last trip successfully type 0', () async {
      final data = {
        "statusCode": 200,
        "message": "Last trip fetched successfully",
        "isSuccess": true,
        "data": {
          "type": 0,
        }
      };
      when(tripService.lastTripService())
          .thenAnswer((_) async => Response(json.encode(data), 200));
      final result = await tripController.getLastTripController();
      expect(result, isNull);
    });
    test('fetches last trip successfully', () async {
      when(tripService.lastTripService())
          .thenAnswer((_) async => Response(json.encode(jsonData), 200));
      final result = await tripController.getLastTripController();
      expect(result, isNotNull);
    });
    test('handles error when fetching last trip', () async {
      when(tripService.lastTripService())
          .thenAnswer((_) async => Response('{"message":"Error"}', 500));

      final result = await tripController.getLastTripController();
      expect(result, isNull);
    });

    test('handles exception when fetching last trip', () async {
      when(tripService.lastTripService()).thenThrow(Exception('Network error'));

      final result = await tripController.getLastTripController();
      expect(result, isNull);
    });
  });
}
