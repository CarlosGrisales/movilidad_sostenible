import 'dart:convert';
import 'package:appimotion_plus/models/employees/topincurrentcampaign.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Topincurrentcampaign Model', () {
    test('fromJson and toJson', () {
      final jsonMap = {
        'name': 'Alice',
        'accumulatedPoints': 150.5,
      };

      final top = Topincurrentcampaign.fromJson(jsonMap);

      expect(top.name, 'Alice');
      expect(top.accumulatedPoints, 150.5);

      final toJson = top.toJson();
      expect(toJson, jsonMap);
    });

    test('fromJson with null values', () {
      final jsonMap = {
        'name': null,
        'accumulatedPoints': null,
      };

      final top = Topincurrentcampaign.fromJson(jsonMap);

      expect(top.name, null);
      expect(top.accumulatedPoints, null);

      final toJson = top.toJson();
      expect(toJson, jsonMap);
    });

    test('toJson returns correct map', () {
      final top = Topincurrentcampaign(
        name: 'Bob',
        accumulatedPoints: 200.0,
      );

      final jsonMap = top.toJson();
      expect(jsonMap['name'], 'Bob');
      expect(jsonMap['accumulatedPoints'], 200.0);
    });

    test('fromJson parses double correctly', () {
      final jsonMap = {
        'name': 'Charlie',
        'accumulatedPoints': 99,
      };

      final top = Topincurrentcampaign.fromJson(jsonMap);

      expect(top.name, 'Charlie');
      expect(top.accumulatedPoints, 99.0);
    });

    test('JSON encode/decode integration', () {
      final top = Topincurrentcampaign(
        name: 'Diana',
        accumulatedPoints: 300.75,
      );

      final encoded = jsonEncode(top.toJson());
      final decoded = jsonDecode(encoded);

      final fromDecoded = Topincurrentcampaign.fromJson(decoded);

      expect(fromDecoded.name, 'Diana');
      expect(fromDecoded.accumulatedPoints, 300.75);
    });
  });
}
