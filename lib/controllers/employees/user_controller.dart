import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:appimotion_plus/ui/widgets/dialogs/custom_dialogs.dart';
import 'package:appimotion_plus/ui/widgets/dialogs/custom_progress_dialog.dart';
import 'package:appimotion_plus/ui/widgets/dialogs/custom_session_dialogs.dart';
import 'package:appimotion_plus/ui/widgets/providers/dialgos_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:appimotion_plus/config/providers/app_localizations_provider.dart';
import 'package:appimotion_plus/config/routers/app_router.dart';
import 'package:appimotion_plus/controllers/controllers.dart';
import 'package:appimotion_plus/models/employees/user_profile_model.dart';
import 'package:appimotion_plus/ui/views/star_trip/navigation_bar_view.dart';

/// Proveedor de `RegisterUserController` utilizando Riverpod.
/// Este proveedor inyecta las dependencias necesarias para el controlador,
/// como los servicios, diálogos personalizados, localización y navegación.
final registerUserControllerProvider = Provider<RegisterUserController>((ref) {
  final customDialogs = ref.watch(customDialogsProvider);
  final customSessionDialogs = ref.watch(customSessionDialogsProvider);
  final customProgressDialog = ref.watch(customProgressDialogProvider);
  final appLocalizations = ref.watch(appLocalizationsProvider);
  final customNavigator = ref.watch(customNavigatorProvider);

  return RegisterUserController(
    RegisterUserServices(),
    customDialogs,
    customProgressDialog,
    appLocalizations,
    customSessionDialogs,
    customNavigator,
  );
});

/// Controlador para gestionar la lógica relacionada con el registro y la gestión de usuarios.
/// Este controlador interactúa con el servicio `RegisterUserServices` para realizar solicitudes
/// al backend y utiliza componentes de la interfaz de usuario para mostrar diálogos, alertas y resultados.
class RegisterUserController {
  final RegisterUserServices _userServices;
  final CustomDialogs _customDialogs;
  final CustomProgressDialog _customProgressDialog;
  final AppLocalizations _appLocalizations;
  final CustomSessionDialogs _customSessionDialogs;
  final CustomNavigator _customNavigator;

  /// Constructor del controlador `RegisterUserController`.
  ///
  /// Recibe las dependencias necesarias para manejar la lógica de registro y gestión de usuarios.
  RegisterUserController(
    this._userServices,
    this._customDialogs,
    this._customProgressDialog,
    this._appLocalizations,
    this._customSessionDialogs,
    this._customNavigator,
  );

  /// Método para realizar el preregistro de un usuario.
  ///
  /// [email]: Correo electrónico del usuario.
  ///
  /// Flujo del método:
  /// 1. Muestra un diálogo de progreso mientras se realiza la solicitud.
  /// 2. Realiza la solicitud al backend utilizando `RegisterUserServices`.
  /// 3. Procesa la respuesta del backend:
  ///    - Si la respuesta es exitosa (código 200 o 201), redirige a la pantalla de verificación.
  ///    - Si ocurre un error, muestra un diálogo de error con el mensaje recibido.
  /// 4. Maneja excepciones inesperadas mostrando un mensaje de error en la consola.
  Future<void> registerInitialUserController({
    required String email,
  }) async {
    try {
      _customProgressDialog.show();
      final response = await _userServices.createUserService(email: email);
      _customProgressDialog.dissmiss();
      if (response.statusCode == 200 || response.statusCode == 201) {
        _customNavigator.push(RegisterVerificationCode(email: email));
        return;
      }
      final responseData = jsonDecode(response.body);
      if (response.statusCode == 422) {
        _customNavigator.push(RegisterVerificationCode(email: email));
        _customDialogs.errorAlert(
          title: "¡Hey!",
          description: responseData['Message'],
        );
        return;
      }
      _customDialogs.errorAlert(
        title: "¡Ups!",
        description: responseData['Message'],
      );
    } catch (e) {
      _customProgressDialog.dissmiss();
      log("Error al registrar el usuario [${e.toString()}]");
    }
  }

  /// Método para verificar el ID del cliente asociado a un usuario.
  ///
  /// [email]: Correo electrónico del usuario.
  ///
  /// Flujo del método:
  /// 1. Muestra un diálogo de progreso mientras se realiza la solicitud.
  /// 2. Realiza la solicitud al backend utilizando `RegisterUserServices`.
  /// 3. Procesa la respuesta del backend:
  ///    - Si la respuesta es exitosa (código 200), retorna un mapa con el `clientId` y el `userId`.
  ///    - Si ocurre un error, muestra un diálogo de error con un mensaje genérico.
  /// 4. Maneja excepciones inesperadas mostrando un mensaje de error en la consola.
  ///
  /// Retorna un mapa con el `clientId` y el `userId` si la operación es exitosa, de lo contrario `null`.
  Future<Map<String, String>?> clientIdVerifyController({
    required String email,
  }) async {
    try {
      _customProgressDialog.show();
      final response = await _userServices.getUserByEmailService(email: email);
      _customProgressDialog.dissmiss();

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseData = json.decode(response.body);
        final String clientId = responseData['data']['client']['clientId'];
        final String userId = responseData['data']['id'];

        return {
          'clientId': clientId,
          'userId': userId,
        };
      } else {
        _customDialogs.errorAlert(
          title: "¡Ups!",
          description: _appLocalizations.errorMessage,
        );
      }
    } catch (e) {
      _customProgressDialog.dissmiss();
      log("Error al obtener el id del cliente [${e.toString()}]");
    }
    return null;
  }

  /// Método para obtener la información del usuario autenticado.
  ///
  /// Flujo del método:
  /// 1. Realiza la solicitud al backend utilizando `RegisterUserServices`.
  /// 2. Procesa la respuesta del backend:
  ///    - Si la respuesta es exitosa (código 200), retorna un modelo `GetUserModel`.
  ///    - Si ocurre un error, muestra un diálogo de error con un mensaje genérico.
  /// 3. Maneja excepciones inesperadas mostrando un mensaje de error en la consola.
  ///
  /// Retorna un objeto `GetUserModel` si la operación es exitosa, de lo contrario `null`.
  Future<GetUserModel?> getUserInfoController() async {
    try {
      final response = await _userServices.getUserByTokenService();
      if (response.statusCode != 200) {
        _customDialogs.errorAlert(
            title: "¡Ups!", description: _appLocalizations.errorMessage);
        return null;
      }
      final Map<String, dynamic> responseData = json.decode(response.body);
      final user = GetUserModel.fromJson(responseData);

      await UserDataPrefs().setUserFullName(user.fullName);
      await UserDataPrefs().setUserDependency(user.position);

      return user;
    } catch (e) {
      log("Error al obtener la información del usuario: ${e.toString()}");
      _customDialogs.errorAlert(
        title: "¡Ups!",
        description: _appLocalizations.errorMessage,
      );
      return null;
    }
  }

  /// Método para eliminar la cuenta del usuario autenticado.
  ///
  /// Flujo del método:
  /// 1. Obtiene el ID del usuario autenticado.
  /// 2. Realiza la solicitud al backend para eliminar la cuenta.
  /// 3. Si la eliminación es exitosa, limpia el caché y muestra un diálogo de éxito.
  /// 4. Maneja excepciones inesperadas mostrando un mensaje de error en la consola.
  Future<void> deleteUserController() async {
    try {
      String userId = '';

      _customProgressDialog.show();
      final responseUserId = await _userServices.getUserByTokenService();

      if (responseUserId.statusCode == 200) {
        final Map<String, dynamic> responseDataUser =
            json.decode(responseUserId.body);
        userId = responseDataUser["data"]["id"];
      }
      final response = await _userServices.deleteUserService(id: userId);
      _customProgressDialog.dissmiss();
      if (response.statusCode == 200 || response.statusCode == 201) {
        await clearCacheController();
        _customDialogs.approvedAlert(
          title: _appLocalizations.user_controller_delete_account_title,
          description:
              _appLocalizations.user_controller_delete_account_description,
        );
      }
    } catch (e) {
      _customProgressDialog.dissmiss();
      log("Error al obtener el usuario: $e");
    }
  }

  /// Función para limpiar el caché del usuario.
  ///
  /// Esta función utiliza `SharedPreferences` para eliminar todos los datos almacenados
  /// en caché relacionados con el usuario.
  Future<void> clearCacheController() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }

  /// Método para obtener el perfil del usuario móvil.
  ///
  /// Este método realiza una solicitud al backend para obtener los datos del perfil
  /// del usuario autenticado y redirige a la vista de perfil.
  ///
  /// Flujo del método:
  /// 1. Muestra un diálogo de progreso mientras se realiza la solicitud.
  /// 2. Realiza la solicitud al backend utilizando `UserServices`.
  /// 3. Procesa la respuesta del backend:
  ///    - Si el código de estado es 401, muestra un diálogo de sesión expirada.
  ///    - Si la respuesta es exitosa (código 200), redirige a la vista de perfil.
  ///    - Si ocurre un error, muestra un diálogo de error con un mensaje genérico.
  /// 4. Maneja excepciones inesperadas mostrando un mensaje de error en la consola.
  Future<UserProfile?> getUserProfileMobile() async {
    try {
      //_customProgressDialog.show();
      final response = await _userServices.getUserProfileMobileService();
      // _customProgressDialog.dissmiss();
      if (response.statusCode == 401) {
        _customSessionDialogs.showSessionExpiredDialog();
      }
      if (response.statusCode != 200) {
        final Map<String, dynamic> responseBody = jsonDecode(response.body);
        responseBody['Message'] != null
            ? _customDialogs.errorAlert(
                title: "¡Ups!", description: responseBody['Message'])
            : _customDialogs.errorAlert(
                title: "¡Ups!",
                description: _appLocalizations.somethingWentWrong,
              );
      }
      final Map<String, dynamic> responseDataUser =
          jsonDecode(response.body)['data'];
      UserProfile userData = UserProfile.fromJson(responseDataUser);
      return userData;
    } catch (e) {
      //_customProgressDialog.dissmiss();
      log("Error al obtener el usuario: $e");
      return null;
    }
  }

  /// Método para actualizar el perfil del usuario.
  ///
  /// Este método realiza una solicitud al backend para actualizar los datos del perfil
  /// del usuario autenticado.
  ///
  /// [workInformation]: Información laboral del usuario.
  /// [firstInformation]: Información personal del usuario.
  /// [dependency]: Dependencia del usuario.
  /// [userId]: ID del usuario.
  Future<void> updateUserProfileController({
    required WorkInformationModel workInformation,
    required FirstInformationModel firstInformation,
    required String dependency,
    required String userId,
  }) async {
    try {
      final responseUserId = await _userServices.getUserByTokenService();

      if (responseUserId.statusCode != 200) {
        _customDialogs.errorAlert(
          title: "¡Ups!",
          description: _appLocalizations.somethingWentWrong,
        );
        return;
      }
      _customProgressDialog.show();
      final response = await _userServices.updateUserProfileService(
        userId: userId,
        name: firstInformation.name,
        lastName: firstInformation.lastName,
        birthDate: firstInformation.birthDate,
        prefix: firstInformation.prefix,
        phone: firstInformation.phone,
        genderId: firstInformation.genderId,
        address: workInformation.direccion,
        sedeId: workInformation.sedeId,
        dependenciaId: workInformation.dependenciaId,
        worksDays: workInformation.worksDays,
      );
      _customProgressDialog.dissmiss();

      if (response.statusCode == 200 || response.statusCode == 201) {
        await UserDataPrefs().setUserFullName(
          '${firstInformation.name} ${firstInformation.lastName}',
        );
        await UserDataPrefs().setUserDependency(dependency);
        final getUser = GetUserModel.fromJson(json.decode(responseUserId.body));
        // Asegúrate de que el diálogo de progreso esté completamente cerrado antes de mostrar la alerta
        Future.delayed(const Duration(milliseconds: 300), () {
          _customDialogs.approvedAlert(
            title: _appLocalizations.theuserwassuccessfullyedited,
            description: _appLocalizations.successfuledition,
            onPressed: () => _customNavigator.pushReplacementNamed(
              NavigationBarView.routeName,
              arguments: getUser,
            ),
          );
        });
        return;
      }
      _customDialogs.errorAlert(
          title: "¡Ups!", description: _appLocalizations.somethingWentWrong);
    } catch (e) {
      _customProgressDialog.dissmiss();
      log("Error en updateUserProfileController: ${e.toString()}");
    }
  }

  /// Método para registrar un usuario final.
  ///
  /// Este método realiza una solicitud al backend para registrar un usuario final
  /// con toda la información requerida.
  ///
  /// [firstInformation]: Información personal del usuario.
  /// [workInformation]: Información laboral del usuario.
  /// [vehiclieInformation]: Información del vehículo del usuario.
  /// [clientId]: ID del cliente.
  /// [codigo]: Código de verificación.
  ///
  /// Retorna `true` si la operación es exitosa, de lo contrario `false`.
  Future<bool> registerFinalUserController({
    required FirstInformationModel firstInformation,
    required WorkInformationModel workInformation,
    required String vehiclieInformation,
    required String clientId,
    required String codigo,
  }) async {
    try {
      _customProgressDialog.show();
      final response = await _userServices.registerFinalUserService(
        userId: firstInformation.userId,
        clientId: clientId,
        name: firstInformation.name,
        lastName: firstInformation.lastName,
        birthDate: firstInformation.birthDate,
        prefix: firstInformation.prefix,
        phone: firstInformation.phone,
        genderId: firstInformation.genderId,
        direccion: workInformation.direccion,
        sedeId: workInformation.sedeId,
        dependenciaId: workInformation.dependenciaId,
        worksDays: workInformation.worksDays,
        terminos: workInformation.terminos,
        datosPersonles: workInformation.terminos,
        usualTranportationId: vehiclieInformation,
        codigo: codigo,
      );
      _customProgressDialog.dissmiss();

      if (response.statusCode == 200 || response.statusCode == 201) {
        return true;
      }
      _customDialogs.errorAlert(
          title: "¡Ups!", description: _appLocalizations.somethingWentWrong);
    } catch (e) {
      _customProgressDialog.dissmiss();
      log("Error al registrar el usuario: ${e.toString()}");
    }
    return false;
  }

  /// Método para actualizar el token de Firebase del usuario.
  ///
  /// [deviceId]: ID del dispositivo.
  /// [deviceType]: Tipo de dispositivo.
  /// [osVersion]: Versión del sistema operativo.
  Future<void> updateFirebaseTokenController({
    required String deviceId,
    required String deviceType,
    required String osVersion,
  }) async {
    try {
      await _userServices.updateFirebaseTokenService(
          deviceId: deviceId, deviceType: deviceType, osVersion: osVersion);
    } catch (e) {
      log("Controller Error: ${e.toString()}");
    }
  }

  /// Método para eliminar el token de Firebase del usuario.
  Future<void> deleteFirebaseTokenController() async {
    try {
      final response = await _userServices.deleteFirebaseTokenService();

      if (response.statusCode == 200 || response.statusCode == 201) {
        await UserDataPrefs().deleteFirebaseToken();
      }
    } catch (e) {
      log("Controller Error: ${e.toString()}");
    }
  }
}
