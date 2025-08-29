import 'package:appimotion_plus/controllers/employees/user_controller.dart';
import 'package:appimotion_plus/controllers/identity/authentication_appimotion_controller.dart';
import 'package:appimotion_plus/controllers/identity/authentication_with_microsoft.dart';
import 'package:appimotion_plus/models/identity/user.dart';
import 'package:appimotion_plus/models/manegement/get_user_model.dart';
import 'package:appimotion_plus/services/identity/authentication_with_appimotion.dart';
import 'package:appimotion_plus/ui/widgets/providers/dialgos_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import '../../init_data.dart';
import '../../mocks/ui/widgets/custom_dialogs.dart';
import 'authentication_appimotion_controller_test.mocks.dart';

@GenerateMocks(
    [AuthenticationAppimotionService, RegisterUserController, AuthMicrosoft])
void main() {
  late AuthenticationAppimotionController authenticationAppimotionController;
  final authenticationAppimotionService = MockAuthenticationAppimotionService();
  final registerUserController = MockRegisterUserController();

  final customProgressDialog =
      CustomDialogsTesting.customProgressDialogProvider;
  final microsoftAuth = MockAuthMicrosoft();

  setUp(() {
    TestWidgetsFlutterBinding.ensureInitialized();
    iniDataTest();
    when(customProgressDialog.show()).thenAnswer((_) {});
    when(customProgressDialog.dissmiss()).thenAnswer((_) {});

    authenticationAppimotionController = AuthenticationAppimotionController(
      authenticationAppimotionService,
      registerUserController,
      customProgressDialog,
      microsoftAuth,
    );
  });

  tearDown(() {
    reset(authenticationAppimotionService);
    reset(registerUserController);
    reset(customProgressDialog);
  });

  test('init provider', () {
    final container = ProviderContainer(overrides: [
      customProgressDialogProvider.overrideWithValue(customProgressDialog),
      registerUserControllerProvider.overrideWithValue(registerUserController),
      authMicrosoftProvider.overrideWithValue(microsoftAuth),
    ]);
    expect(
      container.read(authenticationAppimotionControllerProvider),
      isA<AuthenticationAppimotionController>(),
    );
  });

  group('loginUserAppimotionController', () {
    test(
        'should return success when login is successful getUserInfoController null',
        () async {
      when(authenticationAppimotionService.loginMobileAppsServices())
          .thenAnswer((_) async => Response('{"userId":"123"}', 200));
      when(registerUserController.getUserInfoController())
          .thenAnswer((_) async => Future.value(null));
      when(microsoftAuth.loginWithADFSController()).thenAnswer((_) async {});
      final result = await authenticationAppimotionController
          .loginUserAppimotionController(
        loginType: 'appimotion',
      );

      expect(result, isA<(bool, UserAppimotion?, GetUserModel?)>());
      expect(result.$1, true);
      verify(authenticationAppimotionService.loginMobileAppsServices())
          .called(1);
    });

    test('no authorization type Microsoft ', () async {
      when(microsoftAuth.logoutUser()).thenAnswer((_) async => {});
      when(microsoftAuth.enterloginWithMicrosoft()).thenAnswer((_) async => {});
      when(authenticationAppimotionService.loginMobileAppsServices())
          .thenAnswer((_) async => Response('', 401));
      final result = await authenticationAppimotionController
          .loginUserAppimotionController(loginType: 'Microsoft');

      expect(result, isA<(bool, UserAppimotion?, GetUserModel?)>());
      expect(result.$1, false);
    });

    test('no authorization', () async {
      when(microsoftAuth.logoutUser()).thenAnswer((_) async => {});
      when(microsoftAuth.loginWithADFSController()).thenAnswer((_) async => {});
      when(authenticationAppimotionService.loginMobileAppsServices())
          .thenAnswer((_) async => Response('', 403));

      final result = await authenticationAppimotionController
          .loginUserAppimotionController(loginType: 'appimotion');

      expect(result, isA<(bool, UserAppimotion?, GetUserModel?)>());
      expect(result.$1, false);
    });

    test(
        'should return success when login is successful getUserInfoController not null',
        () async {
      when(authenticationAppimotionService.loginMobileAppsServices())
          .thenAnswer((_) async => Response('{"userId":"123"}', 200));
      when(registerUserController.getUserInfoController()).thenAnswer(
          (_) async => const GetUserModel(
              name: 'John', position: 'Developer', lastName: 'Doe'));
      when(microsoftAuth.loginWithADFSController()).thenAnswer((_) async {});
      final result = await authenticationAppimotionController
          .loginUserAppimotionController(
        loginType: 'appimotion',
      );

      expect(result, isA<(bool, UserAppimotion?, GetUserModel?)>());
      expect(result.$1, true);
      expect(result.$3?.name, 'John');
      verify(authenticationAppimotionService.loginMobileAppsServices())
          .called(1);
    });

    test('should return success when login is successful microsoft loginType',
        () async {
      when(authenticationAppimotionService.loginMobileAppsServices())
          .thenAnswer((_) async => Response('{"userId":"123"}', 200));
      when(registerUserController.getUserInfoController())
          .thenAnswer((_) async => Future.value(null));
      when(microsoftAuth.loginWithADFSController()).thenAnswer((_) async {});
      final result = await authenticationAppimotionController
          .loginUserAppimotionController(
        loginType: 'Microsoft',
      );

      expect(result, isA<(bool, UserAppimotion?, GetUserModel?)>());
      expect(result.$1, true);
      verify(authenticationAppimotionService.loginMobileAppsServices())
          .called(1);
    });

    test('should return success when login is successful no token', () async {
      iniDataTest({'token': 'NO HAY TOKEN'});
      when(authenticationAppimotionService.loginMobileAppsServices())
          .thenAnswer((_) async => Response('{"userId":"123"}', 200));
      when(authenticationAppimotionService.loginMobileAppsServices())
          .thenAnswer((_) async => Response('{"userId":"123"}', 200));
      when(registerUserController.getUserInfoController())
          .thenAnswer((_) async => Future.value(null));
      when(microsoftAuth.loginWithADFSController()).thenAnswer((_) async {});
      final result = await authenticationAppimotionController
          .loginUserAppimotionController(
        loginType: 'Microsoft',
      );

      expect(result, isA<(bool, UserAppimotion?, GetUserModel?)>());
      expect(result.$1, true);
      verify(authenticationAppimotionService.loginMobileAppsServices())
          .called(1);
    });

    test('handle error when login fails', () async {
      when(authenticationAppimotionService.loginMobileAppsServices())
          .thenThrow(Exception('Login failed'));
      when(registerUserController.getUserInfoController())
          .thenAnswer((_) async => Future.value(null));
      when(microsoftAuth.loginWithADFSController()).thenAnswer((_) async {});

      final result = await authenticationAppimotionController
          .loginUserAppimotionController(
        loginType: 'appimotion',
      );

      expect(result, isA<(bool, UserAppimotion?, GetUserModel?)>());
      expect(result.$1, false);
      verify(authenticationAppimotionService.loginMobileAppsServices())
          .called(1);
    });
  });
}
