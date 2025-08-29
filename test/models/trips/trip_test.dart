import 'package:appimotion_plus/models/trips/trip.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('CreateTripModel', () {
    test('fromJson and toJson should work correctly with all fields', () {
      final json = {
        'TripDuration': 120.5,
        'DateTimeStart': '2024-06-01T10:00:00Z',
        'DateTimeEnd': '2024-06-01T12:00:00Z',
        'TripType': 1,
        'Kilometer': 15.2,
        'VehicleTypeId': 'vehicle123',
        'CurrentTripLocation': {
          'adress': 'Start Address',
          'latitude': 10.0,
          'longitude': 20.0,
        },
        'FinalTripLocation': {
          'adress': 'End Address',
          'latitude': 30.0,
          'longitude': 40.0,
        },
        'TripSharedId': 'shared123',
        'ReservationId': 'res123',
        'TimeZone': 'UTC+0',
      };

      final model = CreateTripModel.fromJson(json);

      expect(model.tripDuration, 120.5);
      expect(model.dateTimeStart, '2024-06-01T10:00:00Z');
      expect(model.dateTimeEnd, '2024-06-01T12:00:00Z');
      expect(model.tripType, 1);
      expect(model.kilometer, 15.2);
      expect(model.vehicleTypeId, 'vehicle123');
      expect(model.currentTripLocation, isNotNull);
      expect(model.currentTripLocation!.adress, 'Start Address');
      expect(model.currentTripLocation!.latitude, 10.0);
      expect(model.currentTripLocation!.longitude, 20.0);
      expect(model.finalTripLocation, isNotNull);
      expect(model.finalTripLocation!.adress, 'End Address');
      expect(model.finalTripLocation!.latitude, 30.0);
      expect(model.finalTripLocation!.longitude, 40.0);
      expect(model.tripSharedId, 'shared123');
      expect(model.reservationId, 'res123');
      expect(model.timeZone, 'UTC+0');

      final toJson = model.toJson();
      expect(toJson['TripDuration'], 120.5);
      expect(toJson['DateTimeStart'], '2024-06-01T10:00:00Z');
      expect(toJson['DateTimeEnd'], '2024-06-01T12:00:00Z');
      expect(toJson['TripType'], 1);
      expect(toJson['Kilometer'], 15.2);
      expect(toJson['VehicleTypeId'], 'vehicle123');
      expect(toJson['CurrentTripLocation'], isA<Map>());
      expect(toJson['FinalTripLocation'], isA<Map>());
      expect(toJson['TripSharedId'], 'shared123');
      expect(toJson['ReservationId'], 'res123');
      expect(toJson['TimeZone'], 'UTC+0');
    });

    test('fromJson should handle missing optional fields', () {
      final json = {
        'TripDuration': 60,
        'DateTimeStart': '2024-06-01T08:00:00Z',
        'DateTimeEnd': '2024-06-01T09:00:00Z',
        'TripType': 2,
        'TimeZone': 'UTC+2',
      };

      final model = CreateTripModel.fromJson(json);

      expect(model.tripDuration, 60);
      expect(model.dateTimeStart, '2024-06-01T08:00:00Z');
      expect(model.dateTimeEnd, '2024-06-01T09:00:00Z');
      expect(model.tripType, 2);
      expect(model.kilometer, isNull);
      expect(model.vehicleTypeId, isNull);
      expect(model.currentTripLocation, isNull);
      expect(model.finalTripLocation, isNull);
      expect(model.tripSharedId, isNull);
      expect(model.reservationId, isNull);
      expect(model.timeZone, 'UTC+2');
    });
  });

  group('TripLocationModel', () {
    test('fromJson and toJson should work correctly', () {
      final json = {
        'adress': 'Test Address',
        'latitude': 50.5,
        'longitude': 60.6,
      };

      final location = TripLocationModel.fromJson(json);

      expect(location.adress, 'Test Address');
      expect(location.latitude, 50.5);
      expect(location.longitude, 60.6);

      final toJson = location.toJson();
      expect(toJson['adress'], 'Test Address');
      expect(toJson['latitude'], 50.5);
      expect(toJson['longitude'], 60.6);
    });

    test('fromJson should handle null fields', () {
      final location = TripLocationModel.fromJson({});

      expect(location.adress, isNull);
      expect(location.latitude, isNull);
      expect(location.longitude, isNull);
    });
  });
}
