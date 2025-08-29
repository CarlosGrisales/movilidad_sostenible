import 'dart:convert';
import 'package:appimotion_plus/models/employees/awards_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Awards Model', () {
    test('Award fromJson and toJson', () {
      final awardJson = {
        "id": "1",
        "description": "Employee of the Month",
        "pointsRequired": 100.0,
        "state": true,
      };

      final award = Award.fromJson(awardJson);

      expect(award.id, "1");
      expect(award.description, "Employee of the Month");
      expect(award.pointsRequired, 100.0);
      expect(award.state, true);

      final toJson = award.toJson();
      expect(toJson, awardJson);
    });

    test('Awards fromJson and toJson', () {
      final awardsJson = {
        "awards": [
          {
            "id": "1",
            "description": "Employee of the Month",
            "pointsRequired": 100.0,
            "state": true,
          },
          {
            "id": "2",
            "description": "Best Attendance",
            "pointsRequired": 50.0,
            "state": false,
          }
        ]
      };

      final awards = Awards.fromJson(awardsJson);

      expect(awards.awards.length, 2);
      expect(awards.awards[0].id, "1");
      expect(awards.awards[1].description, "Best Attendance");
      expect(awardsFromJson(jsonEncode(awardsJson)), isA<Awards>());

      final toJson = awards.toJson();
      expect(toJson, awardsJson);
      expect(awardsToJson(awards), jsonEncode(awardsJson));
    });

    test('awardsFromJson and awardsToJson functions', () {
      const jsonString = '''
      {
        "awards": [
          {
            "id": "1",
            "description": "Employee of the Month",
            "pointsRequired": 100.0,
            "state": true
          }
        ]
      }
      ''';

      final awards = awardsFromJson(jsonString);
      expect(awards.awards.length, 1);
      expect(awards.awards[0].id, "1");

      final encoded = awardsToJson(awards);
      final decoded = json.decode(encoded);
      expect(decoded["awards"][0]["description"], "Employee of the Month");
    });
  });
}
