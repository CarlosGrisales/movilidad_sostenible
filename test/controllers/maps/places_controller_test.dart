import 'package:appimotion_plus/models/trips/autocomplete_place_model.dart';
import 'package:appimotion_plus/services/maps/places_services.dart';
import 'package:appimotion_plus/ui/widgets/providers/dialgos_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:appimotion_plus/controllers/maps/places_controller.dart';
import 'package:appimotion_plus/models/trips/details_place_model.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart';
import '../../mocks/ui/widgets/custom_dialogs.dart';
import 'places_controller_test.mocks.dart';

@GenerateMocks([PlacesApiService])
void main() {
  late PlacesApiController placesApiController;
  late MockPlacesApiService mockPlacesApiService;
  final mockCustomProgressDialog =
      CustomDialogsTesting.customProgressDialogProvider;

  setUp(() {
    mockPlacesApiService = MockPlacesApiService();

    placesApiController = PlacesApiController(
      mockPlacesApiService,
      mockCustomProgressDialog,
    );
  });

  tearDown(() {
    reset(mockPlacesApiService);
    reset(mockCustomProgressDialog);
  });

  test('init provider', () {
    final container = ProviderContainer(
      overrides: [
        customProgressDialogProvider
            .overrideWithValue(mockCustomProgressDialog),
      ],
    );
    expect(container.read(googleRoutesControllerProvider),
        isA<PlacesApiController>());
  });

  group('placeSuggestionController', () {
    test('should return a list of GooglePrediction when successful', () async {
      const responseBody = '''
      {
        "suggestions": [
          {
            "placePrediction": {
              "placeId": "1",
              "text": {
                "text": "Full Text 1"
              },
              "structuredFormat": {
                "mainText": {
                  "text": "Main Text 1"
                },
                "secondaryText": {
                  "text": "Secondary Text 1"
                }
              }
            }
          },
          {
            "placePrediction": {
              "placeId": "2",
              "text": {
                "text": "Full Text 2"
              },
              "structuredFormat": {
                "mainText": {
                  "text": "Main Text 2"
                },
                "secondaryText": {
                  "text": "Secondary Text 2"
                }
              }
            }
          }
        ]
      }
      ''';

      when(mockPlacesApiService.placeSuggestionService(
        input: anyNamed('input'),
        contryCode: anyNamed('contryCode'),
        position: anyNamed('position'),
      )).thenAnswer((_) async => Response(responseBody, 200));

      final result = await placesApiController.placeSuggestionController(
        input: 'test',
        contryCode: 'US',
        position: Position(
          latitude: 37.7749,
          longitude: -122.4194,
          timestamp: DateTime.now(),
          accuracy: 1.0,
          altitude: 1.0,
          heading: 1.0,
          speed: 1.0,
          speedAccuracy: 1.0,
          altitudeAccuracy: 0.0,
          headingAccuracy: 0.0,
        ),
      );

      expect(result, isA<List<GooglePrediction>>());
      expect(result.length, 2);
      expect(result.first.placeId, '1');
      expect(result.first.fullText, 'Full Text 1');
      expect(result.first.mainText, 'Main Text 1');
      expect(result.first.secondaryText, 'Secondary Text 1');
    });

    test('should return a list of GooglePrediction when suggestions is null',
        () async {
      const responseBody = '''
      {
        "suggestions": null
      }
      ''';

      when(mockPlacesApiService.placeSuggestionService(
        input: anyNamed('input'),
        contryCode: anyNamed('contryCode'),
        position: anyNamed('position'),
      )).thenAnswer((_) async => Response(responseBody, 200));

      final result = await placesApiController.placeSuggestionController(
        input: 'test',
        contryCode: 'US',
        position: Position(
          latitude: 37.7749,
          longitude: -122.4194,
          timestamp: DateTime.now(),
          accuracy: 1.0,
          altitude: 1.0,
          heading: 1.0,
          speed: 1.0,
          speedAccuracy: 1.0,
          altitudeAccuracy: 0.0,
          headingAccuracy: 0.0,
        ),
      );

      expect(result, isA<List<GooglePrediction>>());
      expect(result, isEmpty);
    });

    test('should return a list of GooglePrediction when status code -1',
        () async {
      const responseBody = '''
      {
        "suggestions": null
      }
      ''';

      when(mockPlacesApiService.placeSuggestionService(
        input: anyNamed('input'),
        contryCode: anyNamed('contryCode'),
        position: anyNamed('position'),
      )).thenAnswer((_) async => Response(responseBody, -1));

      final result = await placesApiController.placeSuggestionController(
        input: 'test',
        contryCode: 'US',
        position: Position(
          latitude: 37.7749,
          longitude: -122.4194,
          timestamp: DateTime.now(),
          accuracy: 1.0,
          altitude: 1.0,
          heading: 1.0,
          speed: 1.0,
          speedAccuracy: 1.0,
          altitudeAccuracy: 0.0,
          headingAccuracy: 0.0,
        ),
      );

      expect(result, isA<List<GooglePrediction>>());
      expect(result, isEmpty);
    });

    test('should return a list of GooglePrediction when status code -1',
        () async {
      const responseBody = '''
      {
        "suggestions": null
      }
      ''';

      when(mockPlacesApiService.placeSuggestionService(
        input: anyNamed('input'),
        contryCode: anyNamed('contryCode'),
        position: anyNamed('position'),
      )).thenAnswer((_) async => Response(responseBody, 401));

      final result = await placesApiController.placeSuggestionController(
        input: 'test',
        contryCode: 'US',
        position: Position(
          latitude: 37.7749,
          longitude: -122.4194,
          timestamp: DateTime.now(),
          accuracy: 1.0,
          altitude: 1.0,
          heading: 1.0,
          speed: 1.0,
          speedAccuracy: 1.0,
          altitudeAccuracy: 0.0,
          headingAccuracy: 0.0,
        ),
      );

      expect(result, isA<List<GooglePrediction>>());
      expect(result, isEmpty);
    });

    test('should return an empty list when response is empty', () async {
      const responseBody = '{"suggestions": []}';

      when(mockPlacesApiService.placeSuggestionService(
        input: anyNamed('input'),
        contryCode: anyNamed('contryCode'),
        position: anyNamed('position'),
      )).thenAnswer((_) async => Response(responseBody, 200));

      final result = await placesApiController.placeSuggestionController(
        input: 'test',
        contryCode: 'US',
        position: Position(
          latitude: 37.7749,
          longitude: -122.4194,
          timestamp: DateTime.now(),
          accuracy: 1.0,
          altitude: 1.0,
          heading: 1.0,
          speed: 1.0,
          speedAccuracy: 1.0,
          altitudeAccuracy: 0.0,
          headingAccuracy: 0.0,
        ),
      );

      expect(result, isEmpty);
    });

    test('should handle exceptions gracefully', () async {
      when(mockPlacesApiService.placeSuggestionService(
        input: anyNamed('input'),
        contryCode: anyNamed('contryCode'),
        position: anyNamed('position'),
      )).thenThrow(Exception('Network error'));

      final result = await placesApiController.placeSuggestionController(
        input: 'test',
        contryCode: 'US',
        position: Position(
          latitude: 37.7749,
          longitude: -122.4194,
          timestamp: DateTime.now(),
          accuracy: 1.0,
          altitude: 1.0,
          heading: 1.0,
          speed: 1.0,
          speedAccuracy: 1.0,
          altitudeAccuracy: 0.0,
          headingAccuracy: 0.0,
        ),
      );

      expect(result, isEmpty);
    });
  });

  group('placeDetailsController', () {
    test('should return GooglePlaceDetails when successful', () async {
      const responseBody = '''
    {
      "id": "1",
      "formattedAddress": "123 Main St",
      "location": {
        "latitude": 37.7749,
        "longitude": -122.4194
      },
      "displayName": {
        "text": "Main Text",
        "languageCode": "Secondary Text"
      }
    }
    ''';

      when(mockPlacesApiService.getPlaceDetailsService(
        placeId: anyNamed('placeId'),
      )).thenAnswer((_) async => Response(responseBody, 200));

      final result = await placesApiController.placeDetailsController(
        placeId: '1',
      );

      expect(result, isA<GooglePlaceDetails>());
      expect(result?.id, '1');
      expect(result?.formattedAddress, '123 Main St');
      expect(result?.location.latitude, 37.7749);
      expect(result?.location.longitude, -122.4194);
      expect(result?.displayName.text, 'Main Text');
      expect(result?.displayName.languageCode, 'Secondary Text');
    });

    test('should return null when response is empty', () async {
      const responseBody = '{}';

      when(mockPlacesApiService.getPlaceDetailsService(
        placeId: anyNamed('placeId'),
      )).thenAnswer((_) async => Response(responseBody, 200));

      final result = await placesApiController.placeDetailsController(
        placeId: '1',
      );

      expect(result, isNull);
    });

    test('should return null when response status is 401', () async {
      const responseBody = '{}';

      when(mockPlacesApiService.getPlaceDetailsService(
        placeId: anyNamed('placeId'),
      )).thenAnswer((_) async => Response(responseBody, 401));

      final result = await placesApiController.placeDetailsController(
        placeId: '1',
      );

      expect(result, isNull);
    });

    test('should return null when response status is -1', () async {
      const responseBody = '{}';

      when(mockPlacesApiService.getPlaceDetailsService(
        placeId: anyNamed('placeId'),
      )).thenAnswer((_) async => Response(responseBody, -1));

      final result = await placesApiController.placeDetailsController(
        placeId: '1',
      );

      expect(result, isNull);
    });

    test('should handle exceptions gracefully', () async {
      when(mockPlacesApiService.getPlaceDetailsService(
        placeId: anyNamed('placeId'),
      )).thenThrow(Exception('Network error'));

      final result = await placesApiController.placeDetailsController(
        placeId: '1',
      );

      expect(result, isNull);
    });
  });
}
