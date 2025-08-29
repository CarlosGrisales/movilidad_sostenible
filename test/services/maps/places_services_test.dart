import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:appimotion_plus/services/maps/places_services.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;

import '../../init_data.dart';
import 'places_services_test.mocks.dart';

@GenerateMocks([http.Client])
void main() {
  late PlacesApiService placesApiService;
  final mockHttpClient = MockClient();

  setUpAll(() {
    TestWidgetsFlutterBinding.ensureInitialized();
    iniDataTest();
  });

  setUp(() {
    placesApiService = PlacesApiService(httpClient: mockHttpClient);
  });

  tearDown(() {
    reset(mockHttpClient);
  });

  test('instance creation', () {
    expect(PlacesApiService(), isA<PlacesApiService>());
  });

  group('placeSuggestionService', () {
    test('should return a successful response', () async {
      const responseBody =
          '{"suggestions": [{"placePrediction": {"placeId": "1", "text": "Place 1"}}]}';

      // Configura el mock para simular una respuesta exitosa
      when(mockHttpClient.post(
        any,
        headers: anyNamed('headers'),
        body: anyNamed('body'),
      )).thenAnswer((_) async => http.Response(responseBody, 200));

      // Ejecuta el método
      final response = await placesApiService.placeSuggestionService(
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

      // Verifica la respuesta
      expect(response.statusCode, 200);
      expect(
          jsonDecode(response.body)['suggestions'][0]['placePrediction']
              ['text'],
          'Place 1');

      // Verifica que el método fue llamado
      verify(mockHttpClient.post(
        any,
        headers: anyNamed('headers'),
        body: anyNamed('body'),
      )).called(1);
    });

    test('should throw an exception on network error', () async {
      // Configura el mock para lanzar una excepción
      when(mockHttpClient.post(
        any,
        headers: anyNamed('headers'),
        body: anyNamed('body'),
      )).thenThrow(Exception('Network error'));

      // Verifica que se lance una excepción
      expect(
        () async => await placesApiService.placeSuggestionService(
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
        ),
        throwsA(isA<Exception>()),
      );

      // Verifica que el método fue llamado
      verify(mockHttpClient.post(
        any,
        headers: anyNamed('headers'),
        body: anyNamed('body'),
      )).called(1);
    });
  });

  group('getPlaceDetailsService', () {
    test('should return a successful response', () async {
      const responseBody =
          '{"id": "1", "displayName": "Place 1", "formattedAddress": "123 Main St"}';

      // Configura el mock para simular una respuesta exitosa
      when(mockHttpClient.get(
        any,
        headers: anyNamed('headers'),
      )).thenAnswer((_) async => http.Response(responseBody, 200));

      // Ejecuta el método
      final response = await placesApiService.getPlaceDetailsService(
        placeId: '1',
      );

      // Verifica la respuesta
      expect(response.statusCode, 200);
      expect(jsonDecode(response.body)['displayName'], 'Place 1');
      expect(jsonDecode(response.body)['formattedAddress'], '123 Main St');

      // Verifica que el método fue llamado
      verify(mockHttpClient.get(
        any,
        headers: anyNamed('headers'),
      )).called(1);
    });

    test('should throw an exception on network error', () async {
      // Configura el mock para lanzar una excepción
      when(mockHttpClient.get(
        any,
        headers: anyNamed('headers'),
      )).thenThrow(Exception('Network error'));

      // Verifica que se lance una excepción
      expect(
        () async => await placesApiService.getPlaceDetailsService(
          placeId: '1',
        ),
        throwsA(isA<Exception>()),
      );

      // Verifica que el método fue llamado
      verify(mockHttpClient.get(
        any,
        headers: anyNamed('headers'),
      )).called(1);
    });
  });
}
