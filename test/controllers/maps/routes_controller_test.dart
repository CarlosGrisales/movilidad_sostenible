import 'dart:convert';

import 'package:appimotion_plus/config/providers/app_localizations_provider.dart';
import 'package:appimotion_plus/models/maps/emissions_simulation_model.dart';
import 'package:appimotion_plus/models/trips/routes_model.dart';
import 'package:appimotion_plus/services/maps/routes_services.dart';
import 'package:appimotion_plus/ui/widgets/providers/dialgos_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:appimotion_plus/controllers/maps/routes_controller.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:http/http.dart';
import '../../config/routers/app_router_test.dart';
import '../../mocks/config/l10n/app_localizations_mock.dart';
import '../../mocks/ui/widgets/custom_dialogs.dart';
import 'routes_controller_test.mocks.dart';

@GenerateMocks([DetailsRoutesServices])
void main() {
  late InfoDetailRoutesController infoDetailRoutesController;
  late MockDetailsRoutesServices mockDetailsRoutesServices;
  final mockCustomDialogs = CustomDialogsTesting.customDialogsProvider;
  final mockCustomSessionDialogs =
      CustomDialogsTesting.customSessionDialogsProvider;
  late MockAppLocalizations mockAppLocalizations;

  setUp(() {
    mockDetailsRoutesServices = MockDetailsRoutesServices();
    mockAppLocalizations = MockAppLocalizations();

    infoDetailRoutesController = InfoDetailRoutesController(
      mockDetailsRoutesServices,
      mockCustomDialogs,
      mockAppLocalizations,
      mockCustomSessionDialogs,
    );
  });

  tearDown(() {
    reset(mockDetailsRoutesServices);
    reset(mockCustomDialogs);
    reset(mockCustomSessionDialogs);
    reset(mockAppLocalizations);
  });

  test('init provider', () {
    final container = ProviderContainer(
      overrides: [
        customDialogsProvider.overrideWithValue(mockCustomDialogs),
        customSessionDialogsProvider
            .overrideWithValue(mockCustomSessionDialogs),
        appLocalizationsProvider.overrideWithValue(mockAppLocalizations),
      ],
    );
    expect(container.read(infoDetailRoutesControllerProvider),
        isA<InfoDetailRoutesController>());
  });

  group('getDetailRouteInformation', () {
    test('should return Routes object when successful', () async {
      const responseBody = '''
      {
        "statusCode": 200,
        "isSuccess": true,
        "data": {
          "durationMinutes": 15,
          "distanceKilometers": 10.5,
          "startTime": "08:00 AM",
          "endTime": "08:15 AM",
          "fuel": 2.5,
          "nox": 10,
          "pM25": 5,
          "c02": 20,
          "durationMinutesStr": "15 mins",
          "distanceKilometersStr": "10.5 km",
          "startTimeStr": "08:00 AM",
          "endTimeStr": "08:15 AM",
          "fuelStr": "2.5 L",
          "noxStr": "10 g",
          "pM25Str": "5 g",
          "c02Str": "20 g",
          "polyline": "abcd1234"
        }
      }
      ''';

      when(mockDetailsRoutesServices.getDetailRouteService(
        origin: anyNamed('origin'),
        destination: anyNamed('destination'),
        transportType: anyNamed('transportType'),
      )).thenAnswer((_) async => Response(responseBody, 200));

      final result = await infoDetailRoutesController.getDetailRouteInformation(
        origin: const LatLng(37.7749, -122.4194),
        destination: const LatLng(37.7749, -122.4194),
        transportType: 'DRIVE',
        context: MockBuildContext(),
      );

      expect(result, isA<Routes>());
      expect(result?.statusCode, 200);
      expect(result?.isSuccess, true);
      expect(result?.data.durationMinutes, 15);
      expect(result?.data.distanceKilometers, 10.5);
      expect(result?.data.startTime, "08:00 AM");
      expect(result?.data.endTime, "08:15 AM");
      expect(result?.data.fuel, 2.5);
      expect(result?.data.nox, 10);
      expect(result?.data.pM25, 5);
      expect(result?.data.c02, 20);
      expect(result?.data.polyline, "abcd1234");
    });

    test('should return null when response is empty', () async {
      const responseBody = '{}';

      when(mockDetailsRoutesServices.getDetailRouteService(
        origin: anyNamed('origin'),
        destination: anyNamed('destination'),
        transportType: anyNamed('transportType'),
      )).thenAnswer((_) async => Response(responseBody, 200));

      final result = await infoDetailRoutesController.getDetailRouteInformation(
        origin: const LatLng(37.7749, -122.4194),
        destination: const LatLng(37.7749, -122.4194),
        transportType: 'DRIVE',
        context: MockBuildContext(),
      );

      expect(result, isNull);
    });

    test('should handle HTTP errors gracefully', () async {
      when(mockDetailsRoutesServices.getDetailRouteService(
        origin: anyNamed('origin'),
        destination: anyNamed('destination'),
        transportType: anyNamed('transportType'),
      )).thenAnswer((_) async => Response('{"message": "Error"}', 500));

      await infoDetailRoutesController.getDetailRouteInformation(
        origin: const LatLng(37.7749, -122.4194),
        destination: const LatLng(37.7749, -122.4194),
        transportType: 'DRIVE',
        context: MockBuildContext(),
      );

      verify(mockCustomDialogs.errorAlert(
        title: "¡Ups!",
        description: mockAppLocalizations.servererror,
      )).called(1);
    });
  });

  group('getEmissionsController', () {
    test('should return Routes object with emissions data', () async {
      const responseBody = {
        "statusCode": 200,
        "isSuccess": true,
        "data": {
          "dateTimeStart": "2023-10-01",
          "dateTimeEnd": "2023-10-01",
          "tripDuration": 15,
          "points": 100.0,
          "kilometres": 10.0,
          "co2": 20.0,
          "cost": 5.0,
          "fuel": 2.5,
          "pm25": 5.0,
          "nox": 10.0,
          "tripValidated": true
        }
      };

      when(mockDetailsRoutesServices.getEmissionsService(
        kilometers: anyNamed('kilometers'),
        transportType: anyNamed('transportType'),
      )).thenAnswer((_) async => Response(jsonEncode(responseBody), 200));

      final result = await infoDetailRoutesController.getEmissionsController(
          kilometers: 10, transportType: 'DRIVE');
      expect(result, isA<EmissionsSimulation>());
    });

    test('network error', () async {
      when(mockDetailsRoutesServices.getEmissionsService(
        kilometers: anyNamed('kilometers'),
        transportType: anyNamed('transportType'),
      )).thenThrow(Exception('Network error'));

      final result = await infoDetailRoutesController.getEmissionsController(
          kilometers: 10, transportType: 'DRIVE');
      expect(result, isNull);
    });

    test('unauthorized error', () async {
      const responseBody = '{}';
      when(mockDetailsRoutesServices.getEmissionsService(
        kilometers: anyNamed('kilometers'),
        transportType: anyNamed('transportType'),
      )).thenAnswer((_) async => Response(responseBody, 401));

      final result = await infoDetailRoutesController.getEmissionsController(
        kilometers: 10,
        transportType: 'DRIVE',
      );

      expect(result, isNull);
    });
  });
}
