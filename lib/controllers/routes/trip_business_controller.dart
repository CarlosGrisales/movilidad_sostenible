import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:appimotion_plus/ui/widgets/dialogs/custom_dialogs.dart';
import 'package:appimotion_plus/ui/widgets/dialogs/custom_progress_dialog.dart';
import 'package:appimotion_plus/ui/widgets/dialogs/custom_session_dialogs.dart';
import 'package:appimotion_plus/ui/widgets/providers/dialgos_provider.dart';
import 'package:appimotion_plus/config/providers/app_localizations_provider.dart';
import 'package:appimotion_plus/controllers/controllers.dart';

/// Proveedor de `BussinesTripController` utilizando Riverpod.
/// Este proveedor inyecta las dependencias necesarias para el controlador,
/// como los servicios de negocio, diálogos personalizados y localización.
final businnesTripControllerProvider = Provider<BussinesTripController>((ref) {
  final customDialogs = ref.watch(customDialogsProvider);
  final customSessionDialogs = ref.watch(customSessionDialogsProvider);
  final customProgressDialog = ref.watch(customProgressDialogProvider);
  final appLocalizations = ref.watch(appLocalizationsProvider);

  return BussinesTripController(
    BusinessService(),
    customDialogs,
    customSessionDialogs,
    customProgressDialog,
    appLocalizations,
  );
});

/// Controlador para manejar la lógica relacionada con los viajes de negocio.
///
/// Este controlador interactúa con el servicio `BusinessService` para realizar solicitudes
/// al backend y procesar los datos relacionados con reservas y rutas de negocio.
class BussinesTripController {
  final BusinessService _businessService;
  final CustomDialogs _customDialogs;
  final CustomSessionDialogs _customSessionDialogs;
  final CustomProgressDialog _customProgressDialog;
  final AppLocalizations _appLocalizations;

  /// Constructor del controlador `BussinesTripController`.
  ///
  /// Recibe las dependencias necesarias para manejar las reservas y rutas de negocio.
  BussinesTripController(
    this._businessService,
    this._customDialogs,
    this._customSessionDialogs,
    this._customProgressDialog,
    this._appLocalizations,
  );

  /// Método para cancelar una reserva.
  ///
  /// [reservationId]: ID de la reserva a cancelar.
  ///
  /// Flujo del método:
  /// 1. Muestra un diálogo de progreso mientras se realiza la solicitud.
  /// 2. Realiza la solicitud al backend utilizando `BusinessService`.
  /// 3. Procesa la respuesta del backend:
  ///    - Si la respuesta es exitosa (código 200 o 201), muestra un diálogo de éxito.
  ///    - Si ocurre un error HTTP, maneja el error utilizando `_handleHttpError`.
  /// 4. Maneja excepciones inesperadas cerrando el diálogo de progreso y mostrando un mensaje de error.
  ///
  /// Retorna `true` si la operación es exitosa, de lo contrario `false`.
  Future<bool> cancelReservationController(String reservationId) async {
    try {
      _customProgressDialog.show();
      final response =
          await _businessService.cancelReservationServices(reservationId);
      _customProgressDialog.dissmiss();

      if (response.statusCode == 200 || response.statusCode == 201) {
        _customDialogs.approvedAlert(
          description: _appLocalizations.tripdeleted,
        );
        return true;
      } else {
        _handleHttpError(response.statusCode);
        return false;
      }
    } catch (e) {
      _customProgressDialog.dissmiss();
      log('Error cancelling trip: $e');
      _customDialogs.errorAlert(
        title: "¡Ups!",
        description: _appLocalizations.somethingWentWrong,
      );
      return false;
    }
  }

  /// Método para reservar una ruta de negocio.
  ///
  /// [reservationId]: ID de la reserva a realizar.
  ///
  /// Flujo del método:
  /// 1. Muestra un diálogo de progreso mientras se realiza la solicitud.
  /// 2. Realiza la solicitud al backend utilizando `BusinessService`.
  /// 3. Procesa la respuesta del backend:
  ///    - Si la respuesta es exitosa (código 200 o 201), retorna `true`.
  ///    - Si ocurre un error HTTP, maneja el error utilizando `_handleHttpError`.
  /// 4. Maneja excepciones inesperadas cerrando el diálogo de progreso y mostrando un mensaje de error.
  ///
  /// Retorna `true` si la operación es exitosa, de lo contrario `false`.
  Future<bool> reserveBussinesRouteController(String reservationId) async {
    try {
      _customProgressDialog.show();
      final response =
          await _businessService.reserveBussinesRouteServices(reservationId);
      _customProgressDialog.dissmiss();
      final responseData = jsonDecode(response.body);
      if (response.statusCode == 200 || response.statusCode == 201) {
        return true;
      } else {
        _handleHttpError(response.statusCode, responseData["Message"]);
      }
      return false;
    } catch (e) {
      _customProgressDialog.dissmiss();
      _customDialogs.errorAlert(
        title: "¡Ups!",
        description: _appLocalizations.somethingWentWrong,
      );
      return false;
    }
  }

  /// Método para obtener las reservas de un cliente.
  ///
  /// Flujo del método:
  /// 1. Muestra un diálogo de progreso mientras se realiza la solicitud.
  /// 2. Realiza la solicitud al backend utilizando `BusinessService`.
  /// 3. Procesa la respuesta del backend:
  ///    - Si la respuesta es exitosa (código 200), convierte los datos en una lista de `BusinessRoute`.
  ///    - Si ocurre un error HTTP, maneja el error utilizando `_handleHttpError`.
  /// 4. Maneja excepciones inesperadas cerrando el diálogo de progreso y mostrando un mensaje de error.
  ///
  /// Retorna una lista de objetos `BusinessRoute` si la operación es exitosa, de lo contrario una lista vacía.
  Future<List<BusinessRoute>> getReservationOfClientController() async {
    List<BusinessRoute> businessRoutes = [];
    try {
      _customProgressDialog.show();
      final response = await _businessService.getReservationsOfClientServices();
      _customProgressDialog.dissmiss();
      if (response.statusCode != 200) {
        _handleHttpError(response.statusCode);
        return businessRoutes;
      }

      final Map<String, dynamic> responseData = json.decode(response.body);
      List<dynamic> businessRouteDecode = responseData['data'];
      for (var businessRoute in businessRouteDecode) {
        BusinessRoute businessRouteObj = BusinessRoute.fromJson(businessRoute);
        businessRouteObj.locationOrigin =
            RelevantLocation.fromJson(businessRoute['locationOrigin']);
        businessRouteObj.locationDestination =
            RelevantLocation.fromJson(businessRoute['locationDestination']);
        List<dynamic> locations = businessRoute['locationsPointsStopsRoute'];
        for (var locationsPointsStopsRoutes in locations) {
          businessRouteObj.locationsPointsStopsRoutes.add(
              LocationsPointsStopsRoute.fromJson(locationsPointsStopsRoutes));
        }
        businessRoutes.add(businessRouteObj);
      }
      return businessRoutes;
    } catch (e) {
      _customProgressDialog.dissmiss();
      _customDialogs.errorAlert(
        title: "¡Ups!",
        description: _appLocalizations.somethingWentWrong,
      );
      return businessRoutes;
    }
  }

  /// Método para obtener las reservas de un usuario.
  ///
  /// Este método realiza una solicitud al backend para obtener las reservas asociadas a un usuario.
  ///
  /// Flujo del método:
  /// 1. Muestra un diálogo de progreso mientras se realiza la solicitud.
  /// 2. Realiza la solicitud al backend utilizando `BusinessService`.
  /// 3. Procesa la respuesta del backend:
  ///    - Si la respuesta tiene un código de estado 404, retorna una lista vacía.
  ///    - Si la respuesta tiene un código de estado diferente a 200, maneja el error utilizando `_handleHttpError`.
  ///    - Si la respuesta es exitosa (código 200), convierte los datos en una lista de objetos `BusinessRoute`.
  /// 4. Maneja excepciones inesperadas cerrando el diálogo de progreso y mostrando un mensaje de error.
  ///
  /// Retorna una lista de objetos `BusinessRoute` si la operación es exitosa, de lo contrario una lista vacía.
  Future<List<BusinessRoute>> getReservationOfUserController() async {
    List<BusinessRoute> businessRoutesList = [];
    try {
      // Muestra el diálogo de progreso
      _customProgressDialog.show();

      // Realiza la solicitud al backend
      final response = await _businessService.getReservationOfUserServices();

      // Cierra el diálogo de progreso
      _customProgressDialog.dissmiss();

      // Manejo de códigos de estado no exitosos
      if (response.statusCode != 200) {
        if (response.statusCode == 404) {
          return businessRoutesList; // Retorna una lista vacía si no se encuentran reservas
        } else {
          _handleHttpError(response.statusCode);
          return businessRoutesList;
        }
      }

      // Procesa la respuesta exitosa
      final Map<String, dynamic> decodeResponse = json.decode(response.body);
      List<dynamic> businessRouteDecode = decodeResponse['data'];

      // Convierte los datos en objetos `BusinessRoute`
      for (var businessRoute in businessRouteDecode) {
        BusinessRoute businessRouteObj = BusinessRoute.fromJson(businessRoute);
        businessRouteObj.locationOrigin =
            RelevantLocation.fromJson(businessRoute['locationOrigin']);
        businessRouteObj.locationDestination =
            RelevantLocation.fromJson(businessRoute['locationDestination']);
        List<dynamic> locations = businessRoute['locationsPointsStopsRoute'];
        for (var locationsPointsStopsRoutes in locations) {
          businessRouteObj.locationsPointsStopsRoutes.add(
              LocationsPointsStopsRoute.fromJson(locationsPointsStopsRoutes));
        }
        businessRoutesList.add(businessRouteObj);
      }

      return businessRoutesList;
    } catch (e) {
      // Manejo de excepciones inesperadas
      _customProgressDialog.dissmiss();
      _customDialogs.errorAlert(
        title: "¡Ups!",
        description: _appLocalizations.somethingWentWrong,
      );
      return businessRoutesList;
    }
  }

  /// Método privado para manejar errores HTTP.
  ///
  /// [statusCode]: Código de estado HTTP recibido en la respuesta.
  /// [message]: Mensaje opcional para mostrar en caso de error.
  ///
  /// Este método maneja los errores HTTP comunes:
  /// - Si el código de estado es 401, muestra un diálogo de sesión expirada.
  /// - Si el código de estado es 500, muestra un mensaje de error del servidor.
  /// - Para otros códigos de estado, muestra un mensaje genérico de error.
  void _handleHttpError(int statusCode, [String? message]) {
    if (statusCode == 401) {
      _customSessionDialogs.showSessionExpiredDialog();
    } else {
      _customDialogs.errorAlert(
        title: "¡Ups!",
        description: statusCode == 500
            ? _appLocalizations.servererror
            : message ?? _appLocalizations.somethingWentWrong,
      );
    }
  }
}
