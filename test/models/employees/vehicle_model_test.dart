import 'package:appimotion_plus/models/employees/user_profile_model.dart';
import 'package:appimotion_plus/models/employees/vehicle_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('VehicleModel', () {
    final vehicleJson = {
      'id': 'v1',
      'brand': 'Toyota',
      'color': 'Red',
      'plate': 'ABC123',
      'numberOfSeats': 4,
      'usualTransportation': {
        'transportationId': 't1',
        'transportationName': 'Sedan'
      }
    };

    final vehicleJsonWithoutUsualTransportation = {
      'id': 'v2',
      'brand': 'Honda',
      'color': 'Blue',
      'plate': 'XYZ789',
      'numberOfSeats': 2,
      'usualTransportation': {
        'transportationId': null,
        'transportationName': null
      }
    };

    test('fromJson parses all fields correctly', () {
      final vehicle = VehicleModel.fromJson(vehicleJson);
      expect(vehicle.vehicleId, 'v1');
      expect(vehicle.brand, 'Toyota');
      expect(vehicle.color, 'Red');
      expect(vehicle.plate, 'ABC123');
      expect(vehicle.numberOfSeats, 4);
      expect(vehicle.usualTransportation.transportationId, 't1');
      expect(vehicle.usualTransportation.transportationName, 'Sedan');
    });

    test('fromJson uses defaults when fields are missing', () {
      final vehicle = VehicleModel.fromJson({
        'usualTransportation': {'': ''}
      });
      expect(vehicle.vehicleId, null);
      expect(vehicle.brand, 'DefaultBrand');
      expect(vehicle.color, 'DefaultColor');
      expect(vehicle.plate, 'DefaultPlate');
      expect(vehicle.numberOfSeats, 0);
      expect(vehicle.usualTransportation.transportationId, 'defaultId');
      expect(vehicle.usualTransportation.transportationName, 'defaultName');
    });

    test(
        'fromJson uses default vehicleTypeId if usualTransportation is missing',
        () {
      final vehicle =
          VehicleModel.fromJson(vehicleJsonWithoutUsualTransportation);
      expect(vehicle.usualTransportation.transportationId, 'defaultId');
      expect(vehicle.usualTransportation.transportationName, 'defaultName');
    });

    test('toJson returns correct map', () {
      final vehicle = VehicleModel(
        vehicleId: 'v3',
        brand: 'Ford',
        color: 'Black',
        plate: 'DEF456',
        numberOfSeats: 5,
        usualTransportation: UsualTransportation(
          transportationId: 'ID',
          transportationName: 'SUV',
        ),
      );
      final json = vehicle.toJson();
      expect(json['id'], 'v3');
      expect(json['brand'], 'Ford');
      expect(json['color'], 'Black');
      expect(json['plate'], 'DEF456');
      expect(json['numberOfSeats'], 5);
      expect(json['usualTransportation']['transportationId'], 'ID');
      expect(json['usualTransportation']['transportationName'], 'SUV');
    });
  });
}
