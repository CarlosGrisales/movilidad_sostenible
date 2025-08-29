import 'package:aad_oauth/aad_oauth.dart';
import 'package:aad_oauth/model/failure.dart';
import 'package:aad_oauth/model/token.dart';
import 'package:appimotion_plus/config/routers/app_router.dart';
import 'package:appimotion_plus/controllers/employees/user_controller.dart';
import 'package:appimotion_plus/controllers/identity/authentication_entraid_controller.dart';
import 'package:appimotion_plus/controllers/identity/authentication_with_microsoft.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_appauth/flutter_appauth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';
import 'package:webview_flutter_platform_interface/webview_flutter_platform_interface.dart';
import 'package:dartz/dartz.dart';

import '../../init_data.dart';
import 'authentication_with_microsoft_test.mocks.dart';

@GenerateMocks([
  AuthenticationMicrosoftController,
  RegisterUserController,
  AadOAuth,
  FlutterAppAuth,
  WebViewPlatform,
  PlatformNavigationDelegate,
])
void main() {
  late AuthMicrosoft authMicrosoftController;
  final mockAuthenticationMicrosoftController =
      MockAuthenticationMicrosoftController();
  final mockRegisterUserController = MockRegisterUserController();
  final mockAadOAuth = MockAadOAuth();
  final mockAppAuth = MockFlutterAppAuth();

  setUp(() {
    TestWidgetsFlutterBinding.ensureInitialized();
    iniDataTest();
    WebViewPlatform.instance = TestWebViewPlatform();

    authMicrosoftController = AuthMicrosoft(
        authenticationMicrosoftController:
            mockAuthenticationMicrosoftController,
        registerUserController: mockRegisterUserController,
        microsoftSignIn: mockAadOAuth,
        appAuth: mockAppAuth);
  });

  tearDown(() {
    reset(mockAuthenticationMicrosoftController);
    reset(mockRegisterUserController);
    reset(mockAadOAuth);
    reset(mockAppAuth);
  });

  test('init provider', () {
    final container = ProviderContainer(overrides: [
      authenticationMicrosoftControllerProvider
          .overrideWithValue(mockAuthenticationMicrosoftController),
      registerUserControllerProvider
          .overrideWithValue(mockRegisterUserController),
      aadOAuthProvider.overrideWithValue(mockAadOAuth),
    ]);

    expect(container.read(authMicrosoftProvider), isA<AuthMicrosoft>());
  });

  test('init aadOAuth', () {
    final container = ProviderContainer(overrides: [
      navigatorKeyProvider.overrideWithValue(GlobalKey<NavigatorState>()),
    ]);

    expect(container.read(aadOAuthProvider), isA<AadOAuth>());
  });

  test('logoutUser', () async {
    when(mockAadOAuth.logout()).thenAnswer((_) async {});
    when(mockRegisterUserController.deleteFirebaseTokenController())
        .thenAnswer((_) async {});
    await authMicrosoftController.logoutUser();

    verify(mockAadOAuth.logout()).called(1);
    verify(mockRegisterUserController.deleteFirebaseTokenController())
        .called(1);
  });

  group('enterloginWithMicrosoft', () {
    test('should call login on microsoftSignIn', () async {
      final Either<Failure, Token> mockResult =
          Right(Token(accessToken: 'access_token'));
      when(mockAadOAuth.login()).thenAnswer((_) async => mockResult);
      when(mockAuthenticationMicrosoftController.loginUserMicrosoftController(
        token: anyNamed('token'),
      )).thenAnswer((_) async {});
      await authMicrosoftController.enterloginWithMicrosoft();
      verify(mockAadOAuth.login()).called(1);
      verify(mockAuthenticationMicrosoftController.loginUserMicrosoftController(
        token: mockResult.fold((l) => '', (r) => r.accessToken),
      )).called(1);
    });

    test('should call login on microsoftSignIn token null', () async {
      final Either<Failure, Token> mockResult = Right(Token(accessToken: null));
      when(mockAadOAuth.login()).thenAnswer((_) async => mockResult);
      when(mockAuthenticationMicrosoftController.loginUserMicrosoftController(
        token: anyNamed('token'),
      )).thenAnswer((_) async {});
      await authMicrosoftController.enterloginWithMicrosoft();
      verify(mockAadOAuth.login()).called(1);
    });

    test('should call login on microsoftSignIn token null', () async {
      final Either<Failure, Token> mockResult = Left(RequestFailure(
          errorType: ErrorType.accessDeniedOrAuthenticationCanceled,
          message: 'Access denied'));
      when(mockAadOAuth.login()).thenAnswer((_) async => mockResult);
      when(mockAuthenticationMicrosoftController.loginUserMicrosoftController(
        token: anyNamed('token'),
      )).thenAnswer((_) async {});
      await authMicrosoftController.enterloginWithMicrosoft();
      verify(mockAadOAuth.login()).called(1);
    });
  });

  group('loginWithADFSController', () {
    test('should call loginUserMicrosoftController with token', () async {
      when(mockAppAuth.authorizeAndExchangeCode(any)).thenAnswer((_) async =>
          AuthorizationTokenResponse(
              'mock_access_token',
              'mock_refresh_token',
              DateTime.now(),
              'mock_id_token',
              'mock_token_type',
              ['openid', 'profile', 'email'],
              {'scope': 'openid profile email'},
              {'response_type': 'code'}));

      when(mockAuthenticationMicrosoftController.loginUserMicrosoftController(
        token: 'mock_access_token',
      )).thenAnswer((_) async {});

      await authMicrosoftController.loginWithADFSController();
      verify(mockAppAuth.authorizeAndExchangeCode(any)).called(1);
      verify(mockAuthenticationMicrosoftController.loginUserMicrosoftController(
        token: 'mock_access_token',
      )).called(1);
    });

    test('should call loginUserMicrosoftController with token null', () async {
      when(mockAppAuth.authorizeAndExchangeCode(any)).thenAnswer((_) async =>
          AuthorizationTokenResponse(
              'mock_access_token',
              'mock_refresh_token',
              DateTime.now(),
              null,
              'mock_token_type',
              ['openid', 'profile', 'email'],
              {'scope': 'openid profile email'},
              {'response_type': 'code'}));

      await authMicrosoftController.loginWithADFSController();
      verify(mockAppAuth.authorizeAndExchangeCode(any)).called(1);
      verifyNever(
          mockAuthenticationMicrosoftController.loginUserMicrosoftController(
        token: 'mock_access_token',
      ));
    });

    test('should call loginUserMicrosoftController throw error', () async {
      when(mockAppAuth.authorizeAndExchangeCode(any))
          .thenThrow(Exception('Authorization failed'));

      await authMicrosoftController.loginWithADFSController();
      verify(mockAppAuth.authorizeAndExchangeCode(any)).called(1);
      verifyNever(
          mockAuthenticationMicrosoftController.loginUserMicrosoftController(
        token: 'mock_access_token',
      ));
    });
  });
}

class TestWebViewPlatform extends WebViewPlatform {
  @override
  PlatformNavigationDelegate createPlatformNavigationDelegate(
    PlatformNavigationDelegateCreationParams params,
  ) {
    return TestMockPlatformNavigationDelegate();
  }
}

class TestMockPlatformNavigationDelegate extends MockPlatformNavigationDelegate
    with MockPlatformInterfaceMixin {}
