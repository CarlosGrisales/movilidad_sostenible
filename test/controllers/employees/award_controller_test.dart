import 'package:appimotion_plus/config/providers/app_localizations_provider.dart';
import 'package:appimotion_plus/controllers/employees/award_controller.dart';
import 'package:appimotion_plus/services/employes/award_service.dart';
import 'package:appimotion_plus/ui/views/points/providers/dialog_provider.dart';
import 'package:appimotion_plus/ui/widgets/providers/dialgos_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import '../../mocks/config/l10n/app_localizations_mock.dart';
import '../../mocks/ui/widgets/custom_dialogs.dart';
import 'award_controller_test.mocks.dart';

@GenerateMocks([AwardService])
void main() {
  late AwardController awardController;
  final customDialogs = CustomDialogsTesting.redeemPointsDialogProvider;
  final customProgressDialog =
      CustomDialogsTesting.customProgressDialogProvider;

  final appLocalizations = MockAppLocalizations();
  final MockAwardService mockAwardService = MockAwardService();

  setUp(() {
    when(customProgressDialog.show()).thenAnswer((_) {});
    when(customProgressDialog.dissmiss()).thenAnswer((_) {});
    awardController = AwardController(mockAwardService, customDialogs,
        customProgressDialog, appLocalizations);
  });

  tearDown(() {
    reset(customDialogs);
    reset(customProgressDialog);
    reset(appLocalizations);
    reset(mockAwardService);
  });

  test('init provider', () {
    final container = ProviderContainer(overrides: [
      redeemPointsDialogProvider.overrideWithValue(customDialogs),
      customProgressDialogProvider.overrideWithValue(customProgressDialog),
      appLocalizationsProvider.overrideWithValue(appLocalizations),
    ]);

    expect(container.read(awardControllerProvider), isA<AwardController>());
  });

  group('redeemAward', () {
    test('should call redeemAward with correct parameters', () async {
      const campaignId = 'campaign123';
      const awardId = 'award456';
      when(customDialogs.prizeRedeemCorrectlyDialog(
              title: anyNamed('title'), description: anyNamed('description')))
          .thenAnswer((_) {});

      when(mockAwardService.userRedeemAward(campaignId, awardId))
          .thenAnswer((_) async => Response('{"message": "Success"}', 200));

      await awardController.redeemAward(campaignId, awardId);
      verify(customProgressDialog.show()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
      verify(customDialogs.prizeRedeemCorrectlyDialog(
        title: anyNamed('title'),
        description: anyNamed('description'),
      )).called(1);
    });

    test('should handle error response correctly', () async {
      const campaignId = 'campaign123';
      const awardId = 'award456';
      when(customDialogs.prizeRedeemErrorDialog(
              title: anyNamed('title'), description: anyNamed('description')))
          .thenAnswer((_) async => Future.value());
      when(mockAwardService.userRedeemAward(campaignId, awardId))
          .thenAnswer((_) async => Response('{"message": "Error"}', 400));

      await awardController.redeemAward(campaignId, awardId);
      verify(customProgressDialog.show()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
      verify(customDialogs.prizeRedeemErrorDialog(
        title: anyNamed('title'),
        description: anyNamed('description'),
      )).called(1);
    });

    test('should handle exceptions correctly', () async {
      const campaignId = 'campaign123';
      const awardId = 'award456';
      when(mockAwardService.userRedeemAward(campaignId, awardId))
          .thenThrow(Exception('Network error'));

      await awardController.redeemAward(campaignId, awardId);

      verify(customProgressDialog.show()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
      verify(customDialogs.prizeRedeemErrorDialog(
        title: anyNamed('title'),
        description: appLocalizations.somethingWentWrong,
      )).called(1);
    });
  });
}
