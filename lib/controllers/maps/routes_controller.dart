import 'package:appimotion_plus/config/providers/app_localizations_provider.dart';
import 'package:appimotion_plus/controllers/controllers.dart';
import 'package:appimotion_plus/models/maps/emissions_simulation_model.dart';
import 'package:appimotion_plus/ui/widgets/dialogs/custom_dialogs.dart';
import 'package:appimotion_plus/ui/widgets/dialogs/custom_session_dialogs.dart';
import 'package:appimotion_plus/ui/widgets/providers/dialgos_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Proveedor de `InfoDetailRoutesController` utilizando Riverpod.
/// Este proveedor inyecta las dependencias necesarias para el controlador,
/// como los servicios de rutas, diálogos personalizados y localización.
final infoDetailRoutesControllerProvider =
    Provider<InfoDetailRoutesController>((ref) {
  final customDialogs = ref.watch(customDialogsProvider);
  final customSessionDialogs = ref.watch(customSessionDialogsProvider);
  final appLocalizations = ref.watch(appLocalizationsProvider);

  return InfoDetailRoutesController(
    DetailsRoutesServices(),
    customDialogs,
    appLocalizations,
    customSessionDialogs,
  );
});

/// Controlador para manejar la lógica relacionada con las rutas y simulaciones de emisiones.
///
/// Este controlador interactúa con el servicio `DetailsRoutesServices` para realizar solicitudes
/// al backend y procesar los datos relacionados con rutas y emisiones.
class InfoDetailRoutesController {
  final DetailsRoutesServices _detailRoutesService;
  final CustomDialogs _customDialogs;
  final AppLocalizations _appLocalizations;
  final CustomSessionDialogs _customSessionDialogs;

  /// Constructor del controlador `InfoDetailRoutesController`.
  ///
  /// Recibe las dependencias necesarias para manejar las rutas y simulaciones de emisiones.
  InfoDetailRoutesController(
    this._detailRoutesService,
    this._customDialogs,
    this._appLocalizations,
    this._customSessionDialogs,
  );

  /// Método para obtener información detallada de una ruta entre un origen y un destino.
  ///
  /// Este método realiza una solicitud al backend para obtener información detallada de la ruta.
  ///
  /// [origin]: Coordenadas del punto de origen.
  /// [destination]: Coordenadas del punto de destino.
  /// [transportType]: Tipo de transporte (por ejemplo, "DRIVE", "WALK").
  /// [context]: Contexto de la aplicación para mostrar diálogos.
  ///
  /// Flujo del método:
  /// 1. Realiza la solicitud al backend utilizando `DetailsRoutesServices`.
  /// 2. Procesa la respuesta del backend:
  ///    - Si la respuesta es exitosa (código 200 o 201), convierte los datos en un objeto `Routes`.
  ///    - Si ocurre un error HTTP, maneja el error utilizando `_handleHttpError`.
  /// 3. Maneja excepciones inesperadas registrando el error.
  ///
  /// Retorna un objeto `Routes` si la operación es exitosa, de lo contrario `null`.
  Future<Routes?> getDetailRouteInformation({
    required LatLng origin,
    required LatLng destination,
    required String transportType,
    required BuildContext context,
  }) async {
    try {
      final response = await _detailRoutesService.getDetailRouteService(
        origin: origin,
        destination: destination,
        transportType: transportType,
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return routesFromJson(response.body);
      } else {
        _handleHttpError(response.statusCode);
      }
    } catch (e) {
      log("Error al obtener la ruta del backend [${e.toString()}]");
    }
    return null;
  }

  /// Método para obtener la simulación de emisiones de carbono.
  ///
  /// Este método realiza una solicitud al backend para calcular las emisiones de carbono
  /// basadas en la distancia recorrida y el tipo de transporte.
  ///
  /// [kilometers]: Distancia recorrida en kilómetros.
  /// [transportType]: Tipo de transporte (por ejemplo, "DRIVE", "WALK").
  ///
  /// Flujo del método:
  /// 1. Realiza la solicitud al backend utilizando `DetailsRoutesServices`.
  /// 2. Procesa la respuesta del backend:
  ///    - Si la respuesta es exitosa (código 200 o 201), convierte los datos en un objeto `EmissionsSimulation`.
  ///    - Si ocurre un error HTTP, maneja el error utilizando `_handleHttpError`.
  /// 3. Maneja excepciones inesperadas registrando el error.
  ///
  /// Retorna un objeto `EmissionsSimulation` si la operación es exitosa, de lo contrario `null`.
  Future<EmissionsSimulation?> getEmissionsController({
    required double kilometers,
    required String transportType,
  }) async {
    try {
      final response = await _detailRoutesService.getEmissionsService(
        kilometers: kilometers,
        transportType: transportType,
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return emissionsSimulationFromJson(response.body);
      } else {
        _handleHttpError(response.statusCode);
      }
    } catch (e) {
      log("Error al registrar el usuario [${e.toString()}]");
      _handleHttpError();
    }
    return null;
  }

  /// Método privado para manejar errores HTTP.
  ///
  /// [statusCode]: Código de estado HTTP recibido en la respuesta.
  ///
  /// Este método maneja los errores HTTP comunes:
  /// - Si el código de estado es 401, muestra un diálogo de sesión expirada.
  /// - Si el código de estado es 500, muestra un mensaje de error del servidor.
  /// - Para otros códigos de estado, muestra un mensaje genérico de error.
  void _handleHttpError([int statusCode = -1]) {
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
