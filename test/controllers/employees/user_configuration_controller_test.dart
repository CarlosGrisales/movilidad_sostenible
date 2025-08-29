import 'package:appimotion_plus/config/providers/app_localizations_provider.dart';
import 'package:appimotion_plus/controllers/controllers.dart';
import 'package:appimotion_plus/controllers/employees/user_configuration_controller.dart';
import 'package:appimotion_plus/ui/widgets/providers/dialgos_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import '../../init_data.dart';
import '../../mocks/config/l10n/app_localizations_mock.dart';
import '../../mocks/ui/widgets/custom_dialogs.dart';
import 'user_configuration_controller_test.mocks.dart';

@GenerateMocks([UserConfiguracionService])
void main() {
  late UserConfigurationController userConfigurationController;
  final customDialogs = CustomDialogsTesting.customDialogsProvider;
  final customSessionDialogs =
      CustomDialogsTesting.customSessionDialogsProvider;
  final customProgressDialog =
      CustomDialogsTesting.customProgressDialogProvider;
  final appLocalizations = MockAppLocalizations();
  final userConfiguracionService = MockUserConfiguracionService();

  setUp(() {
    TestWidgetsFlutterBinding.ensureInitialized();
    iniDataTest();
    when(customProgressDialog.show()).thenAnswer((_) {});
    when(customProgressDialog.dissmiss()).thenAnswer((_) {});
    when(customSessionDialogs.showSessionExpiredDialog()).thenAnswer((_) {});
    when(customDialogs.approvedAlert(description: anyNamed('description')))
        .thenAnswer((_) {});
    when(customDialogs.errorAlert(
            title: anyNamed('title'), description: anyNamed('description')))
        .thenAnswer((_) {});

    userConfigurationController = UserConfigurationController(
      userConfiguracionService,
      customDialogs,
      customProgressDialog,
      appLocalizations,
    );
  });

  tearDown(() {
    reset(customDialogs);
    reset(customSessionDialogs);
    reset(customProgressDialog);
    reset(appLocalizations);
    reset(userConfiguracionService);
  });

  test('init provider', () {
    final container = ProviderContainer(
      overrides: [
        customDialogsProvider.overrideWithValue(customDialogs),
        customSessionDialogsProvider.overrideWithValue(customSessionDialogs),
        customProgressDialogProvider.overrideWithValue(customProgressDialog),
        appLocalizationsProvider.overrideWithValue(appLocalizations),
      ],
    );

    expect(container.read(userConfigurationProvider),
        isA<UserConfigurationController>());
  });

  group('verificationCodeController', () {
    test('should return true on successful verification', () async {
      when(userConfiguracionService.verificationCodeService(
              registedCode: anyNamed('registedCode'), email: anyNamed('email')))
          .thenAnswer((_) async => Response('{"message": "Success"}', 200));

      final result =
          await userConfigurationController.verificationCodeController(
              email: 'test@example.com', registedCode: '123456');

      expect(result, isTrue);
      verify(customProgressDialog.show()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
    });

    test('should return false on failed verification', () async {
      when(userConfiguracionService.verificationCodeService(
              registedCode: anyNamed('registedCode'), email: anyNamed('email')))
          .thenAnswer((_) async => Response('{"Message": "Error"}', 400));

      final result =
          await userConfigurationController.verificationCodeController(
              email: 'test@example.com', registedCode: '123456');

      expect(result, isFalse);
      verify(customProgressDialog.show()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
      verify(customDialogs.errorAlert(
        title: '¡Ups!',
        description: 'Error',
      )).called(1);
    });

    test('should handle exceptions gracefully', () async {
      when(userConfiguracionService.verificationCodeService(
              registedCode: anyNamed('registedCode'), email: anyNamed('email')))
          .thenThrow(Exception('Network error'));

      final result = await userConfigurationController
          .verificationCodeController(email: '', registedCode: '');
      expect(result, isFalse);
      verify(customProgressDialog.show()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
    });
  });

  group('resendverificationCodeController', () {
    test('should resend verification code successfully', () async {
      when(userConfiguracionService.resendverificationService(
              email: anyNamed('email')))
          .thenAnswer((_) async => Response('{"message": "Code sent"}', 200));

      await userConfigurationController.resendverificationCodeController(
          email: '');
      verify(customProgressDialog.show()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
      verify(customDialogs.approvedAlert(
        title: appLocalizations.user_configuration_controller_code_send_text,
        description: 'Code sent',
      )).called(1);
    });
    test('should handle resend verification code failure', () async {
      when(userConfiguracionService.resendverificationService(
              email: anyNamed('email')))
          .thenAnswer((_) async => Response('{"message": "Error"}', 400));
      await userConfigurationController.resendverificationCodeController(
          email: '');
      verify(customProgressDialog.show()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
      verify(customDialogs.errorAlert(
        title: '¡Ups!',
        description: 'Error',
      )).called(1);
    });

    test('should handle resend verification code exceptions', () async {
      when(userConfiguracionService.resendverificationService(
              email: anyNamed('email')))
          .thenThrow(Exception('Network error'));

      await userConfigurationController.resendverificationCodeController(
          email: '');
      verify(customProgressDialog.show()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
    });
  });
}
