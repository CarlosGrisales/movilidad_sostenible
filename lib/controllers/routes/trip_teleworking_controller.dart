import 'dart:convert';
import 'dart:developer';

import 'package:appimotion_plus/models/trips/trip_indicators_result.dart';
import 'package:appimotion_plus/models/trips/trip_teletrabajo_model.dart';
import 'package:appimotion_plus/ui/views/telecommuting/dialogs/dialogs_telecommuting.dart';
import 'package:appimotion_plus/ui/views/telecommuting/providers/dialogs_telecommuting_provider.dart';
import 'package:flutter/material.dart';
import 'package:appimotion_plus/config/l10n/app_localizations.dart';
import 'package:appimotion_plus/ui/widgets/dialogs/custom_dialogs.dart';
import 'package:appimotion_plus/ui/widgets/dialogs/custom_progress_dialog.dart';
import 'package:appimotion_plus/ui/widgets/dialogs/custom_session_dialogs.dart';
import 'package:appimotion_plus/config/providers/app_localizations_provider.dart';
import 'package:appimotion_plus/services/routes/trip_service.dart';
import 'package:appimotion_plus/services/routes/trip_teleworking_service.dart';
import 'package:appimotion_plus/ui/widgets/providers/dialgos_provider.dart';
import 'package:appimotion_plus/models/trips/trip.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Proveedor de `TeleworkingTripController` utilizando Riverpod.
///
/// Este proveedor inyecta las dependencias necesarias para el controlador,
/// como los servicios de teletrabajo, diálogos personalizados y localización.
final tripTeleworkingControllerProvider =
    Provider<TeleworkingTripController>((ref) {
  final customDialogs = ref.watch(customDialogsProvider);
  final customSessionDialogs = ref.watch(customSessionDialogsProvider);
  final customProgressDialog = ref.watch(customProgressDialogProvider);
  final appLocalizations = ref.watch(appLocalizationsProvider);
  final dialogsTelecommuting = ref.watch(dialogsTelecommutingProvider);

  return TeleworkingTripController(
    TeleworkingService(),
    TripService(), // Reemplazar con la instancia correcta de TeleworkingService si es necesario
    customDialogs,
    customSessionDialogs,
    customProgressDialog,
    appLocalizations,
    dialogsTelecommuting,
  );
});

/// Controlador para manejar la lógica relacionada con los viajes de teletrabajo.
///
/// Este controlador interactúa con los servicios `TeleworkingService` y `TripService`
/// para realizar solicitudes al backend y procesar los datos relacionados con viajes
/// de teletrabajo, como creación, cancelación y finalización.
class TeleworkingTripController {
  final TeleworkingService _teleworkingService;
  final TripService _tripService;
  final CustomDialogs _customDialogs;
  final CustomSessionDialogs _customSessionDialogs;
  final CustomProgressDialog _customProgressDialog;
  final DialogsTelecommuting _customDialogsTelecommuting;
  final AppLocalizations _appLocalizations;

  /// Constructor del controlador `TeleworkingTripController`.
  ///
  /// Recibe las dependencias necesarias para manejar los viajes de teletrabajo.
  TeleworkingTripController(
      this._teleworkingService,
      this._tripService,
      this._customDialogs,
      this._customSessionDialogs,
      this._customProgressDialog,
      this._appLocalizations,
      this._customDialogsTelecommuting);

  /// Centraliza el manejo de errores HTTP.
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

  /// Método para crear un viaje de teletrabajo.
  ///
  /// [tripDuration]: Duración estimada del viaje.
  /// [dateTimeStart]: Fecha y hora de inicio del viaje.
  /// [dateTimeEnd]: Fecha y hora de finalización del viaje.
  /// [tripType]: Tipo de viaje.
  /// [timeZone]: Zona horaria.
  /// [fechaActual]: Fecha actual.
  /// [startTime]: Hora de inicio (opcional).
  /// [endTime]: Hora de finalización (opcional).
  /// [totalHours]: Total de horas trabajadas.
  ///
  /// Muestra un diálogo de confirmación si la operación es exitosa.
  Future<void> createTeleworkingController({
    required double tripDuration,
    required String dateTimeStart,
    required String dateTimeEnd,
    required int tripType,
    required String timeZone,
    required String fechaActual,
    TimeOfDay? startTime,
    TimeOfDay? endTime,
    required double totalHours,
  }) async {
    final trip = CreateTripModel(
      tripDuration: tripDuration,
      dateTimeStart: dateTimeStart,
      dateTimeEnd: dateTimeEnd,
      tripType: tripType,
      timeZone: timeZone,
    );

    try {
      _customProgressDialog.show();
      final response = await _tripService.createTripService(trip);
      _customProgressDialog.dissmiss();

      final Map<String, dynamic> responseData = json.decode(response.body);

      if (response.statusCode == 200 || response.statusCode == 201) {
        _customDialogsTelecommuting.showTelecommutingCreate(
            fechaActual, startTime, endTime);
        return;
      }
      _handleHttpError(response.statusCode, responseData["Message"]);
    } catch (e) {
      _customProgressDialog.dissmiss();
      _customDialogs.errorAlert(
        title: "¡Ups!",
        description: _appLocalizations.somethingWentWrong,
      );
    }
  }

  /// Método para obtener la lista de viajes de teletrabajo.
  ///
  /// Retorna una lista de datos si la operación es exitosa, de lo contrario una lista vacía.
  Future<List<dynamic>> getListTeleworkingController() async {
    try {
      _customProgressDialog.show();
      final response = await _teleworkingService.getListTeleworkingservices();
      _customProgressDialog.dissmiss();
      final responseData = jsonDecode(response.body);
      if (response.statusCode == 200 || response.statusCode == 201) {
        return responseData['data'] ?? [];
      }
      _handleHttpError(response.statusCode, responseData["Message"]);
      return [];
    } catch (e) {
      _customProgressDialog.dissmiss();
      _customDialogs.errorAlert(
        title: "¡Ups!",
        description: _appLocalizations.somethingWentWrong,
      );
      return [];
    }
  }

  /// Método para cancelar un viaje de teletrabajo.
  ///
  /// [tripId]: ID del viaje a cancelar.
  ///
  /// Retorna `true` si la operación es exitosa, de lo contrario `false`.
  Future<bool> cancelTeleworkingController(String tripId) async {
    try {
      _customProgressDialog.show();
      final response =
          await _teleworkingService.cancelTeleworkingSevices(tripId);
      _customProgressDialog.dissmiss();
      if (response.statusCode == 200) {
        _customDialogs.approvedAlert(
          description: _appLocalizations.tripdeleted,
          telecommuting: '0',
        );
        return true;
      }
      _handleHttpError(response.statusCode, response.body);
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

  /// Método para finalizar un viaje de teletrabajo.
  ///
  /// [tripId]: ID del viaje a finalizar.
  /// [points]: Puntos obtenidos por el viaje.
  ///
  /// Retorna un objeto `TripIndicators` si la operación es exitosa, de lo contrario `null`.
  Future<TripIndicators?> finishTeleworkingController(
      String tripId, double points) async {
    final trip = TripTeletrabajoModel(tripId: tripId, type: 0, points: points);
    try {
      _customProgressDialog.show();
      final response =
          await _teleworkingService.finishTeleworkingServices(trip);
      _customProgressDialog.dissmiss();
      if (response.statusCode == 200 || response.statusCode == 201) {
        return tripIndicatorsFromJson(response.body);
      }
      _handleHttpError(response.statusCode);
      return null;
    } catch (e) {
      _customProgressDialog.dissmiss();
      _customDialogs.errorAlert(
        title: "¡Ups!",
        description: 'Error al actualizar el viaje. Inténtalo más tarde.',
      );
      return null;
    }
  }

  /// Método para obtener los puntos de teletrabajo.
  ///
  /// Retorna los puntos obtenidos si la operación es exitosa, de lo contrario `null`.
  Future<double?> getpointsController() async {
    try {
      final response = await _teleworkingService.getPointsTeleworkingService();

      if (response.statusCode == 200 || response.statusCode == 201) {
        final Map<String, dynamic> responseData = json.decode(response.body);
        final double points = responseData["data"]["points"];
        return points.toDouble();
      } else {
        String message = 'Error Desconocido';
        if (response.statusCode == -1) {
          message = 'Sin conexión a Internet';
          return 0;
        } else if (response.statusCode == 401 ||
            response.statusCode == 400 ||
            response.statusCode == 404) {
          message = 'No se encontraron puntos de campaña';
        }
        debugPrint(message);
        return 0;
      }
    } catch (e) {
      log("Error al obtener el módulo: ${e.toString()}");
    }
    return null;
  }
}
