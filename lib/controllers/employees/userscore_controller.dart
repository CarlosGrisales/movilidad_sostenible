import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:appimotion_plus/ui/widgets/dialogs/custom_dialogs.dart';
import 'package:appimotion_plus/ui/widgets/dialogs/custom_progress_dialog.dart';
import 'package:appimotion_plus/ui/widgets/dialogs/custom_session_dialogs.dart';
import 'package:appimotion_plus/config/providers/app_localizations_provider.dart';
import 'package:appimotion_plus/controllers/controllers.dart';
import 'package:appimotion_plus/ui/widgets/providers/dialgos_provider.dart';

/// Proveedor de `UserScoreController` utilizando Riverpod.
/// Este proveedor inyecta las dependencias necesarias para el controlador,
/// como los servicios, diálogos personalizados, localización y diálogos de sesión.
final userScoreControllerProvider = Provider<UserScoreController>((ref) {
  final customDialogs = ref.watch(customDialogsProvider);
  final customProgressDialog = ref.watch(customProgressDialogProvider);
  final customSessionDialogs = ref.watch(customSessionDialogsProvider);
  final appLocalizations = ref.watch(appLocalizationsProvider);

  return UserScoreController(
    UserscoreService(),
    customDialogs,
    appLocalizations,
    customSessionDialogs,
    customProgressDialog,
  );
});

/// Controlador para gestionar la lógica relacionada con los puntajes de usuario.
/// Este controlador interactúa con el servicio `UserscoreService` para realizar solicitudes
/// al backend y utiliza componentes de la interfaz de usuario para mostrar diálogos
/// de progreso, alertas y resultados.
class UserScoreController {
  final UserscoreService _userscoreService;
  final CustomDialogs _customDialogs;
  final AppLocalizations _appLocalizations;
  final CustomSessionDialogs _customSessionDialogs;
  final CustomProgressDialog _customProgressDialog;

  /// Constructor del controlador `UserScoreController`.
  ///
  /// Recibe las dependencias necesarias para manejar la lógica de puntajes de usuario.
  UserScoreController(
    this._userscoreService,
    this._customDialogs,
    this._appLocalizations,
    this._customSessionDialogs,
    this._customProgressDialog,
  );

  /// Método para obtener los mejores puntajes de la campaña actual.
  ///
  /// Este método realiza una solicitud al backend para obtener los puntajes más altos
  /// de la campaña actual.
  ///
  /// Flujo del método:
  /// 1. Muestra un diálogo de progreso mientras se realiza la solicitud.
  /// 2. Realiza la solicitud al backend utilizando `UserscoreService`.
  /// 3. Procesa la respuesta del backend:
  ///    - Si la respuesta es exitosa (código 200), convierte los datos en una lista de `Topincurrentcampaign`.
  ///    - Si ocurre un error, maneja el error utilizando `_handleHttpError`.
  /// 4. Maneja excepciones inesperadas cerrando el diálogo de progreso.
  ///
  /// Retorna una lista de objetos `Topincurrentcampaign` si la operación es exitosa.
  Future<List<Topincurrentcampaign>> gettopincurrentcampaign() async {
    List<Topincurrentcampaign> listtopincurren = [];
    try {
      // Muestra el diálogo de progreso
      _customProgressDialog.show();

      // Realiza la solicitud al backend
      final response = await _userscoreService.gettopincurrentcampaign();

      // Cierra el diálogo de progreso
      _customProgressDialog.dissmiss();

      // Procesa la respuesta del backend
      if (response.statusCode == 200) {
        final List<dynamic> userData = jsonDecode(response.body)['data'];

        for (var usersData in userData) {
          listtopincurren.add(Topincurrentcampaign.fromJson(usersData));
        }
      } else {
        // Maneja errores HTTP
        _handleHttpError(response.statusCode);
      }
    } catch (e) {
      // Manejo de excepciones: cierra el diálogo de progreso
      _customProgressDialog.dissmiss();
    }
    return listtopincurren;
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
