import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:appimotion_plus/models/notification/pending_carpooling_trips.dart';

void main() {
  group('PendingSharedTrips', () {
    final sampleJson = {
      "data": [
        {
          "tripSharedId": "abc123",
          "userName": "John Doe",
          "currentTripLocation": {
            "latitude": 10.0,
            "longitude": 20.0,
            "adress": "Start Address"
          },
          "finalTripLocation": {
            "latitude": 30.0,
            "longitude": 40.0,
            "adress": "End Address"
          },
          "departureTime": "08:00",
          "scheduledDate": "2024-06-01",
          "availableSpaces": 3,
          "vehicleTypeId": "car",
          "transportationName": "Toyota",
          "canStart": true,
          "usersApplicants": ["user1", "user2"]
        }
      ]
    };

    test('fromJson creates correct PendingSharedTrips object', () {
      final trips = PendingSharedTrips.fromJson(sampleJson);

      expect(trips.data.length, 1);
      final datum = trips.data.first;
      expect(datum.tripSharedId, "abc123");
      expect(datum.userName, "John Doe");
      expect(datum.currentTripLocation.latitude, 10.0);
      expect(datum.currentTripLocation.longitude, 20.0);
      expect(datum.currentTripLocation.adress, "Start Address");
      expect(datum.finalTripLocation.latitude, 30.0);
      expect(datum.finalTripLocation.longitude, 40.0);
      expect(datum.finalTripLocation.adress, "End Address");
      expect(datum.departureTime, "08:00");
      expect(datum.scheduledDate, "2024-06-01");
      expect(datum.availableSpaces, 3);
      expect(datum.vehicleTypeId, "car");
      expect(datum.transportationName, "Toyota");
      expect(datum.canStart, true);
      expect(datum.usersApplicants, ["user1", "user2"]);
    });

    test('toJson returns correct map', () {
      final trips = PendingSharedTrips.fromJson(sampleJson);
      final jsonMap = trips.toJson();

      expect(jsonMap, sampleJson);
    });

    test(
        'pendingSharedTripsFromJson and pendingSharedTripsToJson work correctly',
        () {
      final jsonString = json.encode(sampleJson);
      final trips = pendingSharedTripsFromJson(jsonString);
      final encoded = pendingSharedTripsToJson(trips);

      expect(json.decode(encoded), sampleJson);
    });
  });

  group('Datum', () {
    final datumJson = {
      "tripSharedId": "xyz789",
      "userName": "Jane Smith",
      "currentTripLocation": {
        "latitude": 11.0,
        "longitude": 21.0,
        "adress": "Origin"
      },
      "finalTripLocation": {
        "latitude": 31.0,
        "longitude": 41.0,
        "adress": "Destination"
      },
      "departureTime": "09:00",
      "scheduledDate": "2024-06-02",
      "availableSpaces": 2,
      "vehicleTypeId": "van",
      "transportationName": "Honda",
      "canStart": false,
      "usersApplicants": []
    };

    test('fromJson creates correct Datum object', () {
      final datum = Datum.fromJson(datumJson);

      expect(datum.tripSharedId, "xyz789");
      expect(datum.userName, "Jane Smith");
      expect(datum.currentTripLocation.latitude, 11.0);
      expect(datum.finalTripLocation.adress, "Destination");
      expect(datum.departureTime, "09:00");
      expect(datum.scheduledDate, "2024-06-02");
      expect(datum.availableSpaces, 2);
      expect(datum.vehicleTypeId, "van");
      expect(datum.transportationName, "Honda");
      expect(datum.canStart, false);
      expect(datum.usersApplicants, []);
    });

    test('toJson returns correct map', () {
      final datum = Datum.fromJson(datumJson);
      final jsonMap = datum.toJson();

      expect(jsonMap, datumJson);
    });
  });
}
