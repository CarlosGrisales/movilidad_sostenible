import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:appimotion_plus/controllers/preferences/travel_data_prefs.dart';

void main() {
  late TravelDataPrefs travelDataPrefs;

  setUp(() {
    // Configura un mock de SharedPreferences
    SharedPreferences.setMockInitialValues({});
    travelDataPrefs = TravelDataPrefs();
  });

  group('TravelDataPrefs', () {
    test('should save and retrieve tripId', () async {
      const tripId = '12345';

      // Guarda el tripId
      await travelDataPrefs.setTripId(tripId);

      // Recupera el tripId
      final result = await travelDataPrefs.getTripId();

      // Verifica que el tripId sea el esperado
      expect(result, tripId);
    });

    test('should save and retrieve current latitude', () async {
      const latitude = 10.12345;

      // Guarda la latitud
      await travelDataPrefs.setCurrentLocationLat(latitude);

      // Recupera la latitud
      final result = await travelDataPrefs.getCurrentLocationLat();

      // Verifica que la latitud sea la esperada
      expect(result, latitude);
    });

    test('should save and retrieve current longitude', () async {
      const longitude = -75.6789;

      // Guarda la longitud
      await travelDataPrefs.setCurrentLocationLong(longitude);

      // Recupera la longitud
      final result = await travelDataPrefs.getCurrentLocationLong();

      // Verifica que la longitud sea la esperada
      expect(result, longitude);
    });

    test('should save and retrieve tripSharedId', () async {
      const tripSharedId = 'shared123';

      // Guarda el tripSharedId
      await travelDataPrefs.setTripSharedId(tripSharedId);

      // Recupera el tripSharedId
      final result = await travelDataPrefs.getTripSharedId();

      // Verifica que el tripSharedId sea el esperado
      expect(result, tripSharedId);
    });

    test('should clear travel data', () async {
      // Guarda algunos valores
      await travelDataPrefs.setTripId('12345');
      await travelDataPrefs.setCurrentLocationLat(10.12345);
      await travelDataPrefs.setCurrentLocationLong(-75.6789);
      await travelDataPrefs.setTripSharedId('shared123');

      // Limpia los datos
      await travelDataPrefs.clearTravelData();

      // Verifica que los valores hayan sido eliminados
      final tripId = await travelDataPrefs.getTripId();
      final latitude = await travelDataPrefs.getCurrentLocationLat();
      final longitude = await travelDataPrefs.getCurrentLocationLong();
      final tripSharedId = await travelDataPrefs.getTripSharedId();

      expect(tripId, '');
      expect(latitude, 0.0);
      expect(longitude, 0.0);
      expect(tripSharedId, '');
    });
  });
}
