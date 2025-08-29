import 'dart:convert';

import 'package:appimotion_plus/models/employees/user_campaigns_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('UserCampaignsModel', () {
    final userJson = {
      "userId": "u1",
      "email": "user@email.com",
      "name": "Test User"
    };

    final clientInfoJson = {"clientId": "c1", "email": "client@email.com"};

    final headquarterZoneJson = {
      "zoneId": "z1",
      "country": "Country",
      "countryState": {
        "state": "State",
        "stateId": "s1",
        "cities": {"cityId": "c1", "cityName": "City"}
      }
    };

    final awardJson = {
      "id": "a1",
      "description": "Award Description",
      "pointsRequired": 100.0,
      "state": true
    };

    final campaignJson = {
      "campaignId": "camp1",
      "clientInfo": clientInfoJson,
      "campaignName": "Campaign 1",
      "campaignZone": headquarterZoneJson,
      "dateStartRedemption": "2024-01-01",
      "dateEndRedemption": "2024-12-31",
      "dateStartCampaign": "2024-01-01",
      "dateEndCampaign": "2024-12-31",
      "dateStartPoints": "2024-01-01",
      "dateEndPoints": "2024-12-31",
      "awards": [awardJson],
      "isActive": true,
      "redemptionLimit": 5,
      "redemption": true
    };

    final exceptionDetailsJson = {
      "pointsNotAvailable": "No points available",
      "maxRedemptionsReached": "Max redemptions reached"
    };

    final userCampaignJson = {
      "id": "uc1",
      "user": userJson,
      "campaign": campaignJson,
      "accumulatedPoints": 150.0,
      "accumulatedPointsRedemption": 50.0,
      "canRedeemAward": true,
      "pointsAvailable": 100.0,
      "isCampaignRedemption": true,
      "isCampaignRegular": false,
      "isCampaignDefault": true
    };

    final campaignDataJson = {
      "data": [userCampaignJson],
      "exceptionDetails": exceptionDetailsJson
    };

    test('User.fromJson and toJson', () {
      final user = User.fromJson(userJson);
      expect(user.userId, "u1");
      expect(user.email, "user@email.com");
      expect(user.name, "Test User");
      expect(user.toJson(), userJson);
    });

    test('ClientInfo.fromJson and toJson', () {
      final client = ClientInfo.fromJson(clientInfoJson);
      expect(client.clientId, "c1");
      expect(client.email, "client@email.com");
      expect(client.toJson(), clientInfoJson);
    });

    test('ExceptionDetails.fromJson and toJson', () {
      final exception = ExceptionDetails.fromJson(exceptionDetailsJson);
      expect(exception.pointsNotAvailable, "No points available");
      expect(exception.maxRedemptionsReached, "Max redemptions reached");
      expect(exception.toJson(), exceptionDetailsJson);
    });

    test('Campaign.fromJson and toJson', () {
      final campaign = Campaign.fromJson(campaignJson);
      expect(campaign.campaignId, "camp1");
      expect(campaign.clientInfo.email, "client@email.com");
      expect(campaign.campaignName, "Campaign 1");
      expect(campaign.awards.length, 1);
      expect(campaign.isActive, true);
      expect(campaign.redemptionLimit, 5);
      expect(campaign.redemption, true);
      final json = campaign.toJson();
      expect(json["campaignId"], "camp1");
      expect(json["clientInfo"], clientInfoJson);
      expect(json["campaignName"], "Campaign 1");
      expect(json["campaignZone"], headquarterZoneJson);
    });

    test('UserCampaign.fromJson and toJson', () {
      final userCampaign = UserCampaign.fromJson(userCampaignJson);
      expect(userCampaign.id, "uc1");
      expect(userCampaign.user.name, "Test User");
      expect(userCampaign.campaign.campaignId, "camp1");
      expect(userCampaign.accumulatedPoints, 150.0);
      expect(userCampaign.accumulatedPointsRedemption, 50.0);
      expect(userCampaign.canRedeemAward, true);
      expect(userCampaign.pointsAvailable, 100.0);
      expect(userCampaign.isCampaignRedemption, true);
      expect(userCampaign.isCampaignRegular, false);
      expect(userCampaign.isCampaignDefault, true);

      final json = userCampaign.toJson();
      expect(json["id"], "uc1");
      expect(json["user"], userJson);
      expect(json["campaign"]["campaignId"], "camp1");
      expect(json["accumulatedPoints"], 150.0);
      expect(json["canRedeemAward"], true);
    });

    test('CampaignData.fromJson and toJson', () {
      final campaignData = CampaignData.fromJson(campaignDataJson);
      expect(campaignData.campaigns.length, 1);
      expect(campaignData.campaigns.first.id, "uc1");
      expect(campaignData.exceptionDetails.pointsNotAvailable,
          "No points available");

      final json = campaignData.toJson();
      expect(json["campaigns"].length, 1);
      expect(json["exceptionDetails"], exceptionDetailsJson);
    });

    test('campaignDataFromJson and campaignDataToJson', () {
      final jsonStr = jsonEncode(campaignDataJson);
      final campaignData = campaignDataFromJson(jsonStr);
      expect(campaignData.campaigns.first.id, "uc1");
      final encoded = campaignDataToJson(campaignData);
      expect(json.decode(encoded)["campaigns"].length, 1);
    });
  });
}
