import 'package:appimotion_plus/models/routes/bussines_route.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('BusinessRoute', () {
    test('fromJson and toJson should work correctly', () {
      final json = {
        "id": "1",
        "businessRouteId": "BR-001",
        "capacityBusinessRoute": 40,
        "name": "Route A",
        "businessPoint": 5,
        "spaceAvailable": 10,
        "durationMinutes": "30",
        "code": "CODE123",
        "tracedRoute": [
          {"latitude": 10.0, "longitude": 20.0},
          {"latitude": 11.0, "longitude": 21.0}
        ],
        "canStart": true,
        "startTime": "08:00",
        "endTime": "09:00"
      };

      final route = BusinessRoute.fromJson(json);

      expect(route.id, "1");
      expect(route.businessRouteId, "BR-001");
      expect(route.capacityBusinessRoute, 40);
      expect(route.name, "Route A");
      expect(route.businessPoint, 5);
      expect(route.spaceAvailable, 10);
      expect(route.durationMinutes, "30");
      expect(route.code, "CODE123");
      expect(route.tracedRoute.length, 2);
      expect(route.tracedRoute[0].latitude, 10.0);
      expect(route.tracedRoute[1].longitude, 21.0);
      expect(route.canStart, true);
      expect(route.startTime, "08:00");
      expect(route.endTime, "09:00");

      final toJson = route.toJson();
      expect(toJson["id"], "1");
      expect(toJson["businessRouteId"], "BR-001");
      expect(toJson["capacityBusinessRoute"], 40);
      expect(toJson["name"], "Route A");
      expect(toJson["businessPoint"], 5);
      expect(toJson["spaceAvailable"], 10);
      expect(toJson["durationMinutes"], "30");
      expect(toJson["tracedRoute"], isA<List>());
      expect(toJson["canStart"], true);
      expect(toJson["endTime"], "09:00");
    });
  });

  group('LocationsPointsStopsRoute', () {
    test('fromJson and toJson should work correctly', () {
      final json = {
        'pointName': 'Stop 1',
        'address': '123 Main St',
        'latitude': 12.34,
        'longitude': 56.78,
        'timePassageBus': '08:10',
        'timeUntilNextStop': 5,
      };

      final stop = LocationsPointsStopsRoute.fromJson(json);

      expect(stop.pointName, 'Stop 1');
      expect(stop.address, '123 Main St');
      expect(stop.latitude, 12.34);
      expect(stop.longitude, 56.78);
      expect(stop.timePassageBus, '08:10');
      expect(stop.timeUntilNextStop, 5);

      final toJson = stop.toJson();
      expect(toJson['pointName'], 'Stop 1');
      expect(toJson['address'], '123 Main St');
      expect(toJson['latitude'], 12.34);
      expect(toJson['longitude'], 56.78);
      expect(toJson['timePassageBus'], '08:10');
      expect(toJson['timeUntilNextStop'], 5);
    });
  });

  group('RelevantLocation', () {
    test('fromJson and toJson should work correctly', () {
      final json = {
        'address': '456 Elm St',
        'latitude': 22.33,
        'longitude': 44.55,
      };

      final location = RelevantLocation.fromJson(json);

      expect(location.address, '456 Elm St');
      expect(location.latitude, 22.33);
      expect(location.longitude, 44.55);

      final toJson = location.toJson();
      expect(toJson['address'], '456 Elm St');
      expect(toJson['latitude'], 22.33);
      expect(toJson['longitude'], 44.55);
    });
  });

  group('TracedRoute', () {
    test('fromJson and toJson should work correctly', () {
      final json = {
        "latitude": 99.99,
        "longitude": 88.88,
      };

      final traced = TracedRoute.fromJson(json);

      expect(traced.latitude, 99.99);
      expect(traced.longitude, 88.88);

      final toJson = traced.toJson();
      expect(toJson["latitude"], 99.99);
      expect(toJson["longitude"], 88.88);
    });
  });
}
