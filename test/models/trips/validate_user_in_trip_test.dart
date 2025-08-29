import 'dart:convert';

import 'package:appimotion_plus/models/trips/validate_user_in_trip.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ValidateTrip', () {
    final jsonData = {
      "statusCode": 200,
      "isSuccess": true,
      "message": "Trip validated successfully",
      "data": {
        "dataDto": {
          "routeInformation": {
            "userId": "user123",
            "email": "user@example.com"
          },
          "dateTimeStart": "2024-06-01T10:00:00Z",
          "dateTimeEnd": "2024-06-01T12:00:00Z",
          "tripValidated": true,
          "tripType": "business",
          "carpooling": {"tripSharedId": "carpool123"},
          "vehicleType": {
            "vehicleTypeId": "veh1",
            "transportationName": "Car",
            "transportationPoints": 10.5
          },
          "currentTripLocation": {
            "latitude": 40.7128,
            "longitude": -74.0060,
            "adress": "Start Address"
          },
          "finalTripLocation": {
            "latitude": 40.7306,
            "longitude": -73.9352,
            "adress": "End Address"
          },
          "id": "trip123"
        }
      }
    };

    test('fromJson and toJson work correctly', () {
      final validateTrip = ValidateTrip.fromJson(jsonData);
      expect(validateTrip.data.dataDto!.routeInformation?.userId, "user123");
      expect(validateTrip.data.dataDto!.routeInformation?.email,
          "user@example.com");
      expect(validateTrip.data.dataDto!.dateTimeStart, "2024-06-01T10:00:00Z");
      expect(validateTrip.data.dataDto!.dateTimeEnd, "2024-06-01T12:00:00Z");
      expect(validateTrip.data.dataDto!.tripValidated, true);
      expect(validateTrip.data.dataDto!.tripType, "business");
      expect(validateTrip.data.dataDto!.carpooling?.tripSharedId, "carpool123");
      expect(validateTrip.data.dataDto!.vehicleType?.vehicleTypeId, "veh1");
      expect(validateTrip.data.dataDto!.vehicleType?.transportationName, "Car");
      expect(
          validateTrip.data.dataDto!.vehicleType?.transportationPoints, 10.5);
      expect(validateTrip.data.dataDto!.currentTripLocation?.latitude, 40.7128);
      expect(
          validateTrip.data.dataDto!.currentTripLocation?.longitude, -74.0060);
      expect(validateTrip.data.dataDto!.currentTripLocation?.adress,
          "Start Address");
      expect(
          validateTrip.data.dataDto!.finalTripLocation?.adress, "End Address");
      expect(validateTrip.data.dataDto!.id, "trip123");

      final encoded = validateTrip.toJson();
      expect(encoded, jsonData);
    });

    test('validateTripFromJson and validateTripToJson', () {
      final jsonString = json.encode(jsonData);
      final trip = validateTripFromJson(jsonString);
      expect(trip.data.dataDto!.tripType, "business");
      final encodedString = validateTripToJson(trip);
      expect(json.decode(encodedString), jsonData);
    });

    test('TripLocationLatLong fromJson/toJson', () {
      final locationJson = {
        "latitude": 1.23,
        "longitude": 4.56,
        "adress": "Somewhere"
      };
      final location = TripLocationLatLong.fromJson(locationJson);
      expect(location.latitude, 1.23);
      expect(location.longitude, 4.56);
      expect(location.adress, "Somewhere");
      expect(location.toJson(), locationJson);
    });

    test('RouteInformation fromJson/toJson', () {
      final routeJson = {"userId": "u1", "email": "a@b.com"};
      final route = RouteInformation.fromJson(routeJson);
      expect(route.userId, "u1");
      expect(route.email, "a@b.com");
      expect(route.toJson(), routeJson);
    });

    test('Carpooling fromJson/toJson', () {
      final carpoolJson = {"tripSharedId": "cp1"};
      final carpool = Carpooling.fromJson(carpoolJson);
      expect(carpool.tripSharedId, "cp1");
      expect(carpool.toJson(), carpoolJson);
    });

    test('VehicleType fromJson/toJson', () {
      final vehicleJson = {
        "vehicleTypeId": "v1",
        "transportationName": "Bike",
        "transportationPoints": 5.0
      };
      final vehicle = VehicleType.fromJson(vehicleJson);
      expect(vehicle.vehicleTypeId, "v1");
      expect(vehicle.transportationName, "Bike");
      expect(vehicle.transportationPoints, 5.0);
      expect(vehicle.toJson(), vehicleJson);
    });

    test('type validation', () {
      final jsonData = {
        "statusCode": 200,
        "isSuccess": true,
        "message": "Trip validated successfully",
        "data": {"type": 0}
      };

      final validateTrip = ValidateTrip.fromJson(jsonData);
      expect(validateTrip.data.type, 0);
      expect(validateTrip.toJson()['data']['type'], 0);
    });
  });
}
