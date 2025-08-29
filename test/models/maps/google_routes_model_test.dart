import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:appimotion_plus/models/maps/google_routes_model.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

void main() {
  group('GoogleRoutes Model', () {
    test('GoogleRoutes.fromJson and toJson', () {
      final json = {
        "routes": [
          {
            "legs": [
              {
                "distanceMeters": 1000,
                "duration": "10m",
                "staticDuration": "10m",
                "polyline": {"encodedPolyline": "abcd"},
                "startLocation": {
                  "latLng": {"latitude": 1.0, "longitude": 2.0}
                },
                "endLocation": {
                  "latLng": {"latitude": 3.0, "longitude": 4.0}
                },
                "steps": [
                  {
                    "distanceMeters": 500,
                    "staticDuration": "5m",
                    "startLocation": {
                      "latLng": {"latitude": 1.0, "longitude": 2.0}
                    },
                    "endLocation": {
                      "latLng": {"latitude": 2.0, "longitude": 3.0}
                    },
                    "navigationInstruction": {
                      "maneuver": "TURN_LEFT",
                      "instructions": "Turn left"
                    },
                    "localizedValues": {
                      "distance": {"text": "500 m"},
                      "staticDuration": {"text": "5m"}
                    },
                    "travelMode": "DRIVE"
                  }
                ],
                "localizedValues": {
                  "distance": {"text": "1 km"},
                  "duration": {"text": "10m"},
                  "staticDuration": {"text": "10m"}
                }
              }
            ],
            "distanceMeters": 1000,
            "duration": "10m"
          }
        ]
      };

      final routes = GoogleRoutes.fromJson(json);
      expect(routes.routes.length, 1);
      final route = routes.routes.first;
      expect(route.legs.length, 1);
      expect(route.distanceMeters, 1000);
      expect(route.duration, "10m");

      final leg = route.legs.first;
      expect(leg.distanceMeters, 1000);
      expect(leg.polyline.encodedPolyline, "abcd");
      expect(leg.startLocation.latLng.latitude, 1.0);
      expect(leg.endLocation.latLng.longitude, 4.0);
      expect(leg.steps.length, 1);

      final step = leg.steps.first;
      expect(step.distanceMeters, 500);
      expect(step.navigationInstruction?.maneuver, "TURN_LEFT");
      expect(step.travelMode, TransportMode.drive);
      expect(googleRoutesFromJson(jsonEncode(json)), isA<GoogleRoutes>());

      final toJson = routes.toJson();
      expect(toJson["routes"], isA<List>());

      final routeJson = {
        "routes": [
          {"distanceMeters": 1000, "duration": "10m"}
        ]
      };

      expect(Route.fromJson(routeJson).legs, isEmpty);
    });

    test('RouteJson toJson', () {
      final routeJson = RouteJson(
        origin: const LatLng(1.1, 2.2),
        destination: const LatLng(3.3, 4.4),
        travelMode: "DRIVE",
        languageCode: "en",
        units: "METRIC",
      );
      final map = routeJson.toJson();
      expect(map["origin"]["location"]["latLng"]["latitude"], 1.1);
      expect(map["destination"]["location"]["latLng"]["longitude"], 4.4);
      expect(map["travelMode"], "DRIVE");
      expect(map["languageCode"], "en");
      expect(map["units"], "METRIC");
      expect(googleRoutesToJson(routeJson), jsonEncode(map));
    });

    test('Coordinates.fromJson and toJson', () {
      final coords = Coordinates.fromJson({"latitude": 5.5, "longitude": 6.6});
      expect(coords.latitude, 5.5);
      expect(coords.longitude, 6.6);
      expect(coords.toJson(), {"latitude": 5.5, "longitude": 6.6});
    });

    test('EnumValues reverse mapping', () {
      expect(travelModeValues.reverse[TransportMode.drive], "DRIVE");
      expect(travelModeValues.reverse[TransportMode.walk], "WALK");
      expect(travelModeValues.reverse[TransportMode.bicycle], "BICYCLE");
    });

    test('Handles missing/empty fields gracefully', () {
      final emptyRoute = GoogleRoutes.fromJson({});
      expect(emptyRoute.routes, isEmpty);

      final emptyLeg = Leg.fromJson({});
      expect(emptyLeg.distanceMeters, 0);
      expect(emptyLeg.polyline.encodedPolyline, "");
      expect(emptyLeg.steps, isEmpty);

      final emptyStep = Steps.fromJson({});
      expect(emptyStep.distanceMeters, 0);
      expect(emptyStep.travelMode, TransportMode.drive);
    });
  });
}
