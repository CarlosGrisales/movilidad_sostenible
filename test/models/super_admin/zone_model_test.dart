import 'dart:convert';

import 'package:appimotion_plus/models/super_admin/zone_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Zones', () {
    test('should parse from JSON and convert back to JSON', () {
      final jsonData = {
        "data": {
          "zoneId": "z1",
          "country": "Colombia",
          "countryState": {
            "stateId": "s1",
            "state": "Antioquia",
            "city": {"cityId": "c1", "cityName": "Medellin"}
          }
        }
      };

      final zones = Zones.fromJson(jsonData);
      expect(zones.zone.zoneId, "z1");
      expect(zones.zone.country, "Colombia");
      expect(zones.zone.countryState.stateId, "s1");
      expect(zones.zone.countryState.state, "Antioquia");
      expect(zones.zone.countryState.city.cityId, "c1");
      expect(zones.zone.countryState.city.cityName, "Medellin");
      expect(zonesFromJson(jsonEncode(jsonData)), isA<Zones>());
      expect(zonesToJson(zones), jsonEncode(jsonData));

      final toJson = zones.toJson();
      expect(toJson, jsonData);
    });
  });

  group('Zone', () {
    test('should create an instance with given values', () {
      final city = City(cityId: "c2", cityName: "Bogota");
      final state =
          CountryState(stateId: "s2", state: "Cundinamarca", city: city);
      final zone = Zone(zoneId: "z2", country: "Colombia", countryState: state);

      expect(zone.zoneId, "z2");
      expect(zone.country, "Colombia");
      expect(zone.countryState, state);
      expect(zone.countryState.city, city);
    });

    test('should parse from JSON', () {
      final json = {
        "zoneId": "z3",
        "country": "Peru",
        "countryState": {
          "stateId": "s3",
          "state": "Lima",
          "city": {"cityId": "c3", "cityName": "Lima"}
        }
      };
      final zone = Zone.fromJson(json);
      expect(zone.zoneId, "z3");
      expect(zone.country, "Peru");
      expect(zone.countryState.stateId, "s3");
      expect(zone.countryState.state, "Lima");
      expect(zone.countryState.city.cityId, "c3");
      expect(zone.countryState.city.cityName, "Lima");
    });
  });

  group('CountryState', () {
    test('should create an instance with given values', () {
      final city = City(cityId: "c4", cityName: "Quito");
      final state = CountryState(stateId: "s4", state: "Pichincha", city: city);

      expect(state.stateId, "s4");
      expect(state.state, "Pichincha");
      expect(state.city, city);
    });

    test('should parse from JSON', () {
      final json = {
        "stateId": "s5",
        "state": "Guayas",
        "city": {"cityId": "c5", "cityName": "Guayaquil"}
      };
      final state = CountryState.fromJson(json);
      expect(state.stateId, "s5");
      expect(state.state, "Guayas");
      expect(state.city.cityId, "c5");
      expect(state.city.cityName, "Guayaquil");
    });
  });

  group('City', () {
    test('should create an instance with given values', () {
      final city = City(cityId: "c6", cityName: "Cusco");
      expect(city.cityId, "c6");
      expect(city.cityName, "Cusco");
    });

    test('should parse from JSON', () {
      final json = {"cityId": "c7", "cityName": "Arequipa"};
      final city = City.fromJson(json);
      expect(city.cityId, "c7");
      expect(city.cityName, "Arequipa");
    });
  });
}
