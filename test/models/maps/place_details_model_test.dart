import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:appimotion_plus/models/maps/place_details_model.dart';

void main() {
  group('PlaceDetails', () {
    final jsonMap = {
      "result": {
        "formatted_address": "123 Main St, City, Country",
        "geometry": {
          "location": {"lat": 12.34, "lng": 56.78}
        },
        "name": "Test Place",
        "place_id": "abcdef123456"
      },
      "status": "OK"
    };

    test('fromJson creates correct PlaceDetails object', () {
      final details = PlaceDetails.fromJson(jsonMap);

      expect(details.status, "OK");
      expect(details.result.formattedAddress, "123 Main St, City, Country");
      expect(details.result.name, "Test Place");
      expect(details.result.placeId, "abcdef123456");
      expect(details.result.geometry.location.lat, 12.34);
      expect(details.result.geometry.location.lng, 56.78);
      expect(placeDetailsFromJson(jsonEncode(jsonMap)), isA<PlaceDetails>());
    });

    test('toJson returns correct map', () {
      final details = PlaceDetails.fromJson(jsonMap);
      final map = details.toJson();

      expect(map["status"], "OK");
      expect(map["result"]["formatted_address"], "123 Main St, City, Country");
      expect(map["result"]["name"], "Test Place");
      expect(map["result"]["place_id"], "abcdef123456");
      expect(map["result"]["geometry"]["location"]["lat"], 12.34);
      expect(map["result"]["geometry"]["location"]["lng"], 56.78);
      expect(placeDetailsToJson(details), jsonEncode(jsonMap));
    });

    test('placeDetailsFromJson and placeDetailsToJson work correctly', () {
      final jsonString = jsonEncode(jsonMap);
      final details = placeDetailsFromJson(jsonString);

      expect(details.status, "OK");
      expect(details.result.name, "Test Place");

      final encoded = placeDetailsToJson(details);
      expect(jsonDecode(encoded), jsonMap);
    });
  });

  group('Result', () {
    final resultMap = {
      "formatted_address": "456 Another St, City, Country",
      "geometry": {
        "location": {"lat": 98.76, "lng": 54.32}
      },
      "name": "Another Place",
      "place_id": "xyz987"
    };

    test('fromJson creates correct Result object', () {
      final result = Result.fromJson(resultMap);

      expect(result.formattedAddress, "456 Another St, City, Country");
      expect(result.name, "Another Place");
      expect(result.placeId, "xyz987");
      expect(result.geometry.location.lat, 98.76);
      expect(result.geometry.location.lng, 54.32);
    });

    test('toJson returns correct map', () {
      final result = Result.fromJson(resultMap);
      final map = result.toJson();

      expect(map["formatted_address"], "456 Another St, City, Country");
      expect(map["name"], "Another Place");
      expect(map["place_id"], "xyz987");
      expect(map["geometry"]["location"]["lat"], 98.76);
      expect(map["geometry"]["location"]["lng"], 54.32);
    });
  });

  group('Geometry', () {
    final geometryMap = {
      "location": {"lat": 1.23, "lng": 4.56}
    };

    test('fromJson creates correct Geometry object', () {
      final geometry = Geometry.fromJson(geometryMap);

      expect(geometry.location.lat, 1.23);
      expect(geometry.location.lng, 4.56);
    });

    test('toJson returns correct map', () {
      final geometry = Geometry.fromJson(geometryMap);
      final map = geometry.toJson();

      expect(map["location"]["lat"], 1.23);
      expect(map["location"]["lng"], 4.56);
    });
  });

  group('Location', () {
    final locationMap = {"lat": 7.89, "lng": 0.12};

    test('fromJson creates correct Location object', () {
      final location = Location.fromJson(locationMap);

      expect(location.lat, 7.89);
      expect(location.lng, 0.12);
    });

    test('toJson returns correct map', () {
      final location = Location.fromJson(locationMap);
      final map = location.toJson();

      expect(map["lat"], 7.89);
      expect(map["lng"], 0.12);
    });
  });

  group('Viewport', () {
    final viewportMap = {
      "northeast": {"lat": 10.0, "lng": 20.0},
      "southwest": {"lat": 5.0, "lng": 15.0}
    };

    test('fromJson creates correct Viewport object', () {
      final viewport = Viewport.fromJson(viewportMap);

      expect(viewport.northeast.lat, 10.0);
      expect(viewport.northeast.lng, 20.0);
      expect(viewport.southwest.lat, 5.0);
      expect(viewport.southwest.lng, 15.0);
    });

    test('toJson returns correct map', () {
      final viewport = Viewport.fromJson(viewportMap);
      final map = viewport.toJson();

      expect(map["northeast"]["lat"], 10.0);
      expect(map["northeast"]["lng"], 20.0);
      expect(map["southwest"]["lat"], 5.0);
      expect(map["southwest"]["lng"], 15.0);
    });
  });
}
