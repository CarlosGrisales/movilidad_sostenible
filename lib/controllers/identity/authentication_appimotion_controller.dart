import 'dart:convert';
import 'dart:developer';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:appimotion_plus/controllers/employees/user_controller.dart';
import 'package:appimotion_plus/controllers/preferences/user_data_prefs.dart';
import 'package:appimotion_plus/models/identity/user.dart';
import 'package:appimotion_plus/services/identity/authentication_with_appimotion.dart';
import 'package:appimotion_plus/controllers/identity/authentication_with_microsoft.dart';
import 'package:appimotion_plus/models/manegement/get_user_model.dart';
import 'package:appimotion_plus/ui/widgets/dialogs/custom_progress_dialog.dart';
import 'package:appimotion_plus/ui/widgets/providers/dialgos_provider.dart';

/// Proveedor de `AuthenticationAppimotionController` utilizando Riverpod.
/// Este proveedor inyecta las dependencias necesarias para el controlador,
/// como los servicios de autenticación, controladores de registro y diálogos de progreso.
final authenticationAppimotionControllerProvider =
    Provider<AuthenticationAppimotionController>((ref) {
  final customProgressDialog = ref.watch(customProgressDialogProvider);
  final registerUserController = ref.watch(registerUserControllerProvider);
  final authMicrosoft = ref.watch(authMicrosoftProvider);

  return AuthenticationAppimotionController(
    AuthenticationAppimotionService(),
    registerUserController,
    customProgressDialog,
    authMicrosoft,
  );
});

/// Controlador para manejar la autenticación de usuarios en la aplicación.
///
/// Este controlador interactúa con los servicios de autenticación y controladores de registro
/// para validar las credenciales del usuario y navegar a la vista principal de la aplicación
/// en caso de éxito. Si el token no tiene autorización, redirige a la vista de inicio de sesión
/// de Microsoft o ADFS.
class AuthenticationAppimotionController {
  final AuthenticationAppimotionService _authenticationAppimotion;
  final RegisterUserController _registerUserController;
  final CustomProgressDialog _customProgressDialog;
  final AuthMicrosoft _authMicrosoft;

  /// Constructor del controlador `AuthenticationAppimotionController`.
  ///
  /// Recibe las dependencias necesarias para manejar la autenticación de usuarios.
  AuthenticationAppimotionController(
    this._authenticationAppimotion,
    this._registerUserController,
    this._customProgressDialog,
    this._authMicrosoft,
  );

  /// Método para manejar el inicio de sesión del usuario.
  ///
  /// Este método realiza una solicitud al backend para validar el token del usuario
  /// y determinar si tiene autorización para acceder a la aplicación.
  ///
  /// [loginType]: Tipo de inicio de sesión (por ejemplo, "Microsoft" o "ADFS").
  ///
  /// Flujo del método:
  /// 1. Obtiene el token del usuario almacenado en las preferencias.
  /// 2. Muestra un diálogo de progreso mientras se realiza la solicitud.
  /// 3. Realiza la solicitud al backend utilizando `AuthenticationAppimotionService`.
  /// 4. Procesa la respuesta del backend:
  ///    - Si el código de estado es 401 o 403, cierra la sesión y redirige al inicio de sesión.
  ///    - Si el código de estado es 200, obtiene los datos del usuario y retorna los resultados.
  /// 5. Maneja excepciones inesperadas cerrando el diálogo de progreso y registrando el error.
  ///
  /// Retorna una tupla `(bool, UserAppimotion?, GetUserModel?)`:
  /// - `bool`: Indica si la operación fue exitosa.
  /// - `UserAppimotion?`: Información del usuario autenticado.
  /// - `GetUserModel?`: Modelo con los datos del usuario.
  Future<(bool, UserAppimotion?, GetUserModel?)> loginUserAppimotionController({
    required String loginType,
  }) async {
    String? token = await UserDataPrefs().getUserToken();
    try {
      // Muestra el diálogo de progreso
      _customProgressDialog.show();

      // Realiza la solicitud al backend
      final response =
          await _authenticationAppimotion.loginMobileAppsServices();

      // Cierra el diálogo de progreso
      _customProgressDialog.dissmiss();

      // Manejo de errores de autenticación
      if (response.statusCode == 401 || response.statusCode == 403) {
        await _authMicrosoft.logoutUser();
        if (loginType == 'Microsoft') {
          await _authMicrosoft.enterloginWithMicrosoft();
        } else {
          await _authMicrosoft.loginWithADFSController();
        }
        return (false, null, null);
      }

      // Inicializa un modelo de usuario vacío
      GetUserModel user =
          const GetUserModel(name: '', position: '', lastName: '');

      // Si el token es válido, obtiene la información del usuario
      if (token != 'NO HAY TOKEN') {
        user = await _registerUserController.getUserInfoController() ?? user;
      }

      // Procesa la respuesta exitosa
      if (response.statusCode == 200) {
        final Map<String, dynamic> responseData = json.decode(response.body);
        final String userId = responseData['userId'];
        final UserAppimotion arguments = UserAppimotion(id: userId);

        return (true, arguments, user);
      }
    } catch (e) {
      // Manejo de excepciones: cierra el diálogo de progreso y registra el error
      _customProgressDialog.dissmiss();
      log("Error en el login [${e.toString()}]");
    }
    return (false, null, null);
  }
}
