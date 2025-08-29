import 'dart:developer';
import 'package:appimotion_plus/config/routers/app_router.dart';
import 'package:appimotion_plus/controllers/employees/user_controller.dart';
import 'package:appimotion_plus/controllers/preferences/user_data_prefs.dart';
import 'package:appimotion_plus/ui/widgets/full_screen_loader.dart';
import 'package:flutter/material.dart';
import 'package:aad_oauth/aad_oauth.dart';
import 'package:aad_oauth/model/config.dart';
import 'package:aad_oauth/model/failure.dart';
import 'package:aad_oauth/model/token.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'authentication_entraid_controller.dart';
import 'package:flutter_appauth/flutter_appauth.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'dart:io';

/// Proveedor de `AadOAuth` utilizando Riverpod.
/// Este proveedor configura la autenticación con Microsoft Azure AD utilizando la biblioteca `aad_oauth`.
/// Los valores de configuración se obtienen del archivo `.env`.
final aadOAuthProvider = Provider<AadOAuth>((ref) {
  return AadOAuth(Config(
    tenant: dotenv.env['tenant'] ?? 'Tenant not found',
    clientId: dotenv.env['clientId'] ?? 'Client id not found',
    responseType: "code",
    scope: "https://graph.microsoft.com/User.Read",
    redirectUri: dotenv.env['redirectUri'] ?? 'Redirect Uri not found',
    loader: const Center(child: FullScreenLoader()),
    navigatorKey: ref.read(navigatorKeyProvider),
    customAuthorizationUrl: dotenv.env['customAuthorizationUrl'] ??
        'Custom Authorization Url not found',
    clientSecret: dotenv.env['clientSecret'] ?? 'Client secret not found',
  ));
});

/// Proveedor de `AuthMicrosoft` utilizando Riverpod.
/// Este proveedor inyecta las dependencias necesarias para manejar la autenticación con Microsoft.
final authMicrosoftProvider = Provider<AuthMicrosoft>((ref) {
  return AuthMicrosoft(
      appAuth: const FlutterAppAuth(),
      authenticationMicrosoftController:
          ref.read(authenticationMicrosoftControllerProvider),
      registerUserController: ref.read(registerUserControllerProvider),
      microsoftSignIn: ref.read(aadOAuthProvider));
});

/// Clase `AuthMicrosoft` para manejar la autenticación con Microsoft.
///
/// Esta clase utiliza `aad_oauth` para la autenticación con Microsoft Azure AD y
/// `flutter_appauth` para la autenticación con ADFS. También interactúa con otros controladores
/// para manejar el inicio de sesión, cierre de sesión y la navegación en la aplicación.
class AuthMicrosoft {
  final AuthenticationMicrosoftController authenticationMicrosoftController;
  final RegisterUserController registerUserController;
  final AadOAuth microsoftSignIn;
  final FlutterAppAuth appAuth;

  /// Constructor de `AuthMicrosoft`.
  ///
  /// Recibe las dependencias necesarias para manejar la autenticación con Microsoft.
  AuthMicrosoft({
    required this.authenticationMicrosoftController,
    required this.registerUserController,
    required this.microsoftSignIn,
    required this.appAuth,
  });

  /// Método para cerrar la sesión del usuario.
  ///
  /// Este método realiza las siguientes acciones:
  /// 1. Cierra la sesión en Microsoft utilizando `aad_oauth`.
  /// 2. Elimina el token de Firebase del usuario.
  /// 3. Elimina el token de usuario almacenado en las preferencias.
  Future<void> logoutUser() async {
    await microsoftSignIn.logout();
    await registerUserController.deleteFirebaseTokenController();
    await UserDataPrefs().deleteUserToken();
  }

  /// Método para iniciar sesión con Microsoft.
  ///
  /// Este método utiliza `aad_oauth` para autenticar al usuario con Microsoft Azure AD.
  /// Si la autenticación es exitosa, envía el token al backend para validarlo.
  Future<void> enterloginWithMicrosoft() async {
    var result = await microsoftSignIn.login();

    await result.fold(
      (Failure failure) {
        // Manejo de errores en la autenticación
        log('Error en la autenticación con Microsoft: ${failure.message}');
      },
      (Token token) async {
        if (token.accessToken == null) {
          return;
        }
        await _submitInitWithMicrosoft(token.accessToken!);
      },
    );
  }

  /// Método privado para enviar el token de Microsoft al backend.
  ///
  /// [token]: Token de acceso proporcionado por Microsoft.
  Future<void> _submitInitWithMicrosoft(String token) async {
    await authenticationMicrosoftController.loginUserMicrosoftController(
        token: token);
  }

  /// Método para iniciar sesión con ADFS.
  ///
  /// Este método utiliza `flutter_appauth` para autenticar al usuario con ADFS.
  /// Si la autenticación es exitosa, envía el token al backend para validarlo.
  Future<void> loginWithADFSController() async {
    // Parámetros necesarios para la autenticación en Azure AD B2C
    final String clientId =
        dotenv.env['clientIdEPM'] ?? 'clientIdEPM not found';
    final String redirectUri =
        dotenv.env['redirectUriEPM'] ?? 'redirectUriEPM not found';
    final String authorizationEndpoint =
        dotenv.env['authorizationEPM'] ?? 'authorizationEPM not found';
    final String tokenEndpoint = dotenv.env['tokenEPM'] ?? 'tokenEPM not found';
    final List<String> scopes = ['openid'];

    try {
      // Crear la configuración manualmente usando los endpoints proporcionados
      final AuthorizationServiceConfiguration serviceConfiguration =
          AuthorizationServiceConfiguration(
              authorizationEndpoint: authorizationEndpoint,
              tokenEndpoint: tokenEndpoint);

      // Definir parámetros adicionales solo si es iOS
      Map<String, String> additionalParams = {
        "p": "b2c_1_epm_appimotionplus",
      };

      // Realiza la autenticación y obtiene el token
      final AuthorizationTokenResponse result =
          await appAuth.authorizeAndExchangeCode(AuthorizationTokenRequest(
              clientId, redirectUri,
              serviceConfiguration: serviceConfiguration,
              scopes: scopes,
              promptValues: ['login'],
              additionalParameters: Platform.isIOS ? additionalParams : null));

      if (result.idToken != null) {
        await authenticationMicrosoftController.loginUserMicrosoftController(
            token: result.accessToken ?? 'No hay token');
      } else {
        log('Authorization failed or returned empty response');
      }
    } catch (e) {
      log('Error during login: $e');
    }
  }
}
