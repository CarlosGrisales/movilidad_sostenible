import 'package:appimotion_plus/models/manegement/headquarter_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('HeadquartersModel', () {
    final areaJson = {
      "areaId": "a1",
      "areaName": "Area 1",
      "isActive": true,
    };

    final headquarterZoneJson = {
      "zoneId": "z1",
      "country": "CountryX",
      "countryState": {
        "stateId": "s1",
        "state": "StateX",
        "cities": {
          "cityId": "c1",
          "cityName": "CityX",
        }
      }
    };

    final headquartersJson = {
      "headquartersId": "h1",
      "headquartersName": "HQ 1",
      "area": [areaJson],
      "headquarterZone": headquarterZoneJson,
    };

    test('fromJson and toJson with list of areas', () {
      final model = HeadquartersModel.fromJson(headquartersJson);
      expect(model.headquartersId, "h1");
      expect(model.headquartersName, "HQ 1");
      expect(model.areas.length, 1);
      expect(model.areas.first.areaId, "a1");
      expect(model.headquartersZone?.zoneId, "z1");

      final toJson = model.toJson();
      expect(toJson["headquartersId"], "h1");
      expect(toJson["headquartersName"], "HQ 1");
      expect((toJson["area"] as List).first["areaId"], "a1");
      expect(toJson["headquarterZone"]["zoneId"], "z1");
    });

    test('empty constructor', () {
      final model = HeadquartersModel.empty();
      expect(model.headquartersId, isEmpty);
      expect(model.headquartersName, isEmpty);
      expect(model.areas, isEmpty);
      expect(model.headquartersZone, isNull);
    });

    test('fromJson with single area object', () {
      final jsonWithSingleArea = Map<String, dynamic>.from(headquartersJson)
        ..["area"] = areaJson;
      final model = HeadquartersModel.fromJson(jsonWithSingleArea);
      expect(model.areas.length, 1);
      expect(model.areas.first.areaId, "a1");
    });

    test('fromJson with null headquarterZone', () {
      final jsonWithoutZone = Map<String, dynamic>.from(headquartersJson)
        ..remove("headquarterZone");
      final model = HeadquartersModel.fromJson(jsonWithoutZone);
      expect(model.headquartersZone, isNull);
    });
  });

  group('AreaModel', () {
    test('fromJson and toJson', () {
      final json = {"areaId": "a1", "areaName": "Area 1", "isActive": false};
      final model = AreaModel.fromJson(json);
      expect(model.areaId, "a1");
      expect(model.areaName, "Area 1");
      expect(model.isActive, false);

      final toJson = model.toJson();
      expect(toJson["areaId"], "a1");
      expect(toJson["areaName"], "Area 1");
      expect(toJson["isActive"], false);
    });

    test('empty constructor', () {
      final model = AreaModel.empty();
      expect(model.areaId, isEmpty);
      expect(model.areaName, isEmpty);
      expect(model.isActive, isNull);
    });

    test('fromJson with missing isActive', () {
      final json = {"areaId": "a2", "areaName": "Area 2"};
      final model = AreaModel.fromJson(json);
      expect(model.isActive, isNull);
    });
  });

  group('HeadquarterZoneModel', () {
    test('fromJson and toJson', () {
      final json = {
        "zoneId": "z1",
        "country": "CountryX",
        "countryState": {
          "stateId": "s1",
          "state": "StateX",
          "cities": {
            "cityId": "c1",
            "cityName": "CityX",
          }
        }
      };
      final model = HeadquarterZoneModel.fromJson(json);
      expect(model.zoneId, "z1");
      expect(model.country, "CountryX");
      expect(model.countryState.stateId, "s1");
      expect(model.countryState.cities.cityId, "c1");

      final toJson = model.toJson();
      expect(toJson["zoneId"], "z1");
      expect(toJson["country"], "CountryX");
      expect(toJson["countryState"]["stateId"], "s1");
      expect(toJson["countryState"]["cities"]["cityId"], "c1");
    });

    test('empty constructor', () {
      final model = HeadquarterZoneModel.empty();
      expect(model.zoneId, isEmpty);
      expect(model.country, isEmpty);
      expect(model.countryState.stateId, isEmpty);
      expect(model.countryState.cities.cityId, isEmpty);
    });
  });

  group('CountryState', () {
    test('fromJson with "cities" key', () {
      final json = {
        "stateId": "s1",
        "state": "StateX",
        "cities": {
          "cityId": "c1",
          "cityName": "CityX",
        }
      };
      final model = CountryState.fromJson(json);
      expect(model.stateId, "s1");
      expect(model.state, "StateX");
      expect(model.cities.cityId, "c1");
    });

    test('fromJson with "city" key', () {
      final json = {
        "stateId": "s2",
        "state": "StateY",
        "city": {
          "cityId": "c2",
          "cityName": "CityY",
        }
      };
      final model = CountryState.fromJson(json);
      expect(model.stateId, "s2");
      expect(model.state, "StateY");
      expect(model.cities.cityId, "c2");
    });

    test('toJson', () {
      final city = CityModel(cityId: "c3", cityName: "CityZ");
      final state = CountryState(stateId: "s3", state: "StateZ", cities: city);
      final json = state.toJson();
      expect(json["stateId"], "s3");
      expect(json["state"], "StateZ");
      expect(json["cities"]["cityId"], "c3");
    });

    test('empty constructor', () {
      final model = CountryState.empty();
      expect(model.stateId, isEmpty);
      expect(model.state, isEmpty);
      expect(model.cities.cityId, isEmpty);
    });
  });

  group('CityModel', () {
    test('fromJson and toJson', () {
      final json = {"cityId": "c1", "cityName": "CityX"};
      final model = CityModel.fromJson(json);
      expect(model.cityId, "c1");
      expect(model.cityName, "CityX");

      final toJson = model.toJson();
      expect(toJson["cityId"], "c1");
      expect(toJson["cityName"], "CityX");
    });

    test('empty constructor', () {
      final model = CityModel.empty();
      expect(model.cityId, isEmpty);
      expect(model.cityName, isEmpty);
    });
  });
}
