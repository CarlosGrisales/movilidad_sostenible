import 'package:appimotion_plus/config/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('L10n', () {
    test('all contains supported locales', () {
      expect(L10n.all, isA<List<Locale>>());
      expect(L10n.all.length, 2);
      expect(L10n.all, contains(const Locale('en')));
      expect(L10n.all, contains(const Locale('es')));
    });

    test('all locales are unique', () {
      final uniqueLocales = L10n.all.toSet();
      expect(uniqueLocales.length, L10n.all.length);
    });
  });
}
