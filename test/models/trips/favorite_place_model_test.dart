import 'package:appimotion_plus/models/trips/favorite_place_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('FavoritePlaceModel', () {
    final json = {
      "id": "123",
      "latitude": 10.5,
      "longitude": 20.7,
      "addressDestination": "123 Main St",
      "namePlace": "Home",
    };

    test('fromJson creates correct instance', () {
      final model = FavoritePlaceModel.fromJson(json);

      expect(model.id, "123");
      expect(model.latitude, 10.5);
      expect(model.longitude, 20.7);
      expect(model.addressDestination, "123 Main St");
      expect(model.namePlace, "Home");
    });

    test('toJson returns correct map', () {
      final model = FavoritePlaceModel(
        id: "123",
        latitude: 10.5,
        longitude: 20.7,
        addressDestination: "123 Main St",
        namePlace: "Home",
      );

      final result = model.toJson();

      expect(result, json);
    });

    test('copyWith returns a copy with updated values', () {
      final model = FavoritePlaceModel(
        id: "123",
        latitude: 10.5,
        longitude: 20.7,
        addressDestination: "123 Main St",
        namePlace: "Home",
      );

      final copy = model.copyWith(
        id: "456",
        latitude: 11.0,
        longitude: 21.0,
        addressDestination: "456 Elm St",
        namePlace: "Work",
      );

      expect(copy.id, "456");
      expect(copy.latitude, 11.0);
      expect(copy.longitude, 21.0);
      expect(copy.addressDestination, "456 Elm St");
      expect(copy.namePlace, "Work");
    });

    test('copyWith returns identical object if no arguments given', () {
      final model = FavoritePlaceModel(
        id: "123",
        latitude: 10.5,
        longitude: 20.7,
        addressDestination: "123 Main St",
        namePlace: "Home",
      );

      final copy = model.copyWith();

      expect(copy.id, model.id);
      expect(copy.latitude, model.latitude);
      expect(copy.longitude, model.longitude);
      expect(copy.addressDestination, model.addressDestination);
      expect(copy.namePlace, model.namePlace);
    });

    test('fromJson handles null id', () {
      final jsonWithNullId = {
        "id": null,
        "latitude": 10.5,
        "longitude": 20.7,
        "addressDestination": "123 Main St",
        "namePlace": "Home",
      };

      final model = FavoritePlaceModel.fromJson(jsonWithNullId);

      expect(model.id, null);
      expect(model.latitude, 10.5);
      expect(model.longitude, 20.7);
      expect(model.addressDestination, "123 Main St");
      expect(model.namePlace, "Home");
    });
  });
}
