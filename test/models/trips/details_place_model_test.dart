import 'package:appimotion_plus/models/trips/details_place_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('GooglePlaceDetails', () {
    final json = {
      "id": "place123",
      "formattedAddress": "123 Main St, City",
      "location": {
        "latitude": 10.5,
        "longitude": 20.7,
      },
      "displayName": {"text": "Main Text", "languageCode": "Secondary Text"}
    };

    test('fromJson creates correct instance', () {
      final details = GooglePlaceDetails.fromJson(json);

      expect(details.id, "place123");
      expect(details.formattedAddress, "123 Main St, City");
      expect(details.location.latitude, 10.5);
      expect(details.location.longitude, 20.7);
      expect(details.displayName.text, "Main Text");
      expect(details.displayName.languageCode, "Secondary Text");
    });

    test('toJson returns correct map', () {
      final details = GooglePlaceDetails.fromJson(json);
      final map = details.toJson();

      expect(map["id"], "place123");
      expect(map["formattedAddress"], "123 Main St, City");
      expect(map["location"], {
        "latitude": 10.5,
        "longitude": 20.7,
      });
      expect(map["displayName"],
          {"text": "Main Text", "languageCode": "Secondary Text"});
    });

    test('fromJson handles missing fields', () {
      final minimalJson = {
        "location": {"latitude": 0, "longitude": 0},
        "displayName": {"text": "", "languageCode": ""}
      };
      final details = GooglePlaceDetails.fromJson(minimalJson);

      expect(details.id, "");
      expect(details.formattedAddress, "");
      expect(details.location.latitude, 0.0);
      expect(details.location.longitude, 0.0);
      expect(details.displayName.text, "");
      expect(details.displayName.languageCode, "");
    });
  });

  group('GoogleLocation', () {
    test('fromJson and toJson', () {
      final json = {"latitude": 1.1, "longitude": 2.2};
      final loc = GoogleLocation.fromJson(json);
      expect(loc.latitude, 1.1);
      expect(loc.longitude, 2.2);

      final map = loc.toJson();
      expect(map, {"latitude": 1.1, "longitude": 2.2});
    });

    test('fromJson handles nulls', () {
      final loc = GoogleLocation.fromJson({});
      expect(loc.latitude, 0.0);
      expect(loc.longitude, 0.0);
    });
  });

  group('GoogleDisplayName', () {
    test('fromJson and toJson', () {
      final json = {"text": "A", "languageCode": "B"};
      final dn = GoogleDisplayName.fromJson(json);
      expect(dn.text, "A");
      expect(dn.languageCode, "B");

      final map = dn.toJson();
      expect(map, {"text": "A", "languageCode": "B"});
    });

    test('fromJson handles nulls', () {
      final dn = GoogleDisplayName.fromJson({});
      expect(dn.text, "");
      expect(dn.languageCode, "");
    });
  });
}
