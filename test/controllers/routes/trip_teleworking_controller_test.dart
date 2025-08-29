import 'dart:convert';

import 'package:appimotion_plus/config/providers/app_localizations_provider.dart';
import 'package:appimotion_plus/controllers/routes/trip_teleworking_controller.dart';
import 'package:appimotion_plus/services/routes/trip_service.dart';
import 'package:appimotion_plus/services/routes/trip_teleworking_service.dart';
import 'package:appimotion_plus/ui/views/telecommuting/providers/dialogs_telecommuting_provider.dart';
import 'package:appimotion_plus/ui/widgets/providers/dialgos_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import '../../mocks/config/l10n/app_localizations_mock.dart';
import '../../mocks/ui/widgets/custom_dialogs.dart';

import 'trip_teleworking_controller_test.mocks.dart';

@GenerateMocks([TripService, TeleworkingService])
void main() {
  final customDialogs = CustomDialogsTesting.customDialogsProvider;
  final customSessionDialogs =
      CustomDialogsTesting.customSessionDialogsProvider;
  final customProgressDialog =
      CustomDialogsTesting.customProgressDialogProvider;
  final appLocalizations = MockAppLocalizations();

  final teleworkingService = MockTeleworkingService();
  final dialogsTelecommuting =
      CustomDialogsTesting.dialogsTelecommutingProvider;

  final tripService = MockTripService();
  late TeleworkingTripController tripController;

  setUp(() {
    when(customProgressDialog.show()).thenAnswer((_) {});
    when(customProgressDialog.dissmiss()).thenAnswer((_) {});
    when(customSessionDialogs.showSessionExpiredDialog()).thenAnswer((_) {});
    when(customDialogs.approvedAlert(description: anyNamed('description')))
        .thenAnswer((_) {});
    when(customDialogs.errorAlert(
            title: anyNamed('title'), description: anyNamed('description')))
        .thenAnswer((_) {});
    tripController = TeleworkingTripController(
      teleworkingService,
      tripService,
      customDialogs,
      customSessionDialogs,
      customProgressDialog,
      appLocalizations,
      dialogsTelecommuting,
    );
  });

  tearDown(() {
    reset(customDialogs);
    reset(customSessionDialogs);
    reset(customProgressDialog);
    reset(appLocalizations);
  });

  test('init provider', () {
    final container = ProviderContainer(overrides: [
      customDialogsProvider.overrideWithValue(customDialogs),
      customSessionDialogsProvider.overrideWithValue(customSessionDialogs),
      customProgressDialogProvider.overrideWithValue(customProgressDialog),
      appLocalizationsProvider.overrideWithValue(appLocalizations),
      dialogsTelecommutingProvider.overrideWithValue(dialogsTelecommuting),
    ]);

    final controller = container.read(tripTeleworkingControllerProvider);
    expect(controller, isA<TeleworkingTripController>());
  });

  group('createTeleworkingController', () {
    test('should call createTeleworkingService with correct parameters',
        () async {
      when(tripService.createTripService(any))
          .thenAnswer((_) async => Response('{"data":"ok"}', 200));
      when(dialogsTelecommuting.showTelecommutingCreate(any, any, any))
          .thenAnswer((_) => {});

      await tripController.createTeleworkingController(
          tripDuration: 0,
          dateTimeStart: '2023-10-01 08:00',
          dateTimeEnd: '2023-10-01 16:00',
          tripType: 1,
          timeZone: 'UTC',
          fechaActual: '2023-10-01',
          totalHours: 8.0);
      verify(customProgressDialog.show()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
      verify(dialogsTelecommuting.showTelecommutingCreate(any, any, any))
          .called(1);
    });

    test('should handle error when createTeleworkingService fails', () async {
      when(tripService.createTripService(any))
          .thenAnswer((_) async => Response('{"error":"Unauthorized"}', 401));
      when(dialogsTelecommuting.showTelecommutingCreate(any, any, any))
          .thenAnswer((_) => {});

      await tripController.createTeleworkingController(
          tripDuration: 0,
          dateTimeStart: '2023-10-01 08:00',
          dateTimeEnd: '2023-10-01 16:00',
          tripType: 1,
          timeZone: 'UTC',
          fechaActual: '2023-10-01',
          totalHours: 8.0);
      verify(customProgressDialog.show()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
      verify(customSessionDialogs.showSessionExpiredDialog()).called(1);
    });

    test('should handle general error when createTeleworkingService fails',
        () async {
      when(tripService.createTripService(any))
          .thenThrow(Exception('Network error'));

      await tripController.createTeleworkingController(
          tripDuration: 0,
          dateTimeStart: '2023-10-01 08:00',
          dateTimeEnd: '2023-10-01 16:00',
          tripType: 1,
          timeZone: 'UTC',
          fechaActual: '2023-10-01',
          totalHours: 8.0);
      verify(customProgressDialog.show()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
      verify(customDialogs.errorAlert(
              title: anyNamed('title'), description: anyNamed('description')))
          .called(1);
    });
  });

  group('getListTeleworkingController', () {
    test('should return list of teleworking trips', () async {
      when(teleworkingService.getListTeleworkingservices())
          .thenAnswer((_) async => Response('{"data": [1,2,3,4,5]}', 200));

      final result = await tripController.getListTeleworkingController();
      expect(result, isNotEmpty);
      verify(customProgressDialog.show()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
    });

    test('should handle error when fetching teleworking trips fails', () async {
      when(teleworkingService.getListTeleworkingservices()).thenAnswer(
          (_) async => Response('{"error":"Internal Server Error"}', 500));

      final result = await tripController.getListTeleworkingController();
      expect(result, isEmpty);
      verify(customProgressDialog.show()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
      verify(customDialogs.errorAlert(
              title: anyNamed('title'), description: anyNamed('description')))
          .called(1);
    });

    test('should handle general error when fetching teleworking trips fails',
        () async {
      when(teleworkingService.getListTeleworkingservices())
          .thenThrow(Exception('Network error'));

      final result = await tripController.getListTeleworkingController();
      expect(result, isEmpty);
      verify(customProgressDialog.show()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
      verify(customDialogs.errorAlert(
              title: anyNamed('title'), description: anyNamed('description')))
          .called(1);
    });
  });

  group('cancelTeleworkingController', () {
    test('should call cancelTeleworkingService with correct parameters',
        () async {
      when(teleworkingService.cancelTeleworkingSevices(any))
          .thenAnswer((_) async => Response('{"data":"ok"}', 200));

      final result = await tripController.cancelTeleworkingController('tripId');
      expect(result, isTrue);
      verify(customProgressDialog.show()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
    });

    test('should handle error when cancelTeleworkingService fails', () async {
      when(teleworkingService.cancelTeleworkingSevices(any))
          .thenAnswer((_) async => Response('{"error":"Not Found"}', 404));

      final result = await tripController.cancelTeleworkingController('tripId');
      expect(result, isFalse);
      verify(customProgressDialog.show()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
      verify(customDialogs.errorAlert(
              title: anyNamed('title'), description: anyNamed('description')))
          .called(1);
    });

    test('should handle general error when cancelTeleworkingService fails',
        () async {
      when(teleworkingService.cancelTeleworkingSevices(any))
          .thenThrow(Exception('Network error'));

      final result = await tripController.cancelTeleworkingController('tripId');
      expect(result, isFalse);
      verify(customProgressDialog.show()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
      verify(customDialogs.errorAlert(
              title: anyNamed('title'), description: anyNamed('description')))
          .called(1);
    });
  });

  group('finishTeleworkingController', () {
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
    test('should call finishTeleworkingService with correct parameters',
        () async {
      when(teleworkingService.finishTeleworkingServices(any))
          .thenAnswer((_) async => Response(jsonEncode(jsonMap), 200));

      final result =
          await tripController.finishTeleworkingController('tripId', 0);
      expect(result, isNotNull);
      verify(customProgressDialog.show()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
    });

    test('should handle error when finishTeleworkingService fails', () async {
      when(teleworkingService.finishTeleworkingServices(any))
          .thenAnswer((_) async => Response('{"error":"Not Found"}', 404));

      final result =
          await tripController.finishTeleworkingController('tripId', 0);
      expect(result, isNull);
      verify(customProgressDialog.show()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
      verify(customDialogs.errorAlert(
              title: anyNamed('title'), description: anyNamed('description')))
          .called(1);
    });

    test('should handle general error when finishTeleworkingService fails',
        () async {
      when(teleworkingService.finishTeleworkingServices(any))
          .thenThrow(Exception('Network error'));

      final result =
          await tripController.finishTeleworkingController('tripId', 0);
      expect(result, isNull);
      verify(customProgressDialog.show()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
      verify(customDialogs.errorAlert(
              title: anyNamed('title'), description: anyNamed('description')))
          .called(1);
    });
  });

  group('getpointsController', () {
    final jsonMap = {
      "data": {
        "points": 85.5,
      },
      "message": "Points fetched successfully"
    };

    test('should return points when service responds successfully', () async {
      when(teleworkingService.getPointsTeleworkingService())
          .thenAnswer((_) async => Response(jsonEncode(jsonMap), 200));

      final result = await tripController.getpointsController();
      expect(result, equals(85.5));
    });

    test('should return 0 when service responds with error status code',
        () async {
      when(teleworkingService.getPointsTeleworkingService())
          .thenAnswer((_) async => Response('{"error":"Not Found"}', 404));

      final result = await tripController.getpointsController();
      expect(result, equals(0));
    });

    test('should return null when service throws an exception', () async {
      when(teleworkingService.getPointsTeleworkingService())
          .thenThrow(Exception('Network error'));

      final result = await tripController.getpointsController();
      expect(result, isNull);
    });

    test('should handle unknown error status code gracefully', () async {
      when(teleworkingService.getPointsTeleworkingService())
          .thenAnswer((_) async => Response('{"error":"Unknown Error"}', 500));

      final result = await tripController.getpointsController();
      expect(result, equals(0));
    });

    test('should handle no internet connection error', () async {
      when(teleworkingService.getPointsTeleworkingService())
          .thenAnswer((_) async => Response('{"error":"No Internet"}', -1));

      final result = await tripController.getpointsController();
      expect(result, isNull);
    });
  });
}
