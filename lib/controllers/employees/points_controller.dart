import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:appimotion_plus/ui/widgets/dialogs/custom_dialogs.dart';
import 'package:appimotion_plus/ui/widgets/dialogs/custom_progress_dialog.dart';
import 'package:appimotion_plus/ui/widgets/dialogs/custom_session_dialogs.dart';
import 'package:appimotion_plus/ui/widgets/providers/dialgos_provider.dart';
import 'package:appimotion_plus/config/providers/app_localizations_provider.dart';
import 'package:appimotion_plus/controllers/controllers.dart';
import 'package:appimotion_plus/models/employees/user_campaigns_model.dart';

/// Proveedor de `PointsController` utilizando Riverpod.
/// Este proveedor inyecta las dependencias necesarias para el controlador,
/// como los servicios, diálogos personalizados y localización.
final pointsControllerProvider = Provider<PointsController>((ref) {
  final customDialogs = ref.watch(customDialogsProvider);
  final customSessionDialogs = ref.watch(customSessionDialogsProvider);
  final customProgressDialog = ref.watch(customProgressDialogProvider);
  final appLocalizations = ref.watch(appLocalizationsProvider);

  return PointsController(
    PointsService(),
    customDialogs,
    customSessionDialogs,
    customProgressDialog,
    appLocalizations,
  );
});

/// Controlador para gestionar la lógica relacionada con los puntos de usuario.
/// Este controlador interactúa con el servicio `PointsService` para realizar solicitudes
/// al backend y utiliza componentes de la interfaz de usuario para mostrar diálogos
/// de progreso, alertas y resultados al usuario.
class PointsController {
  final PointsService _pointsService;
  final CustomDialogs _customDialogs;
  final CustomSessionDialogs _customSessionDialogs;
  final CustomProgressDialog _customProgressDialog;
  final AppLocalizations _appLocalizations;

  /// Constructor del controlador `PointsController`.
  ///
  /// Recibe las dependencias necesarias para manejar la lógica de puntos de usuario.
  PointsController(
    this._pointsService,
    this._customDialogs,
    this._customSessionDialogs,
    this._customProgressDialog,
    this._appLocalizations,
  );

  /// Método para obtener las campañas asociadas al usuario.
  ///
  /// Este método realiza una solicitud al backend para obtener las campañas
  /// relacionadas con los puntos del usuario.
  ///
  /// Flujo del método:
  /// 1. Muestra un diálogo de progreso mientras se realiza la solicitud.
  /// 2. Realiza la solicitud al backend utilizando `PointsService`.
  /// 3. Procesa la respuesta del backend:
  ///    - Si la respuesta es exitosa (código 200), retorna un objeto `CampaignData`.
  ///    - Si el código de estado es 401, muestra un diálogo de sesión expirada.
  ///    - Si ocurre un error, muestra un diálogo de error con un mensaje genérico.
  /// 4. Maneja excepciones inesperadas mostrando un mensaje de error en la consola.
  ///
  /// Retorna un objeto `CampaignData` si la operación es exitosa, de lo contrario `null`.
  Future<CampaignData?> getUserCampaignsController() async {
    try {
      // Muestra el diálogo de progreso
      _customProgressDialog.show();

      // Realiza la solicitud al backend
      final response = await _pointsService.getUserCampaignService();

      // Cierra el diálogo de progreso
      _customProgressDialog.dissmiss();

      // Procesa la respuesta del backend
      if (response.statusCode == 200) {
        final Map<String, dynamic> responseData = json.decode(response.body);
        return CampaignData.fromJson(responseData);
      } else if (response.statusCode == 401) {
        // Muestra un diálogo de sesión expirada
        _customSessionDialogs.showSessionExpiredDialog();
      } else {
        // Muestra un diálogo de error genérico
        _customDialogs.errorAlert(
          title: "¡Ups!",
          description: _appLocalizations.somethingWentWrong,
        );
      }
    } catch (e) {
      // Manejo de excepciones: cierra el diálogo de progreso y registra el error
      _customProgressDialog.dissmiss();
      log("Error al obtener datos ${e.toString()}");
    }
    return null;
  }
}
