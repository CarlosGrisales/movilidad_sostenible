import 'package:appimotion_plus/models/manegement/gender_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('GenderModel', () {
    test('should create an instance with given values', () {
      final gender = GenderModel('1', 'Male', 'http://icon.url', true);

      expect(gender.id, '1');
      expect(gender.name, 'Male');
      expect(gender.urlIcon, 'http://icon.url');
      expect(gender.isActive, true);
    });

    test('should allow null values', () {
      final gender = GenderModel(null, null, null, null);

      expect(gender.id, isNull);
      expect(gender.name, isNull);
      expect(gender.urlIcon, isNull);
      expect(gender.isActive, isNull);
    });

    test('should allow partial values', () {
      final gender = GenderModel('2', null, 'icon.png', false);

      expect(gender.id, '2');
      expect(gender.name, isNull);
      expect(gender.urlIcon, 'icon.png');
      expect(gender.isActive, false);
    });
  });
}
