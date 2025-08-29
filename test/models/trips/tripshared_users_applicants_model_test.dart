import 'package:appimotion_plus/models/trips/tripshared_users_applicants_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('TripsharedUsersApplicants', () {
    test('should create a valid TripsharedUsersApplicants instance', () {
      final meetingPoint = MeetingPoints(
        latitude: 4.710989,
        longitude: -74.072092,
        adress: 'Cra 7 # 72-41, Bogotá',
      );

      final applicant = TripsharedUsersApplicants(
        tripSharedId: 'trip123',
        userId: 'user456',
        currentAddress: 'Calle 100 #10-20',
        finalAddress: 'Calle 80 #15-30',
        telephone: '3001234567',
        userName: 'Juan Perez',
        email: 'juan.perez@email.com',
        state: 'pending',
        meetingPoint: meetingPoint,
      );

      expect(applicant.tripSharedId, 'trip123');
      expect(applicant.userId, 'user456');
      expect(applicant.currentAddress, 'Calle 100 #10-20');
      expect(applicant.finalAddress, 'Calle 80 #15-30');
      expect(applicant.telephone, '3001234567');
      expect(applicant.userName, 'Juan Perez');
      expect(applicant.email, 'juan.perez@email.com');
      expect(applicant.state, 'pending');
      expect(applicant.meetingPoint, meetingPoint);
    });
  });

  group('MeetingPoints', () {
    test('should create a valid MeetingPoints instance', () {
      final meetingPoint = MeetingPoints(
        latitude: 10.1234,
        longitude: -75.5678,
        adress: 'Av. Siempre Viva 742',
      );

      expect(meetingPoint.latitude, 10.1234);
      expect(meetingPoint.longitude, -75.5678);
      expect(meetingPoint.adress, 'Av. Siempre Viva 742');
    });
  });
}
