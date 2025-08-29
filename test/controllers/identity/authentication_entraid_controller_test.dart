import 'package:appimotion_plus/config/providers/app_localizations_provider.dart';
import 'package:appimotion_plus/config/routers/app_router.dart';
import 'package:appimotion_plus/controllers/employees/user_controller.dart';
import 'package:appimotion_plus/controllers/identity/authentication_entraid_controller.dart';
import 'package:appimotion_plus/models/manegement/get_user_model.dart';
import 'package:appimotion_plus/services/identity/authentication_with_entraid.dart';
import 'package:appimotion_plus/ui/widgets/providers/dialgos_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import '../../init_data.dart';
import '../../mocks/config/l10n/app_localizations_mock.dart';
import '../../mocks/ui/widgets/custom_dialogs.dart';
import 'authentication_entraid_controller_test.mocks.dart';

// Ensure the MockAuthenticationMicrosoftAPIService is generated and imported

@GenerateMocks([
  CustomNavigator,
  RegisterUserController,
  AuthenticationMicrosoftAPIService,
])
void main() {
  late AuthenticationMicrosoftController authenticationMicrosoftController;
  final authenticationMicrosoftAPIService =
      MockAuthenticationMicrosoftAPIService();
  final registerUserController = MockRegisterUserController();
  final customNavigator = MockCustomNavigator();
  final customDialogs = CustomDialogsTesting.customDialogsProvider;
  final customSessionDialogs =
      CustomDialogsTesting.customSessionDialogsProvider;
  final customProgressDialog =
      CustomDialogsTesting.customProgressDialogProvider;
  final appLocalizations = MockAppLocalizations();

  setUp(() {
    TestWidgetsFlutterBinding.ensureInitialized();
    iniDataTest();
    when(customDialogs.approvedAlert(description: anyNamed('description')))
        .thenAnswer((_) {});
    when(customDialogs.errorAlert(
            title: anyNamed('title'), description: anyNamed('description')))
        .thenAnswer((_) {});
    when(customProgressDialog.show()).thenAnswer((_) {});
    when(customProgressDialog.dissmiss()).thenAnswer((_) {});
    when(customSessionDialogs.showSessionExpiredDialog()).thenAnswer((_) {});

    authenticationMicrosoftController = AuthenticationMicrosoftController(
      authenticationMicrosoftAPIService,
      customDialogs,
      customProgressDialog,
      appLocalizations,
      registerUserController,
      customSessionDialogs,
      customNavigator,
    );
  });

  tearDown(() {
    reset(authenticationMicrosoftAPIService);
    reset(registerUserController);
    reset(customDialogs);
    reset(customSessionDialogs);
    reset(customProgressDialog);
    reset(appLocalizations);
    reset(customNavigator);
  });
  test('init provider', () {
    final container = ProviderContainer(overrides: [
      customDialogsProvider.overrideWithValue(customDialogs),
      customSessionDialogsProvider.overrideWithValue(customSessionDialogs),
      customProgressDialogProvider.overrideWithValue(customProgressDialog),
      appLocalizationsProvider.overrideWithValue(appLocalizations),
      registerUserControllerProvider.overrideWithValue(registerUserController),
      customNavigatorProvider.overrideWithValue(customNavigator),
    ]);
    expect(
      container.read(authenticationMicrosoftControllerProvider),
      isA<AuthenticationMicrosoftController>(),
    );
  });

  group('loginUserMicrosoftController', () {
    test('should return success when login is successful', () async {
      when(authenticationMicrosoftAPIService.loginUserMicrosoftService(
              token: anyNamed('token')))
          .thenAnswer(
              (_) async => Response('{"data":{"token":"mocked_token"}}', 200));
      when(registerUserController.getUserInfoController()).thenAnswer(
          (_) async => const GetUserModel(
              name: 'John', lastName: 'Doe', position: 'Developer'));
      when(customNavigator.push(any)).thenAnswer((_) {});

      await authenticationMicrosoftController.loginUserMicrosoftController(
          token: 'mocked_token');

      verify(customProgressDialog.show()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
    });

    test('should return success when login is successful but user info is null',
        () async {
      when(authenticationMicrosoftAPIService.loginUserMicrosoftService(
              token: anyNamed('token')))
          .thenAnswer(
              (_) async => Response('{"data":{"token":"mocked_token"}}', 200));
      when(registerUserController.getUserInfoController())
          .thenAnswer((_) async => Future.value(null));
      when(customNavigator.push(any)).thenAnswer((_) {});

      await authenticationMicrosoftController.loginUserMicrosoftController(
          token: 'mocked_token');

      verify(customProgressDialog.show()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
    });

    test('should handle 401 error', () async {
      when(authenticationMicrosoftAPIService.loginUserMicrosoftService(
              token: anyNamed('token')))
          .thenAnswer((_) async => Response('', 401));

      await authenticationMicrosoftController.loginUserMicrosoftController(
          token: 'mocked_token');

      verify(customSessionDialogs.showSessionExpiredDialog()).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
    });

    test('should handle 500 error', () async {
      when(authenticationMicrosoftAPIService.loginUserMicrosoftService(
              token: anyNamed('token')))
          .thenAnswer((_) async => Response('', 500));

      await authenticationMicrosoftController.loginUserMicrosoftController(
          token: 'mocked_token');

      verify(customDialogs.errorAlert(
        title: '¡Ups!',
        description: appLocalizations.servererror,
      )).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
    });

    test('should handle bad request error', () async {
      when(authenticationMicrosoftAPIService.loginUserMicrosoftService(
              token: anyNamed('token')))
          .thenAnswer((_) async => Response('', 400));

      await authenticationMicrosoftController.loginUserMicrosoftController(
          token: 'mocked_token');

      verify(customDialogs.errorAlert(
        title: '¡Ups!',
        description: appLocalizations.somethingWentWrong,
      )).called(1);
      verify(customProgressDialog.dissmiss()).called(1);
    });

    test('should handle unexpected error', () async {
      when(authenticationMicrosoftAPIService.loginUserMicrosoftService(
              token: anyNamed('token')))
          .thenThrow(Exception('Unexpected error'));

      await authenticationMicrosoftController.loginUserMicrosoftController(
          token: 'mocked_token');

      verify(customProgressDialog.dissmiss()).called(1);
    });
  });
}
