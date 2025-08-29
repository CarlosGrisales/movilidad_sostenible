import 'package:appimotion_plus/models/super_admin/telephoneprefix_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('PrefixModel', () {
    test('should create an instance with given values', () {
      const model = PrefixModel(id: '1', country: 'Colombia', prefix: '+57');
      expect(model.id, '1');
      expect(model.country, 'Colombia');
      expect(model.prefix, '+57');
    });

    test('should allow null values', () {
      const model = PrefixModel(id: null, country: null, prefix: null);
      expect(model.id, isNull);
      expect(model.country, isNull);
      expect(model.prefix, isNull);
    });

    test('should allow partial values', () {
      const model = PrefixModel(id: '2', country: null, prefix: '+1');
      expect(model.id, '2');
      expect(model.country, isNull);
      expect(model.prefix, '+1');
    });

    test('should convert from JSON', () {
      final json = {
        'id': '3',
        'country': 'USA',
        'prefix': '+1',
      };
      final model = PrefixModel.fromJson(json);
      expect(model.id, '3');
      expect(model.country, 'USA');
      expect(model.prefix, '+1');
    });

    test('should convert to JSON', () {
      const model = PrefixModel(id: '4', country: 'Canada', prefix: '+1');
      final json = model.toJson();
      expect(json, {
        'id': '4',
        'country': 'Canada',
        'prefix': '+1',
      });
    });

    test('should create a copy with modified values', () {
      const model = PrefixModel(id: '5', country: 'Mexico', prefix: '+52');
      final updatedModel = model.copyWith(country: 'Argentina', prefix: '+54');
      expect(updatedModel.id, '5');
      expect(updatedModel.country, 'Argentina');
      expect(updatedModel.prefix, '+54');
    });

    test('copyWith should retain original values if no new values are provided',
        () {
      const model = PrefixModel(id: '6', country: 'Brazil', prefix: '+55');
      final updatedModel = model.copyWith();
      expect(updatedModel.id, '6');
      expect(updatedModel.country, 'Brazil');
      expect(updatedModel.prefix, '+55');
    });
  });
}
