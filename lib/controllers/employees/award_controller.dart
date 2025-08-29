import 'dart:convert';
import 'package:appimotion_plus/ui/views/points/dialogs/redeem_points_dialog.dart';
import 'package:appimotion_plus/ui/views/points/providers/dialog_provider.dart';
import 'package:appimotion_plus/ui/widgets/dialogs/custom_progress_dialog.dart';
import 'package:appimotion_plus/ui/widgets/providers/dialgos_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:appimotion_plus/config/providers/app_localizations_provider.dart';
import 'package:appimotion_plus/services/employes/award_service.dart';
import 'package:appimotion_plus/config/l10n/app_localizations.dart';

/// Proveedor de `AwardController` utilizando Riverpod.
/// Este proveedor inyecta las dependencias necesarias para el controlador,
/// como los servicios, diálogos personalizados y localización.
final awardControllerProvider = Provider<AwardController>((ref) {
  final customDialogs = ref.watch(redeemPointsDialogProvider);
  final customProgressDialog = ref.watch(customProgressDialogProvider);
  final appLocalizations = ref.watch(appLocalizationsProvider);

  return AwardController(
    AwardService(),
    customDialogs,
    customProgressDialog,
    appLocalizations,
  );
});

/// Controlador para gestionar la lógica relacionada con la redención de premios.
/// Este controlador interactúa con el servicio `AwardService` para realizar solicitudes
/// al backend y utiliza componentes de la interfaz de usuario para mostrar diálogos
/// de progreso y resultados al usuario.
class AwardController {
  final AwardService _awardService;
  final RedeemPointsDialog _customDialogs;
  final CustomProgressDialog _customProgressDialog;
  final AppLocalizations _appLocalizations;

  /// Constructor del controlador `AwardController`.
  ///
  /// Recibe las dependencias necesarias para manejar la lógica de redención de premios.
  AwardController(
    this._awardService,
    this._customDialogs,
    this._customProgressDialog,
    this._appLocalizations,
  );

  /// Método para redimir un premio asociado a una campaña.
  ///
  /// Este método realiza una solicitud al backend para redimir un premio y
  /// muestra los resultados al usuario mediante diálogos personalizados.
  ///
  /// [campaignId]: ID de la campaña asociada al premio.
  /// [awardId]: ID del premio que se desea redimir.
  ///
  /// Flujo del método:
  /// 1. Muestra un diálogo de progreso mientras se realiza la solicitud.
  /// 2. Realiza la solicitud al backend utilizando `AwardService`.
  /// 3. Procesa la respuesta del backend:
  ///    - Si la respuesta es exitosa (código 200 o 201), muestra un diálogo de éxito.
  ///    - Si ocurre un error, muestra un diálogo de error con el mensaje recibido.
  /// 4. Maneja excepciones inesperadas mostrando un diálogo de error genérico.
  Future<void> redeemAward(String campaignId, String awardId) async {
    try {
      // Muestra el diálogo de progreso
      _customProgressDialog.show();

      // Realiza la solicitud al backend
      final response = await _awardService.userRedeemAward(campaignId, awardId);

      // Cierra el diálogo de progreso
      _customProgressDialog.dissmiss();

      // Decodifica la respuesta del backend
      final responseData = json.decode(response.body);
      final message = responseData["message"]?.toString();

      // Verifica el código de estado de la respuesta
      if (response.statusCode == 200 || response.statusCode == 201) {
        // Muestra un diálogo de éxito
        _customDialogs.prizeRedeemCorrectlyDialog(
          title: _appLocalizations.award_controller_dialog_view_title_text,
          description: message,
        );
        return;
      }

      // Muestra un diálogo de error si el código de estado no es exitoso
      _customDialogs.prizeRedeemErrorDialog(
        title: "¡Ups!",
        description: message,
      );
    } catch (e) {
      // Manejo de excepciones: cierra el diálogo de progreso y muestra un error genérico
      _customProgressDialog.dissmiss();
      _customDialogs.prizeRedeemErrorDialog(
        title: "¡Ups!",
        description: _appLocalizations.somethingWentWrong,
      );
    }
  }
}
