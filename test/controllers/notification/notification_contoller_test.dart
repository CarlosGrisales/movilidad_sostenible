import 'package:appimotion_plus/config/providers/app_localizations_provider.dart';
import 'package:appimotion_plus/ui/widgets/providers/dialgos_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:appimotion_plus/controllers/notification/notification_contoller.dart';
import 'package:appimotion_plus/models/notification/notification_model.dart';
import 'package:appimotion_plus/models/notification/pending_carpooling_trips.dart';
import 'package:appimotion_plus/models/trips/trip_details.dart';
import 'package:appimotion_plus/services/notification/notification_service.dart';
import 'package:appimotion_plus/services/routes/trip_shared_service.dart';
import 'package:http/http.dart';

import '../../config/routers/app_router_test.dart';
import '../../mocks/config/l10n/app_localizations_mock.dart';
import '../../mocks/ui/widgets/custom_dialogs.dart';
import 'notification_contoller_test.mocks.dart';

@GenerateMocks([NotificationService, SharedService])
void main() {
  late NotificationsController notificationsController;
  late MockNotificationService mockNotificationService;
  late MockSharedService mockSharedService;
  final mockCustomDialogs = CustomDialogsTesting.customDialogsProvider;
  final mockCustomSessionDialogs =
      CustomDialogsTesting.customSessionDialogsProvider;
  late MockAppLocalizations mockAppLocalizations;

  setUp(() {
    mockNotificationService = MockNotificationService();
    mockSharedService = MockSharedService();

    mockAppLocalizations = MockAppLocalizations();

    notificationsController = NotificationsController(
      mockNotificationService,
      mockSharedService,
      mockCustomDialogs,
      mockAppLocalizations,
      mockCustomSessionDialogs,
    );
  });

  tearDown(() {
    reset(mockNotificationService);
    reset(mockSharedService);
    reset(mockCustomDialogs);
    reset(mockCustomSessionDialogs);
    reset(mockAppLocalizations);
  });

  test('init provider', () {
    final container = ProviderContainer(overrides: [
      customDialogsProvider.overrideWithValue(mockCustomDialogs),
      customSessionDialogsProvider.overrideWithValue(mockCustomSessionDialogs),
      appLocalizationsProvider.overrideWithValue(mockAppLocalizations),
    ]);

    expect(container.read(notificationsControllerProvider),
        isA<NotificationsController>());
  });

  group('fetchNotifications', () {
    test('should return a list of NotificationData when successful', () async {
      const responseBody = '''
      {
        "statusCode": 200,
        "isSuccess": true,
        "data": [
          {
            "id": "1",
            "detail": {
              "type": 1,
              "typeNotification": "Type 1"
            },
            "header": {
              "title": "Notification 1",
              "subtitle": "Subtitle 1"
            },
            "body": {
              "content": "Content 1"
            },
            "recipients": {
              "userId": "user1",
              "email": "user1@example.com",
              "readStatus": "unread"
            },
            "statusNotification": "active",
            "data": {
              "key": "value"
            },
            "additionalData": "2023-01-01"
          },
          {
            "id": "2",
            "detail": {
              "type": 2,
              "typeNotification": "Type 2"
            },
            "header": {
              "title": "Notification 2",
              "subtitle": "Subtitle 2"
            },
            "body": {
              "content": "Content 2"
            },
            "recipients": {
              "userId": "user2",
              "email": "user2@example.com",
              "readStatus": "read"
            },
            "statusNotification": "inactive",
            "data": {
              "key": "value"
            },
            "additionalData": "2023-01-02"
          }
        ]
      }
      ''';

      when(mockNotificationService.getNotificationsOfUser())
          .thenAnswer((_) async => Response(responseBody, 200));

      final result = await notificationsController.fetchNotifications();

      expect(result, isA<List<NotificationData>>());
      expect(result.length, 2);
      expect(result.first.id, '1');
      expect(result.first.detail?.type, 1);
      expect(result.first.header?.title, 'Notification 1');
      expect(result.first.body?.content, 'Content 1');
      expect(result.first.recipients?.userId, 'user1');
      expect(result.first.statusNotification, 'active');
      expect(result.first.sendDate, '2023-01-01');
    });

    test('should return an empty list when response is empty', () async {
      const responseBody = '{"statusCode": 200, "isSuccess": true, "data": []}';

      when(mockNotificationService.getNotificationsOfUser())
          .thenAnswer((_) async => Response(responseBody, 200));

      final result = await notificationsController.fetchNotifications();

      expect(result, isEmpty);
    });

    test('network error', () async {
      when(mockNotificationService.getNotificationsOfUser())
          .thenThrow(Exception('Network error'));

      final response = await notificationsController.fetchNotifications();
      expect(response, isEmpty);
    });

    test('should handle HTTP errors gracefully', () async {
      when(mockNotificationService.getNotificationsOfUser())
          .thenAnswer((_) async => Response('{"message": "Error"}', 500));

      await notificationsController.fetchNotifications();

      verify(mockCustomDialogs.errorAlert(
        title: "¡Ups!",
        description: mockAppLocalizations.servererror,
      )).called(1);
    });
  });

  group('getTripSharedId', () {
    test('should return tripSharedId when successful', () async {
      const responseBody = '''
      {
        "data": [
          {
            "data": {
              "tripSharedId": "12345"
            }
          }
        ]
      }
      ''';

      when(mockNotificationService.getTripSharedId())
          .thenAnswer((_) async => Response(responseBody, 200));

      final result = await notificationsController.getTripSharedId();

      expect(result, '12345');
    });

    test('should return empty string when response is empty', () async {
      const responseBody = '{"data": []}';

      when(mockNotificationService.getTripSharedId())
          .thenAnswer((_) async => Response(responseBody, 200));

      final result = await notificationsController.getTripSharedId();

      expect(result, '');
    });

    test('should handle HTTP errors gracefully', () async {
      when(mockNotificationService.getTripSharedId())
          .thenAnswer((_) async => Response('{"message": "Error"}', 401));

      final result = await notificationsController.getTripSharedId();

      expect(result, '');
      verify(mockCustomSessionDialogs.showSessionExpiredDialog()).called(1);
    });

    test('network error', () async {
      when(mockNotificationService.getTripSharedId())
          .thenThrow(Exception('Network error'));

      final result = await notificationsController.getTripSharedId();

      expect(result, '');
      verify(mockCustomDialogs.errorAlert(
        title: "¡Ups!",
        description: anyNamed('description'),
      )).called(1);
    });
  });

  group('getAllTripDetails', () {
    test('should return a list of TripDetails when successful', () async {
      const responseBody = '''
    {
      "data": [
        {
          "tripSharedId": "1",
          "userName": "User 1",
          "phoneNumber": "123456789",
          "dateTimeStart": "2023-01-01T08:00:00",
          "tripStarted": true,
          "points": 10.5,
          "vehicle": {
            "vehicleTypeId": "1",
            "brand": "Toyota",
            "color": "Red",
            "plate": "ABC123",
            "typeVehicle": "Car"
          },
          "meetingPoint": {
            "latitude": 37.7749,
            "longitude": -122.4194,
            "adress": "Meeting Point Address"
          },
          "currentTripLocation": {
            "latitude": 37.7749,
            "longitude": -122.4194,
            "adress": "Current Location Address"
          },
          "finalTripLocation": {
            "latitude": 37.7750,
            "longitude": -122.4195,
            "adress": "Final Location Address"
          }
        },
        {
          "tripSharedId": "2",
          "userName": "User 2",
          "phoneNumber": "987654321",
          "dateTimeStart": "2023-01-02T08:00:00",
          "tripStarted": false,
          "points": 20.0,
          "vehicle": {
            "vehicleTypeId": "2",
            "brand": "Honda",
            "color": "Blue",
            "plate": "XYZ789",
            "typeVehicle": "Car"
          },
          "meetingPoint": {
            "latitude": 37.7750,
            "longitude": -122.4195,
            "adress": "Meeting Point Address 2"
          },
          "currentTripLocation": {
            "latitude": 37.7750,
            "longitude": -122.4195,
            "adress": "Current Location Address 2"
          },
          "finalTripLocation": {
            "latitude": 37.7751,
            "longitude": -122.4196,
            "adress": "Final Location Address 2"
          }
        }
      ]
    }
    ''';

      when(mockSharedService.getTripDetailsService())
          .thenAnswer((_) async => Response(responseBody, 200));

      final result = await notificationsController.getAllTripDetails();

      expect(result, isA<List<TripDetails>>());
      expect(result.length, 2);

      // Verifica el primer elemento
      final firstTrip = result.first;
      expect(firstTrip.tripDetailsSharedId, '1');
      expect(firstTrip.userName, 'User 1');
      expect(firstTrip.phoneNumber, '123456789');
      expect(firstTrip.dateTimeStart, '2023-01-01T08:00:00');
      expect(firstTrip.tripDetailsStarted, true);
      expect(firstTrip.points, 10.5);
      expect(firstTrip.vehicle.vehicleTypeId, '1');
      expect(firstTrip.vehicle.brand, 'Toyota');
      expect(firstTrip.vehicle.color, 'Red');
      expect(firstTrip.vehicle.plate, 'ABC123');
      expect(firstTrip.vehicle.typeVehicle, 'Car');
      expect(firstTrip.meetingPoint.latitude, 37.7749);
      expect(firstTrip.meetingPoint.longitude, -122.4194);
      expect(firstTrip.meetingPoint.address, 'Meeting Point Address');
      expect(firstTrip.currentDetailsLocation.latitude, 37.7749);
      expect(firstTrip.currentDetailsLocation.longitude, -122.4194);
      expect(
          firstTrip.currentDetailsLocation.address, 'Current Location Address');
      expect(firstTrip.finalDetailsLocation.latitude, 37.7750);
      expect(firstTrip.finalDetailsLocation.longitude, -122.4195);
      expect(firstTrip.finalDetailsLocation.address, 'Final Location Address');

      // Verifica el segundo elemento
      final secondTrip = result[1];
      expect(secondTrip.tripDetailsSharedId, '2');
      expect(secondTrip.userName, 'User 2');
      expect(secondTrip.phoneNumber, '987654321');
      expect(secondTrip.dateTimeStart, '2023-01-02T08:00:00');
      expect(secondTrip.tripDetailsStarted, false);
      expect(secondTrip.points, 20.0);
      expect(secondTrip.vehicle.vehicleTypeId, '2');
      expect(secondTrip.vehicle.brand, 'Honda');
      expect(secondTrip.vehicle.color, 'Blue');
      expect(secondTrip.vehicle.plate, 'XYZ789');
      expect(secondTrip.vehicle.typeVehicle, 'Car');
      expect(secondTrip.meetingPoint.latitude, 37.7750);
      expect(secondTrip.meetingPoint.longitude, -122.4195);
      expect(secondTrip.meetingPoint.address, 'Meeting Point Address 2');
      expect(secondTrip.currentDetailsLocation.latitude, 37.7750);
      expect(secondTrip.currentDetailsLocation.longitude, -122.4195);
      expect(secondTrip.currentDetailsLocation.address,
          'Current Location Address 2');
      expect(secondTrip.finalDetailsLocation.latitude, 37.7751);
      expect(secondTrip.finalDetailsLocation.longitude, -122.4196);
      expect(
          secondTrip.finalDetailsLocation.address, 'Final Location Address 2');
    });

    test('should return an empty list when response is empty', () async {
      const responseBody = '{"data": []}';

      when(mockSharedService.getTripDetailsService())
          .thenAnswer((_) async => Response(responseBody, 200));

      final result = await notificationsController.getAllTripDetails();

      expect(result, isEmpty);
    });

    test('should handle HTTP errors gracefully', () async {
      when(mockSharedService.getTripDetailsService())
          .thenAnswer((_) async => Response('{"message": "Error"}', 500));

      await notificationsController.getAllTripDetails();

      verify(mockCustomDialogs.errorAlert(
        title: "¡Ups!",
        description: mockAppLocalizations.servererror,
      )).called(1);
    });

    test('network error', () async {
      when(mockSharedService.getTripDetailsService())
          .thenThrow(Exception('Network error'));

      final response = await notificationsController.getAllTripDetails();
      expect(response, isEmpty);
      verify(mockCustomDialogs.errorAlert(
              title: "¡Ups!",
              description: mockAppLocalizations.somethingWentWrong))
          .called(1);
    });
  });
  group('getAllTripsPending', () {
    test('should return a list of Datum when successful', () async {
      const responseBody = '''
    {
      "data": [
        {
          "tripSharedId": "1",
          "userName": "User 1",
          "currentTripLocation": {
            "latitude": 37.7749,
            "longitude": -122.4194,
            "adress": "Current Location Address"
          },
          "finalTripLocation": {
            "latitude": 37.7750,
            "longitude": -122.4195,
            "adress": "Final Location Address"
          },
          "departureTime": "08:00 AM",
          "scheduledDate": "2023-01-01",
          "availableSpaces": 3,
          "vehicleTypeId": "1",
          "transportationName": "Car",
          "canStart": true,
          "usersApplicants": []
        },
        {
          "tripSharedId": "2",
          "userName": "User 2",
          "currentTripLocation": {
            "latitude": 37.7750,
            "longitude": -122.4195,
            "adress": "Current Location Address 2"
          },
          "finalTripLocation": {
            "latitude": 37.7751,
            "longitude": -122.4196,
            "adress": "Final Location Address 2"
          },
          "departureTime": "09:00 AM",
          "scheduledDate": "2023-01-02",
          "availableSpaces": 2,
          "vehicleTypeId": "2",
          "transportationName": "Bike",
          "canStart": false,
          "usersApplicants": []
        }
      ]
    }
    ''';

      when(mockSharedService.getAllTripsPendingService())
          .thenAnswer((_) async => Response(responseBody, 200));

      final result = await notificationsController.getAllTripsPending(
        context: MockBuildContext(),
      );

      expect(result, isA<List<Datum>>());
      expect(result.length, 2);

      // Verifica el primer elemento
      final firstTrip = result.first;
      expect(firstTrip.tripSharedId, '1');
      expect(firstTrip.userName, 'User 1');
      expect(firstTrip.currentTripLocation.latitude, 37.7749);
      expect(firstTrip.currentTripLocation.longitude, -122.4194);
      expect(firstTrip.currentTripLocation.adress, 'Current Location Address');
      expect(firstTrip.finalTripLocation.latitude, 37.7750);
      expect(firstTrip.finalTripLocation.longitude, -122.4195);
      expect(firstTrip.finalTripLocation.adress, 'Final Location Address');
      expect(firstTrip.departureTime, '08:00 AM');
      expect(firstTrip.scheduledDate, '2023-01-01');
      expect(firstTrip.availableSpaces, 3);
      expect(firstTrip.vehicleTypeId, '1');
      expect(firstTrip.transportationName, 'Car');
      expect(firstTrip.canStart, true);
      expect(firstTrip.usersApplicants, isEmpty);

      // Verifica el segundo elemento
      final secondTrip = result[1];
      expect(secondTrip.tripSharedId, '2');
      expect(secondTrip.userName, 'User 2');
      expect(secondTrip.currentTripLocation.latitude, 37.7750);
      expect(secondTrip.currentTripLocation.longitude, -122.4195);
      expect(
          secondTrip.currentTripLocation.adress, 'Current Location Address 2');
      expect(secondTrip.finalTripLocation.latitude, 37.7751);
      expect(secondTrip.finalTripLocation.longitude, -122.4196);
      expect(secondTrip.finalTripLocation.adress, 'Final Location Address 2');
      expect(secondTrip.departureTime, '09:00 AM');
      expect(secondTrip.scheduledDate, '2023-01-02');
      expect(secondTrip.availableSpaces, 2);
      expect(secondTrip.vehicleTypeId, '2');
      expect(secondTrip.transportationName, 'Bike');
      expect(secondTrip.canStart, false);
      expect(secondTrip.usersApplicants, isEmpty);
    });

    test('should return an empty list when response is empty', () async {
      const responseBody = '{"data": []}';

      when(mockSharedService.getAllTripsPendingService())
          .thenAnswer((_) async => Response(responseBody, 200));

      final result = await notificationsController.getAllTripsPending(
        context: MockBuildContext(),
      );

      expect(result, isEmpty);
    });

    test('should handle HTTP errors gracefully', () async {
      when(mockSharedService.getAllTripsPendingService())
          .thenAnswer((_) async => Response('{"message": "Error"}', 500));

      await notificationsController.getAllTripsPending(
        context: MockBuildContext(),
      );

      verify(mockCustomDialogs.errorAlert(
        title: "¡Ups!",
        description: mockAppLocalizations.servererror,
      )).called(1);
    });

    test('network error', () async {
      when(mockSharedService.getAllTripsPendingService())
          .thenThrow(Exception('Network error'));

      await notificationsController.getAllTripsPending(
        context: MockBuildContext(),
      );

      verify(mockCustomDialogs.errorAlert(
              title: "¡Ups!",
              description: mockAppLocalizations.somethingWentWrong))
          .called(1);
    });
  });
}
