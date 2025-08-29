import 'dart:convert';
import 'dart:developer';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:appimotion_plus/config/l10n/app_localizations.dart';
import 'package:appimotion_plus/controllers/employees/user_controller.dart';
import 'package:appimotion_plus/controllers/preferences/user_data_prefs.dart';
import 'package:appimotion_plus/models/identity/user.dart';
import 'package:appimotion_plus/ui/widgets/dialogs/custom_dialogs.dart';
import 'package:appimotion_plus/ui/widgets/dialogs/custom_progress_dialog.dart';
import 'package:appimotion_plus/ui/widgets/dialogs/custom_session_dialogs.dart';
import 'package:appimotion_plus/ui/widgets/providers/dialgos_provider.dart';
import 'package:appimotion_plus/services/identity/authentication_with_entraid.dart';
import 'package:appimotion_plus/config/providers/app_localizations_provider.dart';
import 'package:appimotion_plus/config/routers/app_router.dart';
import 'package:appimotion_plus/ui/views/star_trip/navigation_bar_view.dart';

/// Proveedor de `AuthenticationMicrosoftController` utilizando Riverpod.
/// Este proveedor inyecta las dependencias necesarias para el controlador,
/// como los servicios de autenticación, controladores de registro y diálogos de progreso.
final authenticationMicrosoftControllerProvider =
    Provider<AuthenticationMicrosoftController>((ref) {
  final customDialogs = ref.watch(customDialogsProvider);
  final customProgressDialog = ref.watch(customProgressDialogProvider);
  final appLocalizations = ref.watch(appLocalizationsProvider);
  final registerUserServices = ref.watch(registerUserControllerProvider);
  final customSessionDialogs = ref.watch(customSessionDialogsProvider);
  final customNavigator = ref.watch(customNavigatorProvider);

  return AuthenticationMicrosoftController(
    AuthenticationMicrosoftAPIService(),
    customDialogs,
    customProgressDialog,
    appLocalizations,
    registerUserServices,
    customSessionDialogs,
    customNavigator,
  );
});

/// Controlador para manejar la autenticación de usuarios con Microsoft.
///
/// Este controlador interactúa con los servicios de autenticación de Microsoft y controladores de registro
/// para validar las credenciales del usuario y navegar a la vista principal de la aplicación
/// en caso de éxito. Si el token no es válido, maneja los errores y muestra los mensajes correspondientes.
class AuthenticationMicrosoftController {
  final AuthenticationMicrosoftAPIService _authenticationMicrosoftAPI;
  final CustomDialogs _customDialogs;
  final CustomProgressDialog _customProgressDialog;
  final AppLocalizations _appLocalizations;
  final RegisterUserController _registerUserController;
  final CustomSessionDialogs _customSessionDialogs;
  final CustomNavigator _customNavigator;

  /// Constructor del controlador `AuthenticationMicrosoftController`.
  ///
  /// Recibe las dependencias necesarias para manejar la autenticación de usuarios.
  AuthenticationMicrosoftController(
    this._authenticationMicrosoftAPI,
    this._customDialogs,
    this._customProgressDialog,
    this._appLocalizations,
    this._registerUserController,
    this._customSessionDialogs,
    this._customNavigator,
  );

  /// Método para manejar el inicio de sesión del usuario con Microsoft.
  ///
  /// Este método realiza una solicitud al backend para validar el token del usuario
  /// y determinar si tiene autorización para acceder a la aplicación.
  ///
  /// [token]: Token de autenticación proporcionado por Microsoft.
  /// [email]: (Opcional) Correo electrónico del usuario.
  ///
  /// Flujo del método:
  /// 1. Muestra un diálogo de progreso mientras se realiza la solicitud.
  /// 2. Realiza la solicitud al backend utilizando `AuthenticationMicrosoftAPIService`.
  /// 3. Procesa la respuesta del backend:
  ///    - Si el código de estado no es 200 o 201, maneja el error utilizando `_handleHttpError`.
  ///    - Si la respuesta es exitosa, guarda el token de autenticación y obtiene los datos del usuario.
  /// 4. Navega a la vista principal de la aplicación si la autenticación es exitosa.
  /// 5. Maneja excepciones inesperadas cerrando el diálogo de progreso y registrando el error.
  Future<void> loginUserMicrosoftController({
    required String token,
    String? email,
  }) async {
    try {
      // Muestra el diálogo de progreso
      _customProgressDialog.show();

      // Realiza la solicitud al backend
      final response = await _authenticationMicrosoftAPI
          .loginUserMicrosoftService(token: token);

      // Cierra el diálogo de progreso
      _customProgressDialog.dissmiss();

      // Manejo de errores HTTP
      if (response.statusCode != 200 && response.statusCode != 201) {
        _handleHttpError(response.statusCode);
        return;
      }

      // Procesa la respuesta exitosa
      final Map<String, dynamic> responseData = json.decode(response.body);
      final String authToken = responseData['data']['token'];
      final UserAppimotion arguments = UserAppimotion(token: authToken);
      await UserDataPrefs().setUserData(arguments);

      // Obtiene la información del usuario
      var user = await _registerUserController.getUserInfoController();
      if (user == null) return;

      // Navega a la vista principal
      _customNavigator.pushNamed(NavigationBarView.routeName, arguments: user);
    } catch (e) {
      // Manejo de excepciones: cierra el diálogo de progreso y registra el error
      _customProgressDialog.dissmiss();
      log("Error en el login [${e.toString()}]");
    }
  }

  /// Método privado para manejar errores HTTP.
  ///
  /// [statusCode]: Código de estado HTTP recibido en la respuesta.
  ///
  /// Este método maneja los errores HTTP comunes:
  /// - Si el código de estado es 401, muestra un diálogo de sesión expirada.
  /// - Si el código de estado es 500, muestra un mensaje de error del servidor.
  /// - Para otros códigos de estado, muestra un mensaje genérico de error.
  void _handleHttpError(int statusCode) {
    if (statusCode == 401) {
      _customSessionDialogs.showSessionExpiredDialog();
    } else {
      _customDialogs.errorAlert(
        title: "¡Ups!",
        description: statusCode == 500
            ? _appLocalizations.servererror
            : _appLocalizations.somethingWentWrong,
      );
    }
  }
}
