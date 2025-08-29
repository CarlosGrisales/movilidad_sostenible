import 'package:appimotion_plus/models/maps/google_routes_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:appimotion_plus/controllers/maps/google_routes_controller.dart';
import 'package:appimotion_plus/services/maps/google_routes_service.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:http/http.dart';

import 'google_routes_controller_test.mocks.dart';

@GenerateMocks([GoogleRoutesService])
void main() {
  late GoogleRoutesController googleRoutesController;
  late MockGoogleRoutesService mockGoogleRoutesService;

  setUp(() {
    mockGoogleRoutesService = MockGoogleRoutesService();
    googleRoutesController = GoogleRoutesController(mockGoogleRoutesService);
  });

  tearDown(() {
    reset(mockGoogleRoutesService);
  });

  test('init provider', () {
    final container = ProviderContainer();
    expect(container.read(googleRoutesControllerProvider),
        isA<GoogleRoutesController>());
  });

  group('getRouteInfoController', () {
    test('should return a GoogleRoutes object when successful', () async {
      const responseBody = '''
{
  "routes": [
    {
      "legs": [
        {
          "distanceMeters": 10000,
          "duration": "15 mins",
          "staticDuration": "15 mins",
          "polyline": {
            "encodedPolyline": "abcd1234"
          },
          "startLocation": {
            "latLng": {
              "latitude": 37.7749,
              "longitude": -122.4194
            }
          },
          "endLocation": {
            "latLng": {
              "latitude": 37.7749,
              "longitude": -122.4194
            }
          },
          "steps": [
            {
              "distanceMeters": 500,
              "staticDuration": "5 mins",
              "startLocation": {
                "latLng": {
                  "latitude": 37.7749,
                  "longitude": -122.4194
                }
              },
              "endLocation": {
                "latLng": {
                  "latitude": 37.7750,
                  "longitude": -122.4195
                }
              },
              "localizedValues": {
                "distance": {
                  "text": "500 m"
                },
                "staticDuration": {
                  "text": "5 mins"
                }
              },
              "travelMode": "DRIVE"
            }
          ],
          "localizedValues": {
            "distance": {
              "text": "10 km"
            },
            "duration": {
              "text": "15 mins"
            },
            "staticDuration": {
              "text": "15 mins"
            }
          }
        }
      ],
      "distanceMeters": 10000,
      "duration": "15 mins"
    }
  ]
}
''';

      when(mockGoogleRoutesService.getRouteInfoService(
        origin: anyNamed('origin'),
        destination: anyNamed('destination'),
        transportType: anyNamed('transportType'),
      )).thenAnswer((_) async => Response(responseBody, 200));

      final result = await googleRoutesController.getRouteInfoController(
        origin: const LatLng(37.7749, -122.4194),
        destination: const LatLng(37.7749, -122.4194),
        transportType: 'DRIVE',
      );

      expect(result, isA<GoogleRoutes>());
      expect(result?.routes.first.legs.first.distanceMeters, 10000);
      expect(result?.routes.first.legs.first.duration, "15 mins");
      expect(
          result?.routes.first.legs.first.polyline.encodedPolyline, "abcd1234");
      expect(result?.routes.first.legs.first.startLocation.latLng.latitude,
          37.7749);
      expect(result?.routes.first.legs.first.startLocation.latLng.longitude,
          -122.4194);
      expect(
          result?.routes.first.legs.first.endLocation.latLng.latitude, 37.7749);
      expect(result?.routes.first.legs.first.endLocation.latLng.longitude,
          -122.4194);
      expect(result?.routes.first.legs.first.steps.first.distanceMeters, 500);
      expect(result?.routes.first.legs.first.steps.first.travelMode,
          TransportMode.drive);
    });

    test('should return null when response is empty', () async {
      const responseBody = '{}';

      when(mockGoogleRoutesService.getRouteInfoService(
        origin: anyNamed('origin'),
        destination: anyNamed('destination'),
        transportType: anyNamed('transportType'),
      )).thenAnswer((_) async => Response(responseBody, 200));

      final result = await googleRoutesController.getRouteInfoController(
        origin: const LatLng(37.7749, -122.4194),
        destination: const LatLng(37.7749, -122.4194),
        transportType: 'DRIVE',
      );

      expect(result, isNull);
    });

    test('should handle HTTP errors gracefully', () async {
      when(mockGoogleRoutesService.getRouteInfoService(
        origin: anyNamed('origin'),
        destination: anyNamed('destination'),
        transportType: anyNamed('transportType'),
      )).thenAnswer((_) async => Response('{"message": "Error"}', 404));

      final result = await googleRoutesController.getRouteInfoController(
        origin: const LatLng(37.7749, -122.4194),
        destination: const LatLng(37.7749, -122.4194),
        transportType: 'DRIVE',
      );

      expect(result, isNull);
    });

    test('should handle exceptions gracefully', () async {
      when(mockGoogleRoutesService.getRouteInfoService(
        origin: anyNamed('origin'),
        destination: anyNamed('destination'),
        transportType: anyNamed('transportType'),
      )).thenThrow(Exception('Network error'));

      final result = await googleRoutesController.getRouteInfoController(
        origin: const LatLng(37.7749, -122.4194),
        destination: const LatLng(37.7749, -122.4194),
        transportType: 'DRIVE',
      );

      expect(result, isNull);
    });
  });
}
