import 'package:appimotion_plus/models/trips/trip_teletrabajo_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('TripTeletrabajoModel', () {
    test('fromJson creates correct instance with all fields', () {
      final json = {
        'tripId': 'abc123',
        'points': 10.5,
        'type': 2,
      };

      final model = TripTeletrabajoModel.fromJson(json);

      expect(model.tripId, 'abc123');
      expect(model.points, 10.5);
      expect(model.type, 2);
    });

    test('fromJson uses default values when fields are missing', () {
      final json = {
        'tripId': 'xyz789',
      };

      final model = TripTeletrabajoModel.fromJson(json);

      expect(model.tripId, 'xyz789');
      expect(model.points, 0);
      expect(model.type, 0);
    });

    test('toJson returns correct map', () {
      final model = TripTeletrabajoModel(
        tripId: 'testId',
        points: 7.2,
        type: 1,
      );

      final json = model.toJson();

      expect(json, {
        'tripId': 'testId',
        'points': 7.2,
        'type': 1,
      });
    });
  });
}
