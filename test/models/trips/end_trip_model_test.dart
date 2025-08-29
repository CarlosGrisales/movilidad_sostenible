import 'dart:convert';
import 'package:appimotion_plus/models/trips/end_trip_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('EndTrip Model', () {
    final sampleJson = {
      "tripId": "abc123",
      "tripSharedId": "shared456",
      "type": 1,
      "points": 10.5,
      "kilometres": 25.7,
      "dataTracking": [
        {
          "latitude": 48.8566,
          "longitude": 2.3522,
          "adress": "Paris, France",
          "speed": 50
        },
        {
          "latitude": 51.5074,
          "longitude": -0.1278,
          "adress": "London, UK",
          "speed": 60
        }
      ],
      "timeZone": "Europe/Paris"
    };

    test('EndTrip.fromJson parses correctly', () {
      final endTrip = EndTrip.fromJson(sampleJson);
      expect(endTrip.tripId, "abc123");
      expect(endTrip.tripSharedId, isNull);
      expect(endTrip.type, 1);
      expect(endTrip.points, 10.5);
      expect(endTrip.kilometres, 25.7);
      expect(endTrip.dataTracking.length, 2);
      expect(endTrip.dataTracking.first.latitude, 48.8566);
      expect(endTrip.dataTracking.first.adress, "Paris, France");
      expect(endTrip.timeZone, isNull);
    });

    test('EndTrip.toJson serializes correctly', () {
      final endTrip = EndTrip.fromJson(sampleJson);
      final jsonMap = endTrip.toJson();
      expect(jsonMap["tripId"], "abc123");
      expect(jsonMap["tripSharedId"], isNull);
      expect(jsonMap["type"], 1);
      expect(jsonMap["points"], 10.5);
      expect(jsonMap["kilometres"], 25.7);
      expect(jsonMap["dataTracking"], isA<List>());
      expect(jsonMap["dataTracking"][0]["adress"], "Paris, France");
      expect(jsonMap["timeZone"], isNull);
    });

    test('endTripFromJson and endTripToJson work as expected', () {
      final jsonString = jsonEncode(sampleJson);
      final endTrip = endTripFromJson(jsonString);
      expect(endTrip.tripId, "abc123");
      final encoded = endTripToJson(endTrip);
      final decoded = jsonDecode(encoded);
      expect(decoded["tripId"], "abc123");
      expect(decoded["dataTracking"][1]["adress"], "London, UK");
    });

    test('DataTracking.fromJson and toJson work as expected', () {
      final dtJson = {
        "latitude": 40.7128,
        "longitude": -74.0060,
        "adress": "New York, USA",
        "speed": 70
      };
      final dt = DataTracking.fromJson(dtJson);
      expect(dt.latitude, 40.7128);
      expect(dt.longitude, -74.0060);
      expect(dt.adress, "New York, USA");
      expect(dt.speed, 70);

      final toJson = dt.toJson();
      expect(toJson["adress"], "New York, USA");
      expect(toJson["speed"], 70);
    });

    test('Handles null tripSharedId and timeZone', () {
      final jsonWithNulls = Map<String, dynamic>.from(sampleJson)
        ..remove("tripSharedId")
        ..remove("timeZone");
      final endTrip = EndTrip.fromJson(jsonWithNulls);
      expect(endTrip.tripSharedId, isNull);
      expect(endTrip.timeZone, isNull);
      final toJson = endTrip.toJson();
      expect(toJson["tripSharedId"], isNull);
      expect(toJson["timeZone"], isNull);
    });
  });
}
