import 'package:appimotion_plus/services/local_storage/geocoding_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:geocoding/geocoding.dart';
import 'package:appimotion_plus/utils/pipes/get_destination_location.dart';

import 'get_destination_location_test.mocks.dart';

@GenerateMocks([GeocodingService])
void main() {
  late MockGeocodingService mockGeocodingService;

  setUp(() {
    mockGeocodingService = MockGeocodingService();
  });

  group('getDestinationLocation Tests', () {
    test(
        'should return formatted address when thoroughfare and subThoroughfare are available',
        () async {
      // Coordenadas de prueba
      const lat = 10.0;
      const long = 20.0;

      // Mock de placemarks
      final placemarks = [
        const Placemark(
          thoroughfare: 'Main Street',
          subThoroughfare: '123',
          street: 'Main Street',
        ),
      ];

      // Mock de placemarkFromCoordinates
      when(mockGeocodingService.placemarkFromCoordinates(lat, long))
          .thenAnswer((_) async => placemarks);

      // Ejecutar la función
      final result =
          await getDestinationLocation(lat, long, mockGeocodingService);

      // Verificar el resultado
      expect(result, 'Main Street #123');
    });

    test('should return formatted address when only thoroughfare is available',
        () async {
      // Coordenadas de prueba
      const lat = 10.0;
      const long = 20.0;

      // Mock de placemarks
      final placemarks = [
        const Placemark(
          thoroughfare: 'Main Street',
          subThoroughfare: '',
          street: 'Main Street',
        ),
      ];

      // Mock de placemarkFromCoordinates
      when(mockGeocodingService.placemarkFromCoordinates(lat, long))
          .thenAnswer((_) async => placemarks);

      // Ejecutar la función
      final result =
          await getDestinationLocation(lat, long, mockGeocodingService);

      // Verificar el resultado
      expect(result, 'Main Street, Main Street');
    });

    test('should return formatted address when only street is available',
        () async {
      // Coordenadas de prueba
      const lat = 10.0;
      const long = 20.0;

      // Mock de placemarks
      final placemarks = [
        const Placemark(
          thoroughfare: '',
          subThoroughfare: '',
          street: 'Main Street',
        ),
      ];

      // Mock de placemarkFromCoordinates
      when(mockGeocodingService.placemarkFromCoordinates(lat, long))
          .thenAnswer((_) async => placemarks);

      // Ejecutar la función
      final result =
          await getDestinationLocation(lat, long, mockGeocodingService);

      // Verificar el resultado
      expect(result, 'Main Street');
    });

    test('should return empty string when no placemarks are available',
        () async {
      // Coordenadas de prueba
      const lat = 10.0;
      const long = 20.0;

      // Mock de placemarkFromCoordinates para devolver una lista vacía
      when(mockGeocodingService.placemarkFromCoordinates(lat, long))
          .thenAnswer((_) async => []);

      // Ejecutar la función
      final result =
          await getDestinationLocation(lat, long, mockGeocodingService);

      // Verificar el resultado
      expect(result, '');
    });

    test('should return empty string when an exception occurs', () async {
      // Coordenadas de prueba
      const lat = 10.0;
      const long = 20.0;

      // Mock de placemarkFromCoordinates para lanzar una excepción
      when(mockGeocodingService.placemarkFromCoordinates(lat, long))
          .thenThrow(Exception('Error'));

      // Ejecutar la función
      final result =
          await getDestinationLocation(lat, long, mockGeocodingService);

      // Verificar el resultado
      expect(result, '');
    });
  });
}
