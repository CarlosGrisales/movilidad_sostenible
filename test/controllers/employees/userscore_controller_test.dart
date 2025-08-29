import 'dart:convert';

import 'package:appimotion_plus/config/providers/app_localizations_provider.dart';
import 'package:appimotion_plus/controllers/employees/userscore_controller.dart';
import 'package:appimotion_plus/models/employees/topincurrentcampaign.dart';
import 'package:appimotion_plus/services/employes/userscore_service.dart';
import 'package:appimotion_plus/ui/widgets/providers/dialgos_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import '../../mocks/config/l10n/app_localizations_mock.dart';
import '../../mocks/ui/widgets/custom_dialogs.dart';
import 'userscore_controller_test.mocks.dart';

@GenerateMocks([UserscoreService])
void main() {
  late UserScoreController userScoreController;
  final customDialogs = CustomDialogsTesting.customDialogsProvider;
  final customSessionDialogs =
      CustomDialogsTesting.customSessionDialogsProvider;
  final customProgressDialog =
      CustomDialogsTesting.customProgressDialogProvider;
  final appLocalizations = MockAppLocalizations();
  final userScoreService = MockUserscoreService();

  setUp(() {
    when(customProgressDialog.show()).thenAnswer((_) {});
    when(customProgressDialog.dissmiss()).thenAnswer((_) {});
    when(customSessionDialogs.showSessionExpiredDialog()).thenAnswer((_) {});
    when(customDialogs.approvedAlert(
            description: anyNamed('description'),
            onPressed: anyNamed('onPressed')))
        .thenAnswer((_) {});
    userScoreController = UserScoreController(
      userScoreService,
      customDialogs,
      appLocalizations,
      customSessionDialogs,
      customProgressDialog,
    );
  });

  tearDown(() {
    reset(customDialogs);
    reset(customSessionDialogs);
    reset(customProgressDialog);
    reset(appLocalizations);
    reset(userScoreService);
  });

  test('init provider', () {
    final container = ProviderContainer(overrides: [
      customProgressDialogProvider.overrideWithValue(customProgressDialog),
      customDialogsProvider.overrideWithValue(customDialogs),
      customSessionDialogsProvider.overrideWithValue(customSessionDialogs),
      appLocalizationsProvider.overrideWithValue(appLocalizations),
    ]);

    expect(
      container.read(userScoreControllerProvider),
      isA<UserScoreController>(),
    );
  });

  group('gettopincurrentcampaign', () {
    test('should return a list of Topincurrentcampaign on success', () async {
      final jsonData = {
        'data': [
          {'name': 'Alice', 'accumulatedPoints': 150.5},
          {'name': 'Bob', 'accumulatedPoints': 200.0},
        ]
      };
      when(userScoreService.gettopincurrentcampaign())
          .thenAnswer((_) async => Response(jsonEncode(jsonData), 200));
      final result = await userScoreController.gettopincurrentcampaign();
      expect(result, isA<List<Topincurrentcampaign>>());
      expect(result.length, 2);
      verify(customProgressDialog.show()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
    });

    test('should handle 401 Unauthorized error', () async {
      when(userScoreService.gettopincurrentcampaign())
          .thenAnswer((_) async => Response('', 401));
      await userScoreController.gettopincurrentcampaign();
      verify(customSessionDialogs.showSessionExpiredDialog()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
    });

    test('should handle 500 Internal Server Error', () async {
      when(userScoreService.gettopincurrentcampaign())
          .thenAnswer((_) async => Response('', 500));
      await userScoreController.gettopincurrentcampaign();
      verify(customProgressDialog.dissmiss()).called(1);
      verify(customDialogs.errorAlert(
        title: anyNamed('title'),
        description: anyNamed('description'),
      )).called(1);
    });

    test('should handle other errors', () async {
      when(userScoreService.gettopincurrentcampaign())
          .thenThrow(Exception('Network error'));
      await userScoreController.gettopincurrentcampaign();
      verify(customProgressDialog.show()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
    });

    test('should return an empty list on error', () async {
      when(userScoreService.gettopincurrentcampaign())
          .thenAnswer((_) async => Response('', 400));
      final result = await userScoreController.gettopincurrentcampaign();
      expect(result, isA<List<Topincurrentcampaign>>());
      expect(result, isEmpty);
      verify(customProgressDialog.dissmiss()).called(1);
      verify(customDialogs.errorAlert(
        title: anyNamed('title'),
        description: anyNamed('description'),
      )).called(1);
    });
  });
}
