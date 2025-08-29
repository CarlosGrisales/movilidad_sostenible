import 'dart:convert';

import 'package:appimotion_plus/config/providers/app_localizations_provider.dart';
import 'package:appimotion_plus/controllers/employees/points_controller.dart';
import 'package:appimotion_plus/models/employees/user_campaigns_model.dart';
import 'package:appimotion_plus/services/employes/point_user_service.dart';
import 'package:appimotion_plus/ui/widgets/providers/dialgos_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import '../../mocks/config/l10n/app_localizations_mock.dart';
import '../../mocks/ui/widgets/custom_dialogs.dart';
import 'points_controller_test.mocks.dart';

@GenerateMocks([PointsService])
void main() {
  late PointsController pointController;
  final customDialogs = CustomDialogsTesting.customDialogsProvider;
  final customSessionDialogs =
      CustomDialogsTesting.customSessionDialogsProvider;
  final customProgressDialog =
      CustomDialogsTesting.customProgressDialogProvider;
  final appLocalizations = MockAppLocalizations();
  final pointsService = MockPointsService();

  setUp(() {
    when(customProgressDialog.show()).thenAnswer((_) {});
    when(customProgressDialog.dissmiss()).thenAnswer((_) {});
    when(customSessionDialogs.showSessionExpiredDialog()).thenAnswer((_) {});
    when(customDialogs.approvedAlert(description: anyNamed('description')))
        .thenAnswer((_) {});
    when(customDialogs.errorAlert(
            title: anyNamed('title'), description: anyNamed('description')))
        .thenAnswer((_) {});
    pointController = PointsController(pointsService, customDialogs,
        customSessionDialogs, customProgressDialog, appLocalizations);
  });

  tearDown(() {
    reset(customDialogs);
    reset(customSessionDialogs);
    reset(customProgressDialog);
    reset(appLocalizations);
    reset(pointsService);
  });

  test('init provider', () {
    final container = ProviderContainer(overrides: [
      customDialogsProvider.overrideWithValue(customDialogs),
      customSessionDialogsProvider.overrideWithValue(customSessionDialogs),
      customProgressDialogProvider.overrideWithValue(customProgressDialog),
      appLocalizationsProvider.overrideWithValue(appLocalizations)
    ]);

    expect(container.read(pointsControllerProvider), isA<PointsController>());
  });

  group('getUserCampaignsController', () {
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
    test('should return CampaignData on success', () async {
      when(pointsService.getUserCampaignService())
          .thenAnswer((_) async => Response(jsonEncode(campaignDataJson), 200));

      final result = await pointController.getUserCampaignsController();

      expect(result, isA<CampaignData>());
      expect(result!.campaigns.length, 1);
      expect(result.campaigns[0].campaign.campaignId, 'camp1');
      expect(result.campaigns[0].user.userId, 'u1');
      expect(result.campaigns[0].accumulatedPoints, 150.0);
      expect(result.campaigns[0].pointsAvailable, 100.0);
      expect(result.exceptionDetails.pointsNotAvailable, 'No points available');
      expect(result.exceptionDetails.maxRedemptionsReached,
          'Max redemptions reached');
      verify(customProgressDialog.show()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
    });

    test('should show session expired dialog on 401', () async {
      when(pointsService.getUserCampaignService())
          .thenAnswer((_) async => Response('', 401));

      final result = await pointController.getUserCampaignsController();
      expect(result, isNull);
      verify(customSessionDialogs.showSessionExpiredDialog()).called(1);
    });

    test('should show error alert on other errors', () async {
      when(pointsService.getUserCampaignService())
          .thenAnswer((_) async => Response('', 500));

      await pointController.getUserCampaignsController();
      verify(customProgressDialog.dissmiss()).called(1);
      verify(customDialogs.errorAlert(
        title: "¡Ups!",
        description: appLocalizations.somethingWentWrong,
      )).called(1);
    });

    test('should show error alert on other errors', () async {
      when(pointsService.getUserCampaignService())
          .thenThrow(Exception('Network error'));

      await pointController.getUserCampaignsController();
      verify(customProgressDialog.dissmiss()).called(1);
    });

    tearDown(() {
      reset(customProgressDialog);
      reset(customDialogs);
      reset(customSessionDialogs);
      reset(appLocalizations);
      reset(pointsService);
    });
  });
}
