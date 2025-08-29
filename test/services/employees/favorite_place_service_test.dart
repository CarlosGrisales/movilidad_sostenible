import 'package:appimotion_plus/models/trips/favorite_place_model.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:http/http.dart' as http;
import 'package:appimotion_plus/services/employes/favorite_place_service.dart';

import '../../init_data.dart';

import 'favorite_place_service_test.mocks.dart';

@GenerateMocks([http.Client])
void main() {
  final mockClient = MockClient();
  late FavoritePlaceService favoritePlaceService;
  setUpAll(() {
    TestWidgetsFlutterBinding.ensureInitialized();
    iniDataTest();
  });

  setUp(() {
    favoritePlaceService = FavoritePlaceService(httpClient: mockClient);
  });

  tearDown(() {
    reset(mockClient);
  });

  test('instance creation', () {
    expect(FavoritePlaceService(), isA<FavoritePlaceService>());
  });

  group('addFavoritePlaceService', () {
    final data = FavoritePlaceModel(
      id: 'place123',
      addressDestination: '123 Main St',
      latitude: 37.7749,
      longitude: -122.4194,
      namePlace: 'Golden Gate Park',
    );
    test('returns response on success', () async {
      final mockResponse = http.Response('{"success":true}', 200);

      when(mockClient.post(
        any,
        headers: anyNamed('headers'),
        body: anyNamed('body'),
      )).thenAnswer((_) async => mockResponse);

      final response = await favoritePlaceService.addFavoritePlaceService(data);

      expect(response.statusCode, 200);
      expect(response.body, contains('success'));
    });

    test('throws Exception on error', () async {
      when(mockClient.post(
        any,
        headers: anyNamed('headers'),
        body: anyNamed('body'),
      )).thenThrow(Exception('Network error'));

      expect(
        () async => await favoritePlaceService.addFavoritePlaceService(data),
        throwsA(isA<Exception>()),
      );
    });
  });

  group('updateFavoritePlaceService', () {
    test('returns response on success', () async {
      final mockResponse = http.Response('{"success":true}', 200);

      when(mockClient.put(
        any,
        headers: anyNamed('headers'),
        body: anyNamed('body'),
      )).thenAnswer((_) async => mockResponse);

      final response = await favoritePlaceService.updateFavoritePlaceService(
          'place123', 'New Name Place');
      expect(response.statusCode, 200);
      expect(response.body, contains('success'));
    });

    test('throws Exception on error', () async {
      when(mockClient.put(
        any,
        headers: anyNamed('headers'),
        body: anyNamed('body'),
      )).thenThrow(Exception('Network error'));

      expect(
        () async => await favoritePlaceService.updateFavoritePlaceService(
            'place123', 'New Name Place'),
        throwsA(isA<Exception>()),
      );
    });
  });

  group('deleteFavoritePlaceService', () {
    test('returns response on success', () async {
      final mockResponse = http.Response('{"success":true}', 200);

      when(mockClient.delete(
        any,
        headers: anyNamed('headers'),
      )).thenAnswer((_) async => mockResponse);

      final response =
          await favoritePlaceService.deleteFavoritePlaceService('place123');
      expect(response.statusCode, 200);
      expect(response.body, contains('success'));
    });

    test('throws Exception on error', () async {
      when(mockClient.delete(
        any,
        headers: anyNamed('headers'),
      )).thenThrow(Exception('Network error'));

      expect(
        () async =>
            await favoritePlaceService.deleteFavoritePlaceService('place123'),
        throwsA(isA<Exception>()),
      );
    });
  });

  group('getFavoritePlaceService', () {
    test('returns response on success', () async {
      final mockResponse = http.Response(
          '[{"id":"place123","addressDestination":"123 Main St","latitude":37.7749,"longitude":-122.4194,"namePlace":"Golden Gate Park"}]',
          200);

      when(mockClient.get(
        any,
        headers: anyNamed('headers'),
      )).thenAnswer((_) async => mockResponse);

      final response = await favoritePlaceService.getFavoritePlaceService();
      expect(response.statusCode, 200);
      expect(response.body, contains('Golden Gate Park'));
    });

    test('throws Exception on error', () async {
      when(mockClient.get(
        any,
        headers: anyNamed('headers'),
      )).thenThrow(Exception('Network error'));

      expect(
        () async => await favoritePlaceService.getFavoritePlaceService(),
        throwsA(isA<Exception>()),
      );
    });
  });
}
