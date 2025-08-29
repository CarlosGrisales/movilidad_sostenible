import 'dart:convert';

import 'package:appimotion_plus/models/employees/user_profile_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('UserProfile', () {
    final clientJson = {"clientId": "c1", "socialReason": "Test Company"};

    final genderUserJson = {
      "genderUserId": "g1",
      "name": "Male",
      "urlIcon": "http://icon.url"
    };

    final usualTransportationJson = {
      "transportationId": "t1",
      "transportationName": "Car"
    };

    final headquartersJson = {
      "headquartersId": "hq1",
      "headquartersName": "HQ Name",
      "area": [
        {"areaId": "a1", "areaName": "Area 1", "isActive": true},
        {"areaId": "a2", "areaName": "Area 2", "isActive": false}
      ],
      "headquarterZone": {
        "zoneId": "z1",
        "country": "Country",
        "countryState": {
          "state": "State",
          "stateId": "s1",
          "cities": {"cityId": "c1", "cityName": "City"}
        }
      }
    };

    final userZoneJson = {
      "zoneId": "z1",
      "country": "Country",
      "countryState": {
        "state": "State",
        "stateId": "s1",
        "cities": {"cityId": "c1", "cityName": "City"}
      }
    };

    final userProfileJson = {
      "id": "u1",
      "isAdministrator": true,
      "isUser": false,
      "creationDate": "2024-01-01",
      "client": clientJson,
      "vehicles": ["Car", "Bike"],
      "usualTransportation": usualTransportationJson,
      "clientHeadquarters": headquartersJson,
      "userZone": userZoneJson,
      "genderUser": genderUserJson,
      "email": "user@email.com",
      "userName": "John",
      "userLastname": "Doe",
      "isOperator": true,
      "daysWorkWeek": ["Monday", "Tuesday"],
      "address": "123 Main St",
      "birthDate": "1990-01-01",
      "telephoneNumber": "123456789",
      "language": "en",
      "telephonePrefix": "+1"
    };

    test('Client fromJson and toJson', () {
      final client = Client.fromJson(clientJson);
      expect(client.clientId, "c1");
      expect(client.socialReason, "Test Company");
      expect(client.toJson(), clientJson);
    });

    test('GenderUser fromJson and toJson', () {
      final gender = GenderUser.fromJson(genderUserJson);
      expect(gender.genderUserId, "g1");
      expect(gender.name, "Male");
      expect(gender.urlIcon, "http://icon.url");
      expect(gender.toJson(), genderUserJson);
    });

    test('UsualTransportation fromJson and toJson', () {
      final transport = UsualTransportation.fromJson(usualTransportationJson);
      expect(transport.transportationId, "t1");
      expect(transport.transportationName, "Car");
      expect(transport.toJson(), usualTransportationJson);
    });

    test('UserProfile fromJson and toJson', () {
      final userProfile = UserProfile.fromJson(userProfileJson);
      expect(userProfile.id, "u1");
      expect(userProfile.isAdministrator, true);
      expect(userProfile.isUser, false);
      expect(userProfile.creationDate, "2024-01-01");
      expect(userProfile.client.clientId, "c1");
      expect(userProfile.vehicles, ["Car", "Bike"]);
      expect(userProfile.usualTransportation?.transportationId, "t1");
      expect(userProfile.clientHeadquarters.headquartersId, "hq1");
      expect(userProfile.userZone.zoneId, "z1");
      expect(userProfile.genderUser.genderUserId, "g1");
      expect(userProfile.email, "user@email.com");
      expect(userProfile.userName, "John");
      expect(userProfile.userLastname, "Doe");
      expect(userProfile.isOperator, true);
      expect(userProfile.daysWorkWeek, ["Monday", "Tuesday"]);
      expect(userProfile.address, "123 Main St");
      expect(userProfile.birthDate, "1990-01-01");
      expect(userProfile.telephoneNumber, "123456789");
      expect(userProfile.language, "en");
      expect(userProfile.telephonePrefix, "+1");

      final json = userProfile.toJson();
      expect(json["id"], "u1");
      expect(json["client"], clientJson);
      expect(json["genderUser"], genderUserJson);
      expect(json["usualTransportation"], usualTransportationJson);
      expect(json["daysWorkWeek"], ["Monday", "Tuesday"]);
    });

    test('userProfileFromJson and userProfileToJson', () {
      final jsonStr = jsonEncode(userProfileJson);
      final userProfile = userProfileFromJson(jsonStr);
      expect(userProfile.id, "u1");
      final encoded = userProfileToJson(userProfile);
      expect(json.decode(encoded)["id"], "u1");
    });

    test('UserProfile handles null and missing optional fields', () {
      final minimalJson = {
        "id": "u2",
        "client": clientJson,
        "clientHeadquarters": headquartersJson,
        "userZone": userZoneJson,
        "genderUser": genderUserJson,
        "email": "user2@email.com",
        "userName": "Jane",
        "userLastname": "Smith",
        "daysWorkWeek": ["Wednesday"],
        "address": "456 Main St",
        "birthDate": "1992-02-02",
        "telephoneNumber": "987654321",
        "language": "es",
        "telephonePrefix": "+34"
      };
      final userProfile = UserProfile.fromJson(minimalJson);
      expect(userProfile.id, "u2");
      expect(userProfile.isAdministrator, false);
      expect(userProfile.isUser, false);
      expect(userProfile.vehicles, []);
      expect(userProfile.usualTransportation, null);
      expect(userProfile.isOperator, false);
    });
  });
}
