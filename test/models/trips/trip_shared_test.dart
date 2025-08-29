import 'package:appimotion_plus/models/trips/trip_shared.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final locationJson = {
    'latitude': 1.0,
    'longitude': 2.0,
    'adress': 'Address',
  };
  final zoneJson = {
    'ZoneId': 'z1',
    'Country': 'Zone 1',
    'CountryState': {
      'stateId': 's1',
      'state': 'State 1',
      'city': {
        'cityId': 'c1',
        'cityName': 'City 1',
      }
    }
  };
  group('TripLocation', () {
    test('fromJson and toJson', () {
      final location = TripLocation.fromJson(locationJson);
      expect(location.latitude, 1.0);
      expect(location.longitude, 2.0);
      expect(location.adress, 'Address');
      expect(location.toJson(), locationJson);
    });
  });

  group('TripSharedUser', () {
    test('fromJson and toJson', () {
      final json = {
        'userId': 'u1',
        'tripSharedId': 'ts1',
        'userName': 'User',
        'currentTripLocation': locationJson,
        'finalTripLocation': locationJson,
        'scheduledDate': '2024-06-01',
        'departureTime': '08:00',
        'availableSpaces': 3,
        'vehicleTypeId': 'v1',
      };
      final user = TripSharedUser.fromJson(json);
      expect(user.userId, 'u1');
      expect(user.tripSharedId, 'ts1');
      expect(user.userName, 'User');
      expect(user.currentTripLocation?.latitude, 1.0);
      expect(user.finalTripLocation?.adress, 'Address');
      expect(user.scheduledDate, '2024-06-01');
      expect(user.departureTime, '08:00');
      expect(user.availableSpaces, 3);
      expect(user.vehicleTypeId, 'v1');
      expect(user.toJson(), json);
    });
  });

  group('TripSharedDriver', () {
    test('fromJson and toJson', () {
      final scheduledDates = [
        DateTime.parse('2024-06-01T08:00:00.000'),
        DateTime.parse('2024-06-02T09:00:00.000'),
      ];
      final json = {
        'vehicleId': 'veh1',
        'kilometres': 100.5,
        'tripDuration': 60,
        'currentTripLocation': locationJson,
        'finalTripLocation': locationJson,
        'initialZone': zoneJson,
        'finalZone': zoneJson,
        'spaceAvailable': 4,
        'scheduledDates':
            scheduledDates.map((d) => d.toIso8601String()).toList(),
      };
      final driver = TripSharedDriver.fromJson(json);
      expect(driver.vehicleId, 'veh1');
      expect(driver.kilometres, 100.5);
      expect(driver.tripDuration, 60);
      expect(driver.currentTripLocation.latitude, 1.0);
      expect(driver.finalTripLocation.adress, 'Address');
      expect(driver.initialZone.zoneId, 'z1');
      expect(driver.finalZone.zoneId, 'z1');
      expect(driver.spaceAvailable, 4);
      expect(driver.scheduledDates.length, 2);
      expect(driver.scheduledDates[0], scheduledDates[0]);
      expect(driver.toJson()['vehicleId'], 'veh1');
    });
  });

  group('EmissionSimulationDetails', () {
    test('fromJson and toJson', () {
      final json = {
        'id': 'e1',
        'dateTimeStart': '2024-06-01T08:00:00.000',
        'dateTimeEnd': '2024-06-01T09:00:00.000',
        'detail': 'Test detail',
        'tripDuration': 60,
        'points': 10.5,
        'kilometres': 100,
        'co2': 20.0,
        'cost': 15.0,
        'fuel': 5.0,
        'pm25': 0.1,
        'nox': 0.2,
        'tripValidated': true,
        'currentTripLocation': locationJson,
        'finalTripLocation': locationJson,
        'tripType': 1,
      };
      final emission = EmissionSimulationDetails.fromJson(json);
      expect(emission.id, 'e1');
      expect(emission.dateTimeStart, DateTime.parse('2024-06-01T08:00:00.000'));
      expect(emission.dateTimeEnd, DateTime.parse('2024-06-01T09:00:00.000'));
      expect(emission.detail, 'Test detail');
      expect(emission.tripDuration, 60);
      expect(emission.points, 10.5);
      expect(emission.kilometres, 100);
      expect(emission.co2, 20.0);
      expect(emission.cost, 15.0);
      expect(emission.fuel, 5.0);
      expect(emission.pm25, 0.1);
      expect(emission.nox, 0.2);
      expect(emission.tripValidated, true);
      expect(emission.currentTripLocation.latitude, 1.0);
      expect(emission.finalTripLocation.adress, 'Address');
      expect(emission.tripType, 1);
      final toJson = emission.toJson();
      expect(toJson['id'], 'e1');
      expect(toJson['tripType'], 1);
    });
  });
}
