import 'package:appimotion_plus/models/routes/user_trip_shared.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('MeetingPoint', () {
    test('fromJson should parse all fields correctly', () {
      final json = {
        'latitude': 12.34,
        'longitude': 56.78,
        'adress': 'Test Address',
      };
      final point = MeetingPoint.fromJson(json);
      expect(point.latitude, 12.34);
      expect(point.longitude, 56.78);
      expect(point.adress, 'Test Address');
    });

    test('fromJson should use defaults if fields are missing', () {
      final point = MeetingPoint.fromJson({});
      expect(point.latitude, 0.0);
      expect(point.longitude, 0.0);
      expect(point.adress, '');
    });

    test('fromJson should handle null values', () {
      final point = MeetingPoint.fromJson({
        'latitude': null,
        'longitude': null,
        'adress': null,
      });
      expect(point.latitude, 0.0);
      expect(point.longitude, 0.0);
      expect(point.adress, '');
    });
  });

  group('UserDetails', () {
    test('fromJson should parse all fields correctly', () {
      final json = {
        'userId': 'u1',
        'telephone': '123456789',
        'userName': 'John Doe',
        'email': 'john@example.com',
        'state': 'active',
        'meetingPoint': {
          'latitude': 1.1,
          'longitude': 2.2,
          'adress': 'Somewhere',
        },
      };
      final user = UserDetails.fromJson(json);
      expect(user.userId, 'u1');
      expect(user.telephone, '123456789');
      expect(user.userName, 'John Doe');
      expect(user.email, 'john@example.com');
      expect(user.state, 'active');
      expect(user.meetingPoint.latitude, 1.1);
      expect(user.meetingPoint.longitude, 2.2);
      expect(user.meetingPoint.adress, 'Somewhere');
    });

    test('fromJson should use defaults if fields are missing', () {
      final user = UserDetails.fromJson({});
      expect(user.userId, '');
      expect(user.telephone, '');
      expect(user.userName, '');
      expect(user.email, '');
      expect(user.state, '');
      expect(user.meetingPoint.latitude, 0.0);
      expect(user.meetingPoint.longitude, 0.0);
      expect(user.meetingPoint.adress, '');
    });

    test('fromJson should handle null meetingPoint', () {
      final user = UserDetails.fromJson({
        'userId': 'u2',
        'meetingPoint': null,
      });
      expect(user.userId, 'u2');
      expect(user.meetingPoint.latitude, 0.0);
      expect(user.meetingPoint.longitude, 0.0);
      expect(user.meetingPoint.adress, '');
    });
  });
}
