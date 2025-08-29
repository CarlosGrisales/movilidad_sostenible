import 'dart:convert';
import 'package:appimotion_plus/models/trips/routes_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Routes Model', () {
    final jsonData = {
      "statusCode": 200,
      "isSuccess": true,
      "data": {
        "durationMinutes": 45,
        "distanceKilometers": 12.5,
        "startTime": "2024-06-01T08:00:00Z",
        "endTime": "2024-06-01T08:45:00Z",
        "fuel": 2.3,
        "nox": 10,
        "pM25": 5,
        "c02": 100,
        "durationMinutesStr": "45 min",
        "distanceKilometersStr": "12.5 km",
        "startTimeStr": "08:00",
        "endTimeStr": "08:45",
        "fuelStr": "2.3 L",
        "noxStr": "10 mg",
        "pM25Str": "5 mg",
        "c02Str": "100 g",
        "polyline": "abcd1234"
      }
    };

    test('Routes.fromJson and toJson', () {
      final routes = Routes.fromJson(jsonData);
      expect(routes.statusCode, 200);
      expect(routes.isSuccess, true);
      expect(routes.data.durationMinutes, 45);
      expect(routes.data.distanceKilometers, 12.5);
      expect(routes.data.startTime, "2024-06-01T08:00:00Z");
      expect(routes.data.endTime, "2024-06-01T08:45:00Z");
      expect(routes.data.fuel, 2.3);
      expect(routes.data.nox, 10);
      expect(routes.data.pM25, 5);
      expect(routes.data.c02, 100);
      expect(routes.data.durationMinutesStr, "45 min");
      expect(routes.data.distanceKilometersStr, "12.5 km");
      expect(routes.data.startTimeStr, "08:00");
      expect(routes.data.endTimeStr, "08:45");
      expect(routes.data.fuelStr, "2.3 L");
      expect(routes.data.noxStr, "10 mg");
      expect(routes.data.pM25Str, "5 mg");
      expect(routes.data.c02Str, "100 g");
      expect(routes.data.polyline, "abcd1234");
      expect(routesFromJson(jsonEncode(jsonData)), isA<Routes>());

      final jsonBack = routes.toJson();
      expect(jsonBack, jsonData);
    });

    test('routesFromJson and routesToJson', () {
      final jsonString = json.encode(jsonData);
      final routes = routesFromJson(jsonString);
      expect(routes.statusCode, 200);
      final jsonStringBack = routesToJson(routes);
      expect(json.decode(jsonStringBack), jsonData);
      expect(routesToJson(routes), jsonEncode(jsonData));
    });

    test('Routes.copyWith', () {
      final routes = Routes.fromJson(jsonData);
      final newRoutes = routes.copyWith(statusCode: 404, isSuccess: false);
      expect(newRoutes.statusCode, 404);
      expect(newRoutes.isSuccess, false);
      expect(newRoutes.data, routes.data);
      expect(routes.copyWith().statusCode, routes.statusCode);
      expect(routes.copyWith().isSuccess, routes.isSuccess);
    });

    test('Data.copyWith', () {
      final data = Data.fromJson(jsonData['data'] as Map<String, dynamic>);
      final newData = data.copyWith(durationMinutes: 60, fuel: 3.0);
      expect(newData.durationMinutes, 60);
      expect(newData.fuel, 3.0);
      expect(newData.distanceKilometers, data.distanceKilometers);
      expect(data.copyWith().durationMinutes, data.durationMinutes);
      expect(data.copyWith().fuel, data.fuel);
    });
  });

  group('GeoCoord', () {
    test('GeoCoord clamps latitude and normalizes longitude', () {
      const coord = GeoCoord(100.0, 200.0);
      expect(coord.latitude, 90.0);
      expect(coord.longitude, -160.0);
    });

    test('GeoCoord equality and hashCode', () {
      const a = GeoCoord(10.0, 20.0);
      const b = GeoCoord(10.0, 20.0);
      const c = GeoCoord(11.0, 21.0);
      expect(a, b);
      expect(a.hashCode, b.hashCode);
      expect(a == c, false);
    });

    test('GeoCoord.fromList', () {
      final coord = GeoCoord.fromList([15.0, 30.0]);
      expect(coord.latitude, 15.0);
      expect(coord.longitude, 30.0);
    });

    test('GeoCoord toString', () {
      const coord = GeoCoord(5.0, 10.0);
      expect(coord.toString(), 'GeoCoord(5.0, 10.0)');
    });
  });
}
