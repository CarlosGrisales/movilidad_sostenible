import 'package:appimotion_plus/models/manegement/get_user_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('GetUserModel', () {
    test('fromJson parses correctly with all fields present', () {
      final json = {
        'data': {
          'userName': 'John',
          'userLastname': 'Doe',
          'clientHeadquarters': {
            'area': {'areaName': 'Engineering'}
          }
        }
      };

      final user = GetUserModel.fromJson(json);

      expect(user.name, 'John');
      expect(user.lastName, 'Doe');
      expect(user.position, 'Engineering');
      expect(user.fullName, 'John Doe');
    });

    test('fromJson handles missing nested fields gracefully', () {
      final json = {
        'data': {
          'userName': 'Jane',
          'userLastname': 'Smith',
          'clientHeadquarters': null
        }
      };

      final user = GetUserModel.fromJson(json);

      expect(user.name, 'Jane');
      expect(user.lastName, 'Smith');
      expect(user.position, '');
      expect(user.fullName, 'Jane Smith');
    });

    test('fromJson handles missing area gracefully', () {
      final json = {
        'data': {
          'userName': 'Alice',
          'userLastname': 'Brown',
          'clientHeadquarters': {}
        }
      };

      final user = GetUserModel.fromJson(json);

      expect(user.name, 'Alice');
      expect(user.lastName, 'Brown');
      expect(user.position, '');
    });

    test('copyWith returns a new instance with updated values', () {
      const user = GetUserModel(
        name: 'John',
        lastName: 'Doe',
        position: 'Engineering',
      );

      final updated = user.copyWith(name: 'Jane', position: 'HR');

      expect(updated.name, 'Jane');
      expect(updated.lastName, 'Doe');
      expect(updated.position, 'HR');
      expect(updated.fullName, 'Jane Doe');
    });

    test('copyWith returns the same values if no arguments are provided', () {
      const user = GetUserModel(
        name: 'John',
        lastName: 'Doe',
        position: 'Engineering',
      );

      final copied = user.copyWith();

      expect(copied.name, 'John');
      expect(copied.lastName, 'Doe');
      expect(copied.position, 'Engineering');
    });
  });
}
