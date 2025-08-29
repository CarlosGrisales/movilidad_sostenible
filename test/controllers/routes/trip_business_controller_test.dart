import 'package:appimotion_plus/config/providers/app_localizations_provider.dart';
import 'package:appimotion_plus/controllers/routes/trip_business_controller.dart';
import 'package:appimotion_plus/services/routes/trip_business_services.dart';
import 'package:appimotion_plus/ui/widgets/providers/dialgos_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import '../../mocks/config/l10n/app_localizations_mock.dart';
import '../../mocks/ui/widgets/custom_dialogs.dart';
import 'trip_business_controller_test.mocks.dart';

@GenerateMocks([BusinessService])
void main() {
  late BussinesTripController businessTripController;
  final customDialogs = CustomDialogsTesting.customDialogsProvider;
  final customSessionDialogs =
      CustomDialogsTesting.customSessionDialogsProvider;
  final customProgressDialog =
      CustomDialogsTesting.customProgressDialogProvider;
  final appLocalizations = MockAppLocalizations();
  final MockBusinessService mockBusinessService = MockBusinessService();

  setUp(() {
    when(customProgressDialog.show()).thenAnswer((_) {});
    when(customProgressDialog.dissmiss()).thenAnswer((_) {});
    when(customSessionDialogs.showSessionExpiredDialog()).thenAnswer((_) {});
    when(customDialogs.approvedAlert(description: anyNamed('description')))
        .thenAnswer((_) {});
    when(customDialogs.errorAlert(
            title: anyNamed('title'), description: anyNamed('description')))
        .thenAnswer((_) {});
    businessTripController = BussinesTripController(
        mockBusinessService,
        customDialogs,
        customSessionDialogs,
        customProgressDialog,
        appLocalizations);
  });

  tearDown(() {
    reset(mockBusinessService);
    reset(customDialogs);
    reset(customSessionDialogs);
    reset(customProgressDialog);
    reset(appLocalizations);
  });

  test('Init proviver', () {
    final container = ProviderContainer(overrides: [
      customDialogsProvider.overrideWithValue(customDialogs),
      customSessionDialogsProvider.overrideWithValue(customSessionDialogs),
      customProgressDialogProvider.overrideWithValue(customProgressDialog),
      appLocalizationsProvider.overrideWithValue(appLocalizations),
    ]);
    final controller = container.read(businnesTripControllerProvider);
    expect(controller, isA<BussinesTripController>());
  });

  group('cancelReservationController', () {
    test('cancelReservation success', () async {
      when(mockBusinessService.cancelReservationServices(any))
          .thenAnswer((_) async => Response('ok', 200));

      final result =
          await businessTripController.cancelReservationController('123');

      expect(result, isTrue);
      verify(customDialogs.approvedAlert(
              description: 'Trip deleted successfully'))
          .called(1);
      verify(customProgressDialog.show()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
    });

    test('cancelReservation failure', () async {
      when(mockBusinessService.cancelReservationServices(any))
          .thenAnswer((_) async => Response('error', 400));

      final result =
          await businessTripController.cancelReservationController('123');

      expect(result, isFalse);
      verify(customDialogs.errorAlert(
              title: '¡Ups!', description: anyNamed('description')))
          .called(1);
      verify(customProgressDialog.show()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
    });

    test('cancelReservation throws exception', () async {
      when(mockBusinessService.cancelReservationServices(any))
          .thenThrow(Exception('Error'));

      final result =
          await businessTripController.cancelReservationController('123');

      expect(result, isFalse);
      verify(customDialogs.errorAlert(
              title: '¡Ups!', description: anyNamed('description')))
          .called(1);
      verify(customProgressDialog.show()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
    });
  });

  group('reserveBussinesRouteController', () {
    test('reserveBussinesRoute success', () async {
      when(mockBusinessService.reserveBussinesRouteServices(any))
          .thenAnswer((_) async => Response('{"message":"ok"}', 200));

      final result =
          await businessTripController.reserveBussinesRouteController('123');

      expect(result, isTrue);
      verify(customProgressDialog.show()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
    });

    test('reserveBussinesRoute failure', () async {
      when(mockBusinessService.reserveBussinesRouteServices(any))
          .thenAnswer((_) async => Response('{"Message":"error"}', 500));

      final result =
          await businessTripController.reserveBussinesRouteController('123');
      when(customDialogs.errorAlert(
              title: anyNamed('title'), description: anyNamed('description')))
          .thenAnswer((_) {});
      expect(result, isFalse);
      verify(customProgressDialog.show()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
    });

    test('reserveBussinesRoute throws exception', () async {
      when(mockBusinessService.reserveBussinesRouteServices(any))
          .thenThrow(Exception('Error'));

      final result =
          await businessTripController.reserveBussinesRouteController('123');

      expect(result, isFalse);
    });
  });

  group('getReservationOfClientController', () {
    test('getReservationOfClient success', () async {
      const bussinesRouteData = '''{
        "id": "1",
        "businessRouteId": "BR-001",
        "locationOrigin": {
          "address": "456 Elm St",
          "latitude": 22.33,
          "longitude": 44.55
        },
        "locationDestination": {
          "address": "789 Oak St",
          "latitude": 33.44,
          "longitude": 55.66
        },
        "locationsPointsStopsRoute": [
          {
            "pointName": "Stop 1",
            "address": "123 Main St",
            "latitude": 12.34,
            "longitude": 56.78,
            "timePassageBus": "08:10",
            "timeUntilNextStop": 5
          }
        ],
        "capacityBusinessRoute": 40,
        "name": "Route A",
        "businessPoint": 5,
        "spaceAvailable": 10,
        "durationMinutes": "30",
        "code": "CODE123",
        "tracedRoute": [
          {"latitude": 10.0, "longitude": 20.0},
          {"latitude": 11.0, "longitude": 21.0}
        ],
        "canStart": true,
        "startTime": "08:00",
        "endTime": "09:00"
      }''';

      when(mockBusinessService.getReservationsOfClientServices())
          .thenAnswer((_) async => Response('''
{"data": [
$bussinesRouteData
]}''', 200));

      final result =
          await businessTripController.getReservationOfClientController();
      expect(result.length, 1);
      verify(customProgressDialog.show()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
    });

    test('getReservationOfClient failure', () async {
      when(mockBusinessService.getReservationsOfClientServices())
          .thenAnswer((_) async => Response('', 401));

      final result =
          await businessTripController.getReservationOfClientController();

      expect(result, isEmpty);
      verify(customProgressDialog.show()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
    });

    test('getReservationOfClient throws exception', () async {
      when(mockBusinessService.getReservationsOfClientServices())
          .thenThrow(Exception('Error'));

      final result =
          await businessTripController.getReservationOfClientController();

      expect(result, isEmpty);
      verify(customProgressDialog.show()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
    });
  });

  group('getReservationOfUserController', () {
    test('getReservationOfUser success', () async {
      const bussinesRouteData = '''{
        "id": "1",
        "businessRouteId": "BR-001",
        "locationOrigin": {
          "address": "456 Elm St",
          "latitude": 22.33,
          "longitude": 44.55
        },
        "locationDestination": {
          "address": "789 Oak St",
          "latitude": 33.44,
          "longitude": 55.66
        },
        "locationsPointsStopsRoute": [
          {
            "pointName": "Stop 1",
            "address": "123 Main St",
            "latitude": 12.34,
            "longitude": 56.78,
            "timePassageBus": "08:10",
            "timeUntilNextStop": 5
          }
        ],
        "capacityBusinessRoute": 40,
        "name": "Route A",
        "businessPoint": 5,
        "spaceAvailable": 10,
        "durationMinutes": "30",
        "code": "CODE123",
        "tracedRoute": [
          {"latitude": 10.0, "longitude": 20.0},
          {"latitude": 11.0, "longitude": 21.0}
        ],
        "canStart": true,
        "startTime": "08:00",
        "endTime": "09:00"
      }''';

      when(mockBusinessService.getReservationOfUserServices())
          .thenAnswer((_) async => Response('''
{"data": [
$bussinesRouteData
]}''', 200));

      final result =
          await businessTripController.getReservationOfUserController();
      expect(result.length, 1);
      verify(customProgressDialog.show()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
    });

    test('getReservationOfUser failure', () async {
      when(mockBusinessService.getReservationOfUserServices())
          .thenAnswer((_) async => Response('', 401));

      final result =
          await businessTripController.getReservationOfUserController();

      expect(result, isEmpty);
      verify(customProgressDialog.show()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
    });

    test('getReservationOfUser throws exception', () async {
      when(mockBusinessService.getReservationOfUserServices())
          .thenThrow(Exception('Error'));

      final result =
          await businessTripController.getReservationOfUserController();

      expect(result, isEmpty);
      verify(customProgressDialog.show()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
    });
  });
}
