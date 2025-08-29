import 'package:appimotion_plus/models/identity/user.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('UserAppimotion', () {
    test('should create a UserAppimotion with given values', () {
      const user = UserAppimotion(id: '123', token: 'abc', codigo: 'xyz');
      expect(user.id, '123');
      expect(user.token, 'abc');
      expect(user.codigo, 'xyz');
    });

    test('copyWith should update token only', () {
      const user = UserAppimotion(id: '1', token: 'old', codigo: 'code');
      final updated = user.copyWith(token: 'new');
      expect(updated.token, 'new');
      expect(updated.codigo, isNull);
      expect(updated.id, isNull);
    });

    test('copyWithCode should update codigo only', () {
      const user = UserAppimotion(id: '1', token: 't', codigo: 'oldCode');
      final updated = user.copyWithCode(codigo: 'newCode');
      expect(updated.codigo, 'newCode');
      expect(updated.token, isNull);
      expect(updated.id, isNull);
    });

    test('copyWithId should update codigo only (possible bug)', () {
      const user = UserAppimotion(id: '1', token: 't', codigo: 'oldCode');
      final updated = user.copyWithId(codigo: 'newId');
      expect(updated.codigo, 'newId');
      expect(updated.token, isNull);
      expect(updated.id, isNull);
    });

    test('copyWith returns new instance', () {
      const user = UserAppimotion(token: 'a');
      final updated = user.copyWith(token: 'b');
      expect(identical(user, updated), isFalse);
    });
  });
}
