import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:appimotion_plus/services/manegement/headquarter_services.dart';
import 'package:http/http.dart' as http;

import '../../init_data.dart';
import 'headquarter_services_test.mocks.dart';

@GenerateMocks([http.Client])
void main() {
  late HeadquarterServices headquarterServices;
  final mockHttpClient = MockClient();

  setUpAll(() {
    TestWidgetsFlutterBinding.ensureInitialized();
    iniDataTest();
  });

  setUp(() {
    headquarterServices = HeadquarterServices(httpClient: mockHttpClient);
  });

  tearDown(() {
    reset(mockHttpClient);
  });

  test('instance creation', () {
    expect(HeadquarterServices(), isA<HeadquarterServices>());
  });

  group('headquarterGetService', () {
    test('should return a successful response', () async {
      const responseBody = '{"data": [{"id": "1", "name": "Headquarter 1"}]}';

      when(mockHttpClient.get(
        any, // Argumento posicional (URL)
        headers: anyNamed('headers'), // Argumento nombrado (headers)
      )).thenAnswer((_) async => http.Response(responseBody, 200));

      final response = await headquarterServices.headquarterGetService(
        clientId: '123',
      );

      expect(response.statusCode, 200);
      expect(jsonDecode(response.body)['data'][0]['name'], 'Headquarter 1');
      verify(mockHttpClient.get(
        any,
        headers: anyNamed('headers'),
      )).called(1);
    });

    test('should throw an exception on network error', () async {
      when(mockHttpClient.get(
        any,
        headers: anyNamed('headers'),
      )).thenThrow(Exception('Network error'));

      expect(
        () async => await headquarterServices.headquarterGetService(
          clientId: '123',
        ),
        throwsException,
      );
      verify(mockHttpClient.get(
        any,
        headers: anyNamed('headers'),
      )).called(1);
    });
  });

  group('headquarterZoneService', () {
    test('should return a successful response', () async {
      const responseBody = '{"data": [{"id": "1", "name": "Zone 1"}]}';

      when(mockHttpClient.get(
        any,
        headers: anyNamed('headers'),
      )).thenAnswer((_) async => http.Response(responseBody, 200));

      final response = await headquarterServices.headquarterZoneService(
        headquarterId: '456',
      );

      expect(response.statusCode, 200);
      expect(jsonDecode(response.body)['data'][0]['name'], 'Zone 1');
      verify(mockHttpClient.get(
        any,
        headers: anyNamed('headers'),
      )).called(1);
    });

    test('should throw an exception on network error', () async {
      when(mockHttpClient.get(
        any,
        headers: anyNamed('headers'),
      )).thenThrow(Exception('Network error'));

      expect(
        () async => await headquarterServices.headquarterZoneService(
          headquarterId: '456',
        ),
        throwsException,
      );
      verify(mockHttpClient.get(
        any,
        headers: anyNamed('headers'),
      )).called(1);
    });
  });

  group('headquarterAreaService', () {
    test('should return a successful response', () async {
      const responseBody = '{"data": [{"id": "1", "name": "Area 1"}]}';

      when(mockHttpClient.get(
        any,
        headers: anyNamed('headers'),
      )).thenAnswer((_) async => http.Response(responseBody, 200));

      final response = await headquarterServices.headquarterAreaService(
        clientId: '789',
      );

      expect(response.statusCode, 200);
      expect(jsonDecode(response.body)['data'][0]['name'], 'Area 1');
      verify(mockHttpClient.get(
        any,
        headers: anyNamed('headers'),
      )).called(1);
    });

    test('should throw an exception on network error', () async {
      when(mockHttpClient.get(
        any,
        headers: anyNamed('headers'),
      )).thenThrow(Exception('Network error'));

      expect(
        () async => await headquarterServices.headquarterAreaService(
          clientId: '789',
        ),
        throwsException,
      );
      verify(mockHttpClient.get(
        any,
        headers: anyNamed('headers'),
      )).called(1);
    });
  });

  group('getHeadquarterFavoriteLocations', () {
    test('should return a successful response', () async {
      const responseBody =
          '{"data": [{"id": "1", "name": "Favorite Location"}]}';

      when(mockHttpClient.get(
        any,
        headers: anyNamed('headers'),
      )).thenAnswer((_) async => http.Response(responseBody, 200));

      final response =
          await headquarterServices.getHeadquarterFavoriteLocations();

      expect(response.statusCode, 200);
      expect(jsonDecode(response.body)['data'][0]['name'], 'Favorite Location');
      verify(mockHttpClient.get(
        any,
        headers: anyNamed('headers'),
      )).called(1);
    });

    test('should throw an exception on network error', () async {
      when(mockHttpClient.get(
        any,
        headers: anyNamed('headers'),
      )).thenThrow(Exception('Network error'));

      expect(
        () async => await headquarterServices.getHeadquarterFavoriteLocations(),
        throwsA(isA<Exception>()),
      );
    });
  });
}
