import 'dart:convert';
import 'package:appimotion_plus/config/providers/app_localizations_provider.dart';

import 'package:appimotion_plus/controllers/routes/trip_shared_controller.dart';
import 'package:appimotion_plus/models/trips/trip_shared.dart';
import 'package:appimotion_plus/models/trips/trip_zone_model.dart';
import 'package:appimotion_plus/models/trips/tripshared_users_applicants_model.dart';
import 'package:appimotion_plus/services/routes/trip_shared_service.dart';
import 'package:appimotion_plus/ui/widgets/providers/dialgos_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import '../../init_data.dart';
import '../../mocks/config/l10n/app_localizations_mock.dart';
import '../../mocks/ui/widgets/custom_dialogs.dart';
import 'trip_shared_controller_test.mocks.dart';

@GenerateMocks([SharedService])
void main() {
  final customDialogs = CustomDialogsTesting.customDialogsProvider;
  final customSessionDialogs =
      CustomDialogsTesting.customSessionDialogsProvider;
  final customProgressDialog =
      CustomDialogsTesting.customProgressDialogProvider;
  final appLocalizations = MockAppLocalizations();
  final mockSharedService = MockSharedService();
  late SharedTripController sharedTripController;
  final locationJson = {
    'latitude': 1.0,
    'longitude': 2.0,
    'adress': 'Address',
  };

  final json = {
    'userId': 'u1',
    'tripSharedId': 'ts1',
    'userName': 'User',
    'currentTripLocation': locationJson,
    'finalTripLocation': locationJson,
    'scheduledDate': '2024-06-01',
    'departureTime': '08:00',
    'availableSpaces': 3,
    'vehicleTypeId': 'v1',
  };
  final tripZone = TripZone.fromJson({
    'ZoneId': 'z1',
    'Country': 'Zone 1',
    'CountryState': {
      'stateId': 's1',
      'state': 'State 1',
      'city': {
        'cityId': 'c1',
        'cityName': 'City 1',
      }
    }
  });
  setUp(() {
    iniDataTest();
    when(customProgressDialog.show()).thenAnswer((_) {});
    when(customProgressDialog.dissmiss()).thenAnswer((_) {});
    when(customSessionDialogs.showSessionExpiredDialog()).thenAnswer((_) {});
    when(customDialogs.approvedAlert(description: anyNamed('description')))
        .thenAnswer((_) {});
    when(customDialogs.errorAlert(
            title: anyNamed('title'), description: anyNamed('description')))
        .thenAnswer((_) {});
    sharedTripController = SharedTripController(
        mockSharedService,
        customDialogs,
        customSessionDialogs,
        customProgressDialog,
        appLocalizations);
  });

  tearDown(() {
    reset(mockSharedService);
    reset(customDialogs);
    reset(customSessionDialogs);
    reset(customProgressDialog);
    reset(appLocalizations);
  });

  test('init controller provider', () {
    final container = ProviderContainer(
      overrides: [
        customDialogsProvider.overrideWithValue(customDialogs),
        customSessionDialogsProvider.overrideWithValue(customSessionDialogs),
        customProgressDialogProvider.overrideWithValue(customProgressDialog),
        appLocalizationsProvider.overrideWithValue(appLocalizations),
      ],
    );
    final controller = container.read(sharedTripControllerProvider);
    expect(controller, isA<SharedTripController>());
  });

  group('getTripSharedController', () {
    test('shared trip users on success', () async {
      when(mockSharedService.getTripSharedService(any, any, any))
          .thenAnswer((_) async => Response(
              jsonEncode({
                'data': [json]
              }),
              200));

      final result = await sharedTripController.getTripSharedController(
        'name',
        DateTime.now(),
        tripZone,
      );

      expect(result, isA<List<TripSharedUser>>());
      expect(result.length, 1);
      expect(result.first.tripSharedId, 'ts1');
      expect(result.first.userName, 'User');
      verify(customProgressDialog.show()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
    });

    test('shared trip users on failure', () async {
      when(mockSharedService.getTripSharedService(any, any, any)).thenAnswer(
          (_) async => Response(
              jsonEncode({'message': 'Error fetching shared trips'}), 500));

      final result = await sharedTripController.getTripSharedController(
          'name', DateTime.now(), tripZone);
      expect(result, isEmpty);
      verify(customProgressDialog.show()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
      verify(customDialogs.errorAlert(
        title: anyNamed('title'),
        description: anyNamed('description'),
      )).called(1);
    });

    test('shared trip users exception handling', () async {
      when(mockSharedService.getTripSharedService(any, any, any))
          .thenThrow(Exception('Network error'));

      final result = await sharedTripController.getTripSharedController(
          'name', DateTime.now(), tripZone);
      expect(result, isEmpty);
      verify(customProgressDialog.show()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
      verify(customDialogs.errorAlert(
        title: anyNamed('title'),
        description: anyNamed('description'),
      )).called(1);
    });
  });

  group('startCarpoolingTripController', () {
    test('start carpooling trip on success', () async {
      when(mockSharedService.startCarpoolingTripService(
              tripSharedId: anyNamed('tripSharedId'),
              timeZone: anyNamed('timeZone')))
          .thenAnswer((_) async => Response(
              jsonEncode({
                'data': {'id': 'new_id'}
              }),
              200));

      await sharedTripController.startCarpoolingTripController(
          tripSharedId: 'ts1', timeZone: 'America/New_York');

      verify(customProgressDialog.show()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
    });

    test('start carpooling trip on failure', () async {
      when(mockSharedService.startCarpoolingTripService(
              tripSharedId: anyNamed('tripSharedId'),
              timeZone: anyNamed('timeZone')))
          .thenAnswer(
              (_) async => Response(jsonEncode({'message': 'Error'}), 401));

      try {
        await sharedTripController.startCarpoolingTripController(
            tripSharedId: 'ts1', timeZone: 'America/New_York');
      } catch (e) {
        expect(e, isA<Exception>());
      }
      verify(customProgressDialog.show()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
      verify(customSessionDialogs.showSessionExpiredDialog()).called(1);
    });
  });

  group('cancelCarpoolingTripController', () {
    test('cancel carpooling trip on success', () async {
      when(mockSharedService.cancelCarpoolingTripService(
              tripSharedId: anyNamed('tripSharedId')))
          .thenAnswer((_) async => Response(
              jsonEncode({
                'data': {'message': 'Trip cancelled successfully'}
              }),
              200));

      final response = await sharedTripController
          .cancelCarpoolingTripController(tripSharedId: 'ts1');
      expect(response, isTrue);
      verify(customProgressDialog.show()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
    });

    test('cancel carpooling trip on failure', () async {
      when(mockSharedService.cancelCarpoolingTripService(
              tripSharedId: anyNamed('tripSharedId')))
          .thenAnswer(
              (_) async => Response(jsonEncode({'message': 'Error'}), 403));

      final response = await sharedTripController
          .cancelCarpoolingTripController(tripSharedId: 'ts1');
      expect(response, isFalse);
      verify(customProgressDialog.show()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
      verify(customDialogs.errorAlert(
        title: anyNamed('title'),
        description: anyNamed('description'),
      )).called(1);
    });

    test('cancel carpooling trip exception handling', () async {
      when(mockSharedService.cancelCarpoolingTripService(
              tripSharedId: anyNamed('tripSharedId')))
          .thenThrow(Exception('Network error'));

      final response = await sharedTripController
          .cancelCarpoolingTripController(tripSharedId: 'ts1');
      expect(response, isFalse);
      verify(customProgressDialog.show()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
      verify(customDialogs.errorAlert(
        title: anyNamed('title'),
        description: anyNamed('description'),
      )).called(1);
    });
  });

  group('createRequestTripSharedController', () {
    test('create request trip shared on success', () async {
      when(mockSharedService.createRequestTripSharedServiceController(any))
          .thenAnswer((_) async => Response(
              jsonEncode({
                'data': {'message': 'Request created successfully'}
              }),
              200));

      await sharedTripController.createRequestTripSharedController(
          'ts1', 0, 0, '');

      verify(customProgressDialog.show()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
    });

    test('create request trip shared on failure', () async {
      when(mockSharedService.createRequestTripSharedServiceController(any))
          .thenAnswer(
              (_) async => Response(jsonEncode({'message': 'Error'}), 400));

      await sharedTripController.createRequestTripSharedController(
          'ts1', 0, 0, '');

      verify(customProgressDialog.show()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
      verify(customDialogs.errorAlert(
        title: anyNamed('title'),
        description: anyNamed('description'),
      )).called(1);
    });

    test('create request trip shared exception handling', () async {
      when(mockSharedService.createRequestTripSharedServiceController(any))
          .thenThrow(Exception('Network error'));

      expect(() async {
        await sharedTripController.createRequestTripSharedController(
            'ts1', 0, 0, '');
      }, throwsA(isA<Exception>()));
      verify(customProgressDialog.show()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
      verify(customDialogs.errorAlert(
        title: anyNamed('title'),
        description: anyNamed('description'),
      )).called(1);
    });
  });

  group('userCancelRequestController', () {
    test('cancel user request on success', () async {
      when(mockSharedService.userCancelRequestServiceController(any))
          .thenAnswer((_) async => Response('', 200));

      await sharedTripController.userCancelRequestController('ts1');
      verify(customProgressDialog.show()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
    });

    test('cancel user request on failure', () async {
      when(mockSharedService.userCancelRequestServiceController(any))
          .thenAnswer((_) async => Response('', 500));

      await sharedTripController.userCancelRequestController('ts1');
      verify(customProgressDialog.show()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
      verify(customDialogs.errorAlert(
        title: anyNamed('title'),
        description: anyNamed('description'),
      )).called(1);
    });

    test('cancel user request exception handling', () async {
      when(mockSharedService.userCancelRequestServiceController(any))
          .thenThrow(Exception('Network error'));

      await sharedTripController.userCancelRequestController('ts1');
      verify(customProgressDialog.show()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
      verify(customDialogs.errorAlert(
        title: anyNamed('title'),
        description: anyNamed('description'),
      )).called(1);
    });
  });

  group('acceptUserRequestController', () {
    test('accept user request on success', () async {
      when(mockSharedService.acceptuserrequestServiceController(any, any))
          .thenAnswer((_) async => Response('', 200));

      final response = await sharedTripController.acceptUserRequestController(
          'ts1', 'user1');
      expect(response, isTrue);
      verify(customProgressDialog.show()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
    });

    test('accept user request on failure', () async {
      when(mockSharedService.acceptuserrequestServiceController(any, any))
          .thenAnswer((_) async => Response('', 500));

      final response = await sharedTripController.acceptUserRequestController(
          'ts1', 'user1');
      expect(response, isFalse);
      verify(customProgressDialog.show()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
      verify(customDialogs.errorAlert(
        title: anyNamed('title'),
        description: anyNamed('description'),
      )).called(1);
    });

    test('accept user request exception handling', () async {
      when(mockSharedService.acceptuserrequestServiceController(any, any))
          .thenThrow(Exception('Network error'));

      final response = await sharedTripController.acceptUserRequestController(
          'ts1', 'user1');
      expect(response, isFalse);
      verify(customProgressDialog.show()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
      verify(customDialogs.errorAlert(
        title: anyNamed('title'),
        description: anyNamed('description'),
      )).called(1);
    });
  });

  group('rejectUserRequestController', () {
    test('reject user request on success', () async {
      when(mockSharedService.rejectUserRequestService(any))
          .thenAnswer((_) async => Response('', 200));

      await sharedTripController.rejectUserRequestController('ts1', 'user1');

      verify(customProgressDialog.show()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
    });

    test('reject user request on failure', () async {
      when(mockSharedService.rejectUserRequestService(any))
          .thenAnswer((_) async => Response('', 500));

      await sharedTripController.rejectUserRequestController('ts1', 'user1');

      verify(customProgressDialog.show()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
      verify(customDialogs.errorAlert(
        title: anyNamed('title'),
        description: anyNamed('description'),
      )).called(1);
    });

    test('reject user request exception handling', () async {
      when(mockSharedService.rejectUserRequestService(any))
          .thenThrow(Exception('Network error'));

      await sharedTripController.rejectUserRequestController('ts1', 'user1');
      verify(customProgressDialog.show()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
      verify(customDialogs.errorAlert(
        title: anyNamed('title'),
        description: anyNamed('description'),
      )).called(1);
    });
  });

  group('registerTripSharedController', () {
    test('register trip shared on success', () async {
      when(mockSharedService.registerTripSharedService(
        vehicleId: anyNamed('vehicleId'),
        kilometres: anyNamed('kilometres'),
        tripDuration: anyNamed('tripDuration'),
        currentLatitude: anyNamed('currentLatitude'),
        currentLongitude: anyNamed('currentLongitude'),
        currentAddress: anyNamed('currentAddress'),
        finalLatitude: anyNamed('finalLatitude'),
        finalLongitude: anyNamed('finalLongitude'),
        finalAddress: anyNamed('finalAddress'),
        initialZone: anyNamed('initialZone'),
        finalZone: anyNamed('finalZone'),
        spaceAvailable: anyNamed('spaceAvailable'),
        scheduleDate: anyNamed('scheduleDate'),
      )).thenAnswer((_) async =>
          Response('{"Message": "Trip shared successfully"}', 200));

      final response = await sharedTripController.registerTripSharedController(
          currentAddress: 'Address',
          currentLatitude: 1.0,
          currentLongitude: 2.0,
          finalAddress: 'Final Address',
          finalLatitude: 3.0,
          finalLongitude: 4.0,
          initialZone: tripZone,
          finalZone: tripZone,
          spaceAvailable: 3,
          vehicleId: 'v1',
          kilometres: 10.0,
          tripDuration: 30,
          scheduleDate: [DateTime.now()]);
      expect(response, isTrue);
      verify(customProgressDialog.show()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
    });

    test('register trip shared on failure', () async {
      when(mockSharedService.registerTripSharedService(
        vehicleId: anyNamed('vehicleId'),
        kilometres: anyNamed('kilometres'),
        tripDuration: anyNamed('tripDuration'),
        currentLatitude: anyNamed('currentLatitude'),
        currentLongitude: anyNamed('currentLongitude'),
        currentAddress: anyNamed('currentAddress'),
        finalLatitude: anyNamed('finalLatitude'),
        finalLongitude: anyNamed('finalLongitude'),
        finalAddress: anyNamed('finalAddress'),
        initialZone: anyNamed('initialZone'),
        finalZone: anyNamed('finalZone'),
        spaceAvailable: anyNamed('spaceAvailable'),
        scheduleDate: anyNamed('scheduleDate'),
      )).thenAnswer((_) async =>
          Response('{"Message": "Trip shared successfully"}', 400));

      final response = await sharedTripController.registerTripSharedController(
          currentAddress: 'Address',
          currentLatitude: 1.0,
          currentLongitude: 2.0,
          finalAddress: 'Final Address',
          finalLatitude: 3.0,
          finalLongitude: 4.0,
          initialZone: tripZone,
          finalZone: tripZone,
          spaceAvailable: 3,
          vehicleId: 'v1',
          kilometres: 10.0,
          tripDuration: 30,
          scheduleDate: [DateTime.now()]);
      expect(response, isFalse);
      verify(customProgressDialog.show()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
      verify(customDialogs.errorAlert(
        title: anyNamed('title'),
        description: anyNamed('description'),
      )).called(1);
    });

    test('register trip shared exception handling', () async {
      when(mockSharedService.registerTripSharedService(
        vehicleId: anyNamed('vehicleId'),
        kilometres: anyNamed('kilometres'),
        tripDuration: anyNamed('tripDuration'),
        currentLatitude: anyNamed('currentLatitude'),
        currentLongitude: anyNamed('currentLongitude'),
        currentAddress: anyNamed('currentAddress'),
        finalLatitude: anyNamed('finalLatitude'),
        finalLongitude: anyNamed('finalLongitude'),
        finalAddress: anyNamed('finalAddress'),
        initialZone: anyNamed('initialZone'),
        finalZone: anyNamed('finalZone'),
        spaceAvailable: anyNamed('spaceAvailable'),
        scheduleDate: anyNamed('scheduleDate'),
      )).thenThrow(Exception('Network error'));

      final response = await sharedTripController.registerTripSharedController(
          currentAddress: 'Address',
          currentLatitude: 1.0,
          currentLongitude: 2.0,
          finalAddress: 'Final Address',
          finalLatitude: 3.0,
          finalLongitude: 4.0,
          initialZone: tripZone,
          finalZone: tripZone,
          spaceAvailable: 3,
          vehicleId: 'v1',
          kilometres: 10.0,
          tripDuration: 30,
          scheduleDate: [DateTime.now()]);
      expect(response, isFalse);
      verify(customProgressDialog.show()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
      verify(customDialogs.errorAlert(
        title: anyNamed('title'),
        description: anyNamed('description'),
      )).called(1);
    });
  });

  group('getTripSharedUsersApplicantsController', () {
    test('get trip shared users applicants on success', () async {
      when(mockSharedService.getTripSharedUsersApplicantsService())
          .thenAnswer((_) async => Response(
              jsonEncode({
                'data': [
                  {
                    'tripSharedId': 'ts1',
                    'userId': 'u1',
                    'currentAdress': 'Current Address',
                    'finalAdress': 'Final Address',
                    'telephone': '1234567890',
                    'userName': 'User',
                    'email': 'user@example.com',
                    'state': 'Pending',
                    'meetingPoint': {
                      'latitude': 1.0,
                      'longitude': 2.0,
                      'adress': 'Meeting Point Address'
                    }
                  }
                ]
              }),
              200));

      final result =
          await sharedTripController.getTripSharedUsersApplicantsController();
      expect(result, isA<List<TripsharedUsersApplicants>>());
      expect(result.length, 1);
      expect(result.first.tripSharedId, 'ts1');
      expect(result.first.userName, 'User');
    });

    test('get trip shared users applicants on failure', () async {
      when(mockSharedService.getTripSharedUsersApplicantsService()).thenAnswer(
          (_) async => Response(
              jsonEncode({'message': 'Error fetching applicants'}), 500));

      final result =
          await sharedTripController.getTripSharedUsersApplicantsController();
      expect(result, isEmpty);
      verify(customDialogs.errorAlert(
        title: anyNamed('title'),
        description: anyNamed('description'),
      )).called(1);
    });

    test('get trip shared users applicants exception handling', () async {
      when(mockSharedService.getTripSharedUsersApplicantsService())
          .thenThrow(Exception('Network error'));

      final result =
          await sharedTripController.getTripSharedUsersApplicantsController();
      expect(result, isEmpty);
      verify(customDialogs.errorAlert(
        title: anyNamed('title'),
        description: anyNamed('description'),
      )).called(1);
    });
  });
}
