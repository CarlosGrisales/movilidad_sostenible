import 'package:appimotion_plus/models/manegement/category_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('CategoryClaimsModel', () {
    test('fromJson returns correct model with valid data', () {
      final json = {
        'categoryId': 'cat1',
        'vehicleCategory': 'Car',
        'vehiculeTypes': [
          {
            'vehicleTypeId': 'v1',
            'transportationName': 'Sedan',
            'transportationPoints': 10.5,
            'numberPassengers': 4,
          }
        ],
        'urlIcon': 'http://icon.url',
        'isShared': true,
        'travelMode': 'driving',
      };

      final model = CategoryClaimsModel.fromJson(json);

      expect(model.categoryId, 'cat1');
      expect(model.vehicleCategory, 'Car');
      expect(model.vehicleTypes.length, 1);
      expect(model.vehicleTypes.first.vehicleTypeId, 'v1');
      expect(model.urlIcon, 'http://icon.url');
      expect(model.isShared, true);
      expect(model.travelMode, 'driving');
    });

    test('fromJson handles missing and null fields', () {
      final json = {
        // All fields missing or null
        'vehiculeTypes': null,
        'isShared': null,
      };

      final model = CategoryClaimsModel.fromJson(json);

      expect(model.categoryId, '');
      expect(model.vehicleCategory, '');
      expect(model.vehicleTypes, []);
      expect(model.urlIcon, '');
      expect(model.isShared, false);
      expect(model.travelMode, '');
    });
  });

  group('VehicleTypeModel', () {
    test('fromJson returns correct model with valid data', () {
      final json = {
        'vehicleTypeId': 'v2',
        'transportationName': 'Bus',
        'transportationPoints': 5,
        'numberPassengers': 40,
      };

      final model = VehicleTypeModel.fromJson(json);

      expect(model.vehicleTypeId, 'v2');
      expect(model.transportationName, 'Bus');
      expect(model.transportationPoints, 5.0);
      expect(model.numberPassengers, 40);
    });

    test('fromJson handles missing and null fields', () {
      final model = VehicleTypeModel.fromJson({});

      expect(model.vehicleTypeId, 'sin dato');
      expect(model.transportationName, 'sin dato');
      expect(model.transportationPoints, 0.0);
      expect(model.numberPassengers, 0);
    });

    test('fromJson handles transportationPoints as int', () {
      final json = {
        'transportationPoints': 7,
      };

      final model = VehicleTypeModel.fromJson(json);

      expect(model.transportationPoints, 7.0);
    });
  });

  group('VehicleSuggestedModel', () {
    test('fromJson returns correct model with valid data', () {
      final json = {
        'categoryId': 'cat2',
        'vehicleCategory': 'Bike',
      };

      final model = VehicleSuggestedModel.fromJson(json);

      expect(model.categoryId, 'cat2');
      expect(model.vehicleCategory, 'Bike');
    });

    test('fromJson handles missing fields', () {
      final model = VehicleSuggestedModel.fromJson({});

      expect(model.categoryId, 'Desconocido');
      expect(model.vehicleCategory, 'Sin categoría');
    });
  });
}
