import 'package:flutter_test/flutter_test.dart';
import 'package:appimotion_plus/models/employees/points_model.dart';

void main() {
  group('UserScore', () {
    test('should create UserScore with all fields', () {
      final userScore = UserScore(
        campaignId: '123',
        campaignName: 'Spring Campaign',
        dateStartCampaign: '2024-01-01',
        dateEndCampaign: '2024-02-01',
        dateEndRedemption: '2024-03-01',
        countryName: 'CountryX',
        stateName: 'StateY',
        cityName: 'CityZ',
        accumulatedPoints: 150.5,
      );

      expect(userScore.campaignId, '123');
      expect(userScore.campaignName, 'Spring Campaign');
      expect(userScore.dateStartCampaign, '2024-01-01');
      expect(userScore.dateEndCampaign, '2024-02-01');
      expect(userScore.dateEndRedemption, '2024-03-01');
      expect(userScore.countryName, 'CountryX');
      expect(userScore.stateName, 'StateY');
      expect(userScore.cityName, 'CityZ');
      expect(userScore.accumulatedPoints, 150.5);
    });

    test('should create UserScore with null fields', () {
      final userScore = UserScore();

      expect(userScore.campaignId, isNull);
      expect(userScore.campaignName, isNull);
      expect(userScore.dateStartCampaign, isNull);
      expect(userScore.dateEndCampaign, isNull);
      expect(userScore.dateEndRedemption, isNull);
      expect(userScore.countryName, isNull);
      expect(userScore.stateName, isNull);
      expect(userScore.cityName, isNull);
      expect(userScore.accumulatedPoints, isNull);
    });
  });

  group('PointUser', () {
    test('should create PointUser with userScores and totalPoints', () {
      final userScores = [
        UserScore(
          campaignId: '1',
          campaignName: 'Campaign1',
          accumulatedPoints: 50.0,
        ),
        UserScore(
          campaignId: '2',
          campaignName: 'Campaign2',
          accumulatedPoints: 100.0,
        ),
      ];

      final pointUser = PointUser(
        userScores: userScores,
        totalPoints: 150.0,
      );

      expect(pointUser.userScores, isNotNull);
      expect(pointUser.userScores!.length, 2);
      expect(pointUser.userScores![0].campaignId, '1');
      expect(pointUser.totalPoints, 150.0);
    });

    test('should create PointUser with null fields', () {
      final pointUser = PointUser();

      expect(pointUser.userScores, isNull);
      expect(pointUser.totalPoints, isNull);
    });
  });
}
