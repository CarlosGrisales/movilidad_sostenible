import 'dart:convert';

import 'package:appimotion_plus/models/maps/emissions_simulation_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('EmissionsSimulation', () {
    final jsonMap = {
      "statusCode": 200,
      "isSuccess": true,
      "data": {
        "dateTimeStart": "2024-06-01T10:00:00Z",
        "dateTimeEnd": "2024-06-01T11:00:00Z",
        "tripDuration": 3600,
        "points": 10.5,
        "kilometres": 25.0,
        "co2": 3.2,
        "cost": 5.0,
        "fuel": 1.5,
        "pm25": 0.02,
        "nox": 0.01,
        "tripValidated": true
      }
    };

    test('fromJson creates correct EmissionsSimulation object', () {
      final simulation = EmissionsSimulation.fromJson(jsonMap);

      expect(simulation.statusCode, 200);
      expect(simulation.isSuccess, true);
      expect(simulation.data.dateTimeStart, "2024-06-01T10:00:00Z");
      expect(simulation.data.dateTimeEnd, "2024-06-01T11:00:00Z");
      expect(simulation.data.tripDuration, 3600);
      expect(simulation.data.points, 10.5);
      expect(simulation.data.kilometres, 25.0);
      expect(simulation.data.co2, 3.2);
      expect(simulation.data.cost, 5.0);
      expect(simulation.data.fuel, 1.5);
      expect(simulation.data.pm25, 0.02);
      expect(simulation.data.nox, 0.01);
      expect(simulation.data.tripValidated, true);
      expect(emissionsSimulationFromJson(jsonEncode(jsonMap)),
          isA<EmissionsSimulation>());
    });

    test('toJson returns correct map', () {
      final simulation = EmissionsSimulation.fromJson(jsonMap);
      final map = simulation.toJson();

      expect(map["statusCode"], 200);
      expect(map["isSuccess"], true);
      expect(map["data"]["dateTimeStart"], "2024-06-01T10:00:00Z");
      expect(map["data"]["dateTimeEnd"], "2024-06-01T11:00:00Z");
      expect(map["data"]["tripDuration"], 3600);
      expect(map["data"]["points"], 10.5);
      expect(map["data"]["kilometres"], 25.0);
      expect(map["data"]["co2"], 3.2);
      expect(map["data"]["cost"], 5.0);
      expect(map["data"]["fuel"], 1.5);
      expect(map["data"]["pm25"], 0.02);
      expect(map["data"]["nox"], 0.01);
      expect(map["data"]["tripValidated"], true);
      expect(emissionsSimulationToJson(simulation), jsonEncode(jsonMap));
    });

    test(
        'emissionsSimulationFromJson and emissionsSimulationToJson work correctly',
        () {
      const jsonString = '''
      {
        "statusCode": 200,
        "isSuccess": true,
        "data": {
          "dateTimeStart": "2024-06-01T10:00:00Z",
          "dateTimeEnd": "2024-06-01T11:00:00Z",
          "tripDuration": 3600,
          "points": 10.5,
          "kilometres": 25.0,
          "co2": 3.2,
          "cost": 5.0,
          "fuel": 1.5,
          "pm25": 0.02,
          "nox": 0.01,
          "tripValidated": true
        }
      }
      ''';

      final simulation = emissionsSimulationFromJson(jsonString);
      expect(simulation.statusCode, 200);
      expect(simulation.data.kilometres, 25.0);

      final encoded = emissionsSimulationToJson(simulation);
      expect(encoded.contains('"statusCode":200'), true);
      expect(encoded.contains('"kilometres":25.0'), true);
    });
  });

  group('Data', () {
    final dataMap = {
      "dateTimeStart": "2024-06-01T10:00:00Z",
      "dateTimeEnd": "2024-06-01T11:00:00Z",
      "tripDuration": 3600,
      "points": 10.5,
      "kilometres": 25.0,
      "co2": 3.2,
      "cost": 5.0,
      "fuel": 1.5,
      "pm25": 0.02,
      "nox": 0.01,
      "tripValidated": true
    };

    test('fromJson creates correct Data object', () {
      final data = Data.fromJson(dataMap);

      expect(data.dateTimeStart, "2024-06-01T10:00:00Z");
      expect(data.dateTimeEnd, "2024-06-01T11:00:00Z");
      expect(data.tripDuration, 3600);
      expect(data.points, 10.5);
      expect(data.kilometres, 25.0);
      expect(data.co2, 3.2);
      expect(data.cost, 5.0);
      expect(data.fuel, 1.5);
      expect(data.pm25, 0.02);
      expect(data.nox, 0.01);
      expect(data.tripValidated, true);
    });

    test('toJson returns correct map', () {
      final data = Data.fromJson(dataMap);
      final map = data.toJson();

      expect(map["dateTimeStart"], "2024-06-01T10:00:00Z");
      expect(map["dateTimeEnd"], "2024-06-01T11:00:00Z");
      expect(map["tripDuration"], 3600);
      expect(map["points"], 10.5);
      expect(map["kilometres"], 25.0);
      expect(map["co2"], 3.2);
      expect(map["cost"], 5.0);
      expect(map["fuel"], 1.5);
      expect(map["pm25"], 0.02);
      expect(map["nox"], 0.01);
      expect(map["tripValidated"], true);
    });
  });
}
