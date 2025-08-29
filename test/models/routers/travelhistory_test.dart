import 'package:appimotion_plus/models/routes/travelhistory.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('TravelHistoryModel', () {
    test('fromJson and toJson should work correctly with all fields', () {
      final json = {
        'id': '1',
        'dateTimeStart': '2024-06-01T10:00:00Z',
        'dateTimeEnd': '2024-06-01T11:00:00Z',
        'tripDuration': 60,
        'points': 10.5,
        'kilometres': 15.2,
        'co2': 2.3,
        'cost': 5.0,
        'fuel': 1.2,
        'pm25': 0.05,
        'nox': 0.01,
        'tripValidated': true,
        'currentTripLocation': {
          'latitude': 12.34,
          'longitude': 56.78,
          'adress': 'Start Address',
        },
        'finalTripLocation': {
          'latitude': 98.76,
          'longitude': 54.32,
          'adress': 'End Address',
        },
        'tripType': 'business',
        'transportationName': 'car',
      };

      final model = TravelHistoryModel.fromJson(json);
      expect(model.id, '1');
      expect(model.dateTimeStart, '2024-06-01T10:00:00Z');
      expect(model.dateTimeEnd, '2024-06-01T11:00:00Z');
      expect(model.tripDuration, 60);
      expect(model.points, 10.5);
      expect(model.kilometres, 15.2);
      expect(model.co2, 2.3);
      expect(model.cost, 5.0);
      expect(model.fuel, 1.2);
      expect(model.pm25, 0.05);
      expect(model.nox, 0.01);
      expect(model.tripValidated, true);
      expect(model.currentTripLocation, isNotNull);
      expect(model.currentTripLocation!.latitude, 12.34);
      expect(model.currentTripLocation!.longitude, 56.78);
      expect(model.currentTripLocation!.adress, 'Start Address');
      expect(model.finalTripLocation, isNotNull);
      expect(model.finalTripLocation!.latitude, 98.76);
      expect(model.finalTripLocation!.longitude, 54.32);
      expect(model.finalTripLocation!.adress, 'End Address');
      expect(model.tripType, 'business');
      expect(model.transportationName, 'car');

      final toJson = model.toJson();
      expect(toJson['id'], '1');
      expect(toJson['dateTimeStart'], '2024-06-01T10:00:00Z');
      expect(toJson['dateTimeEnd'], '2024-06-01T11:00:00Z');
      expect(toJson['tripDuration'], 60);
      expect(toJson['points'], 10.5);
      expect(toJson['kilometres'], 15.2);
      expect(toJson['co2'], 2.3);
      expect(toJson['cost'], 5.0);
      expect(toJson['fuel'], 1.2);
      expect(toJson['pm25'], 0.05);
      expect(toJson['nox'], 0.01);
      expect(toJson['tripValidated'], true);
      expect(toJson['currentTripLocation'], {
        'latitude': 12.34,
        'longitude': 56.78,
        'adress': 'Start Address',
      });
      expect(toJson['finalTripLocation'], {
        'latitude': 98.76,
        'longitude': 54.32,
        'adress': 'End Address',
      });
      expect(toJson['tripType'], 'business');
      expect(toJson['transportationName'], 'car');
    });

    test('fromJson should handle null nested locations', () {
      final json = {
        'id': '2',
        'tripValidated': false,
        'currentTripLocation': null,
        'finalTripLocation': null,
      };
      final model = TravelHistoryModel.fromJson(json);
      expect(model.id, '2');
      expect(model.tripValidated, false);
      expect(model.currentTripLocation, isNull);
      expect(model.finalTripLocation, isNull);
    });

    test('toJson should handle null nested locations', () {
      final model = TravelHistoryModel(
        id: '3',
        tripValidated: true,
        currentTripLocation: null,
        finalTripLocation: null,
      );
      final json = model.toJson();
      expect(json['id'], '3');
      expect(json['tripValidated'], true);
      expect(json['currentTripLocation'], null);
      expect(json['finalTripLocation'], null);
    });
  });

  group('TripLocationH', () {
    test('fromJson and toJson should work correctly', () {
      final json = {
        'latitude': 1.23,
        'longitude': 4.56,
        'adress': 'Test Address',
      };
      final location = TripLocationH.fromJson(json);
      expect(location.latitude, 1.23);
      expect(location.longitude, 4.56);
      expect(location.adress, 'Test Address');

      final toJson = location.toJson();
      expect(toJson, json);
    });

    test('fromJson should use defaults if fields are missing', () {
      final location = TripLocationH.fromJson({});
      expect(location.latitude, 0.0);
      expect(location.longitude, 0.0);
      expect(location.adress, '');
    });
  });
}
