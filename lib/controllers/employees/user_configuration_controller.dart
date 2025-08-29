import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:appimotion_plus/ui/widgets/dialogs/custom_dialogs.dart';
import 'package:appimotion_plus/ui/widgets/dialogs/custom_progress_dialog.dart';
import 'package:appimotion_plus/ui/widgets/providers/dialgos_provider.dart';
import 'package:appimotion_plus/config/providers/app_localizations_provider.dart';
import 'package:appimotion_plus/controllers/controllers.dart';

/// Proveedor de `UserConfigurationController` utilizando Riverpod.
/// Este proveedor inyecta las dependencias necesarias para el controlador,
/// como los servicios, diálogos personalizados y localización.
final userConfigurationProvider = Provider<UserConfigurationController>((ref) {
  final customDialogs = ref.watch(customDialogsProvider);
  final customProgressDialog = ref.watch(customProgressDialogProvider);
  final appLocalizations = ref.watch(appLocalizationsProvider);

  return UserConfigurationController(
    UserConfiguracionService(),
    customDialogs,
    customProgressDialog,
    appLocalizations,
  );
});

/// Controlador para gestionar la lógica relacionada con la configuración del usuario.
/// Este controlador interactúa con el servicio `UserConfiguracionService` para realizar
/// solicitudes al backend y utiliza componentes de la interfaz de usuario para mostrar
/// diálogos de progreso, alertas y resultados al usuario.
class UserConfigurationController {
  final UserConfiguracionService _userConfiguracionService;
  final CustomDialogs _customDialogs;
  final CustomProgressDialog _customProgressDialog;
  final AppLocalizations? _appLocalizations;

  /// Constructor del controlador `UserConfigurationController`.
  ///
  /// Recibe las dependencias necesarias para manejar la lógica de configuración del usuario.
  UserConfigurationController(
    this._userConfiguracionService,
    this._customDialogs,
    this._customProgressDialog,
    this._appLocalizations,
  );

  /// Método para verificar un código de verificación.
  ///
  /// Este método realiza una solicitud al backend para verificar el código ingresado
  /// por el usuario y lo asocia con su cuenta.
  ///
  /// [email]: Correo electrónico del usuario.
  /// [registedCode]: Código de verificación ingresado por el usuario.
  ///
  /// Flujo del método:
  /// 1. Muestra un diálogo de progreso mientras se realiza la solicitud.
  /// 2. Realiza la solicitud al backend utilizando `UserConfiguracionService`.
  /// 3. Procesa la respuesta del backend:
  ///    - Si la respuesta es exitosa (código 200 o 201), guarda el código en las preferencias del usuario.
  ///    - Si ocurre un error, muestra un diálogo de error con el mensaje recibido.
  /// 4. Maneja excepciones inesperadas mostrando un mensaje de error en la consola.
  ///
  /// Retorna `true` si la operación es exitosa, de lo contrario `false`.
  Future<bool> verificationCodeController({
    required String email,
    required String registedCode,
  }) async {
    try {
      // Muestra el diálogo de progreso
      _customProgressDialog.show();

      // Realiza la solicitud al backend
      final response = await _userConfiguracionService.verificationCodeService(
        registedCode: registedCode,
        email: email,
      );

      // Cierra el diálogo de progreso
      _customProgressDialog.dissmiss();

      // Procesa la respuesta del backend
      if (response.statusCode == 200 || response.statusCode == 201) {
        final UserAppimotion arguments = UserAppimotion(codigo: registedCode);
        await UserDataPrefs().setCodeData(arguments);
        return true;
      } else {
        final responseData = jsonDecode(response.body);
        _customDialogs.errorAlert(
          title: "¡Ups!",
          description: responseData["Message"],
        );
      }
    } catch (e) {
      // Manejo de excepciones: cierra el diálogo de progreso y registra el error
      _customProgressDialog.dissmiss();
      log("Error al verificar codigo[${e.toString()}]");
    }
    return false;
  }

  /// Método para reenviar un código de verificación.
  ///
  /// Este método realiza una solicitud al backend para reenviar un código de verificación
  /// al correo electrónico del usuario.
  ///
  /// [email]: Correo electrónico del usuario.
  ///
  /// Flujo del método:
  /// 1. Muestra un diálogo de progreso mientras se realiza la solicitud.
  /// 2. Realiza la solicitud al backend utilizando `UserConfiguracionService`.
  /// 3. Procesa la respuesta del backend:
  ///    - Si la respuesta es exitosa (código 200 o 201), muestra un diálogo de éxito.
  ///    - Si ocurre un error, muestra un diálogo de error con el mensaje recibido.
  /// 4. Maneja excepciones inesperadas mostrando un mensaje de error en la consola.
  Future<void> resendverificationCodeController({
    required String email,
  }) async {
    try {
      // Muestra el diálogo de progreso
      _customProgressDialog.show();

      // Realiza la solicitud al backend
      final response = await _userConfiguracionService
          .resendverificationService(email: email);

      // Cierra el diálogo de progreso
      _customProgressDialog.dissmiss();

      // Procesa la respuesta del backend
      final responseData = jsonDecode(response.body);

      if (response.statusCode == 200 || response.statusCode == 201) {
        _customDialogs.approvedAlert(
          title:
              _appLocalizations!.user_configuration_controller_code_send_text,
          description: responseData['message'],
        );
      } else {
        _customDialogs.errorAlert(
          title: "¡Ups!",
          description: responseData['message'],
        );
      }
    } catch (e) {
      // Manejo de excepciones: cierra el diálogo de progreso y registra el error
      _customProgressDialog.dissmiss();
      log("Error al reenviar codigo [${e.toString()}]");
    }
  }
}
