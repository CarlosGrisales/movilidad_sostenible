import 'dart:convert';
import 'package:appimotion_plus/models/trips/trip_indicators_result.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('TripIndicators Model', () {
    final jsonMap = {
      "data": {
        "tripDuration": 120,
        "points": 85.5,
        "kilometres": 15.2,
        "co2": 2.3,
        "cost": 10.5,
        "fuel": 1.2,
        "pm25": 0.05,
        "nox": 0.01,
        "tripValidated": true,
        "tripType": "business"
      },
      "message": "Trip indicators fetched successfully"
    };

    test('fromJson creates correct TripIndicators object', () {
      final tripIndicators = TripIndicators.fromJson(jsonMap);

      expect(tripIndicators.message, "Trip indicators fetched successfully");
      expect(tripIndicators.indicatorsResult.tripDuration, 120);
      expect(tripIndicators.indicatorsResult.points, 85.5);
      expect(tripIndicators.indicatorsResult.kilometres, 15.2);
      expect(tripIndicators.indicatorsResult.co2, 2.3);
      expect(tripIndicators.indicatorsResult.cost, 10.5);
      expect(tripIndicators.indicatorsResult.fuel, 1.2);
      expect(tripIndicators.indicatorsResult.pm25, 0.05);
      expect(tripIndicators.indicatorsResult.nox, 0.01);
      expect(tripIndicators.indicatorsResult.tripValidated, true);
      expect(tripIndicators.indicatorsResult.tripType, "business");
    });

    test('toJson returns correct map', () {
      final indicatorsResult = IndicatorsResult(
        tripDuration: 120,
        points: 85.5,
        kilometres: 15.2,
        co2: 2.3,
        cost: 10.5,
        fuel: 1.2,
        pm25: 0.05,
        nox: 0.01,
        tripValidated: true,
        tripType: "business",
      );
      final tripIndicators = TripIndicators(
        indicatorsResult: indicatorsResult,
        message: "Trip indicators fetched successfully",
      );

      final result = tripIndicators.toJson();
      expect(result["message"], "Trip indicators fetched successfully");
      expect(result["data"]["tripDuration"], 120);
      expect(result["data"]["points"], 85.5);
      expect(result["data"]["kilometres"], 15.2);
      expect(result["data"]["co2"], 2.3);
      expect(result["data"]["cost"], 10.5);
      expect(result["data"]["fuel"], 1.2);
      expect(result["data"]["pm25"], 0.05);
      expect(result["data"]["nox"], 0.01);
      expect(result["data"]["tripValidated"], true);
      expect(result["data"]["tripType"], "business");
    });

    test('tripIndicatorsFromJson and tripIndicatorsToJson work as expected',
        () {
      final jsonString = json.encode(jsonMap);
      final tripIndicators = tripIndicatorsFromJson(jsonString);
      expect(tripIndicators.message, "Trip indicators fetched successfully");
      expect(tripIndicators.indicatorsResult.tripType, "business");

      final encoded = tripIndicatorsToJson(tripIndicators);
      final decoded = json.decode(encoded);
      expect(decoded["message"], "Trip indicators fetched successfully");
      expect(decoded["data"]["tripType"], "business");
    });
  });
}
