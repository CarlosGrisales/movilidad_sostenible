import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:appimotion_plus/services/manegement/category_services.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:http/http.dart' as http;

import '../../init_data.dart';
import '../routers/trip_business_services_test.mocks.dart';

@GenerateMocks([http.Client])
void main() {
  late CategoryServices categoryServices;
  final mockHttpClient = MockClient();

  setUpAll(() {
    TestWidgetsFlutterBinding.ensureInitialized();
    iniDataTest();
  });

  setUp(() {
    categoryServices = CategoryServices(httpClient: mockHttpClient);
  });

  tearDown(() {
    reset(mockHttpClient);
  });

  test('instance creation', () {
    expect(CategoryServices(), isA<CategoryServices>());
  });

  group('getCategoryService', () {
    test('should return a successful response', () async {
      const responseBody = '{"data": [{"id": "1", "name": "Category 1"}]}';

      when(mockHttpClient.get(any, headers: anyNamed('headers')))
          .thenAnswer((_) async => http.Response(responseBody, 200));

      final response = await categoryServices.getCategoryService(
        clienteId: '123',
        idCountry: '1',
        idState: '2',
        idCity: '3',
      );

      expect(response.statusCode, 200);
      expect(jsonDecode(response.body)['data'][0]['name'], 'Category 1');
      verify(mockHttpClient.get(any, headers: anyNamed('headers'))).called(1);
    });

    test('should throw an exception on error', () async {
      when(mockHttpClient.get(any, headers: anyNamed('headers')))
          .thenThrow(Exception('Network error'));

      expect(
        () async => await categoryServices.getCategoryService(
          clienteId: '123',
          idCountry: '1',
          idState: '2',
          idCity: '3',
        ),
        throwsException,
      );
      verify(mockHttpClient.get(any, headers: anyNamed('headers'))).called(1);
    });
  });

  group('getCategoryClaimsService', () {
    test('should return a successful response', () async {
      const responseBody = '{"data": [{"id": "1", "name": "Claim 1"}]}';

      when(mockHttpClient.get(any, headers: anyNamed('headers')))
          .thenAnswer((_) async => http.Response(responseBody, 200));

      final response = await categoryServices.getCategoryClaimsService();

      expect(response.statusCode, 200);
      expect(jsonDecode(response.body)['data'][0]['name'], 'Claim 1');
      verify(mockHttpClient.get(any, headers: anyNamed('headers'))).called(1);
    });

    test('max retries exceeded - should throw an exception', () async {
      when(mockHttpClient.get(any, headers: anyNamed('headers')))
          .thenAnswer((_) async => http.Response('', 409));

      try {
        await categoryServices.getCategoryClaimsService();
      } catch (e) {
        verify(mockHttpClient.get(any, headers: anyNamed('headers'))).called(3);
      }
    });

    test('max retries exceeded - network error', () async {
      when(mockHttpClient.get(any, headers: anyNamed('headers')))
          .thenThrow(Exception('Network error'));

      try {
        await categoryServices.getCategoryClaimsService();
      } catch (e) {
        verify(mockHttpClient.get(any, headers: anyNamed('headers'))).called(3);
      }
    });

    group('categorySuggestedService', () {
      test('should return a successful response', () async {
        const responseBody = '{"data": [{"id": "1", "name": "Vehicle 1"}]}';

        when(mockHttpClient.post(any,
                headers: anyNamed('headers'), body: anyNamed('body')))
            .thenAnswer((_) async => http.Response(responseBody, 200));

        final response = await categoryServices.categorySuggestedService(
          origin: const LatLng(37.7749, -122.4194),
          destination: const LatLng(37.7749, -122.4194),
        );

        expect(response.statusCode, 200);
        expect(jsonDecode(response.body)['data'][0]['name'], 'Vehicle 1');
        verify(mockHttpClient.post(any,
                headers: anyNamed('headers'), body: anyNamed('body')))
            .called(1);
      });

      test('max retries exceeded - should throw an exception', () async {
        when(mockHttpClient.post(any,
                headers: anyNamed('headers'), body: anyNamed('body')))
            .thenAnswer((_) async => http.Response('', 502));

        try {
          await categoryServices.categorySuggestedService(
            origin: const LatLng(37.7749, -122.4194),
            destination: const LatLng(37.7749, -122.4194),
          );
        } catch (e) {
          expect(e, isA<Exception>());
          verify(mockHttpClient.post(any,
                  headers: anyNamed('headers'), body: anyNamed('body')))
              .called(3);
        }
      });

      test('max retries exceeded - network error', () async {
        when(mockHttpClient.post(any,
                headers: anyNamed('headers'), body: anyNamed('body')))
            .thenThrow(Exception('Network error'));

        try {
          await categoryServices.categorySuggestedService(
            origin: const LatLng(37.7749, -122.4194),
            destination: const LatLng(37.7749, -122.4194),
          );
        } catch (e) {
          verify(mockHttpClient.post(any,
                  headers: anyNamed('headers'), body: anyNamed('body')))
              .called(3);
        }
      });
    });
  });
}
