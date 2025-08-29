import 'dart:convert';
import 'package:appimotion_plus/config/l10n/app_localizations.dart';
import 'package:appimotion_plus/config/providers/app_localizations_provider.dart';
import 'package:appimotion_plus/models/notification/notification_model.dart';
import 'package:appimotion_plus/models/notification/pending_carpooling_trips.dart';
import 'package:appimotion_plus/models/trips/trip_details.dart';
import 'package:appimotion_plus/services/notification/notification_service.dart';
import 'package:appimotion_plus/services/routes/trip_shared_service.dart';
import 'package:appimotion_plus/ui/widgets/dialogs/custom_dialogs.dart';
import 'package:appimotion_plus/ui/widgets/dialogs/custom_session_dialogs.dart';
import 'package:appimotion_plus/ui/widgets/providers/dialgos_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Proveedor de `NotificationsController` utilizando Riverpod.
/// Este proveedor inyecta las dependencias necesarias para el controlador,
/// como los servicios de notificaciones, diálogos personalizados y localización.
final notificationsControllerProvider =
    Provider<NotificationsController>((ref) {
  final customDialogs = ref.watch(customDialogsProvider);
  final customSessionDialogs = ref.watch(customSessionDialogsProvider);
  final appLocalizations = ref.watch(appLocalizationsProvider);

  return NotificationsController(
    NotificationService(),
    SharedService(),
    customDialogs,
    appLocalizations,
    customSessionDialogs,
  );
});

/// Controlador para manejar la lógica relacionada con las notificaciones y los viajes compartidos.
///
/// Este controlador interactúa con los servicios `NotificationService` y `SharedService` para realizar solicitudes
/// al backend y procesar los datos relacionados con notificaciones y viajes compartidos.
class NotificationsController {
  final NotificationService _notificationService;
  final SharedService _sharedService;
  final CustomDialogs _customDialogs;
  final AppLocalizations _appLocalizations;
  final CustomSessionDialogs _customSessionDialogs;

  /// Constructor del controlador `NotificationsController`.
  ///
  /// Recibe las dependencias necesarias para manejar las notificaciones y los viajes compartidos.
  NotificationsController(
    this._notificationService,
    this._sharedService,
    this._customDialogs,
    this._appLocalizations,
    this._customSessionDialogs,
  );

  /// Método para obtener las notificaciones del usuario.
  ///
  /// Este método realiza una solicitud al backend para obtener las notificaciones asociadas al usuario.
  ///
  /// Flujo del método:
  /// 1. Realiza la solicitud al backend utilizando `NotificationService`.
  /// 2. Procesa la respuesta del backend:
  ///    - Si la respuesta es exitosa (código 200), convierte los datos en una lista de `NotificationData`.
  ///    - Si ocurre un error HTTP, maneja el error utilizando `_handleHttpError`.
  /// 3. Maneja excepciones inesperadas registrando el error.
  ///
  /// Retorna una lista de objetos `NotificationData` si la operación es exitosa, de lo contrario una lista vacía.
  Future<List<NotificationData>> fetchNotifications() async {
    List<NotificationData> lisnotification = [];
    try {
      final response = await _notificationService.getNotificationsOfUser();

      if (response.statusCode == 200) {
        final List<dynamic> userData = jsonDecode(response.body)['data'];

        for (var usersData in userData) {
          lisnotification.add(NotificationData.fromJson(usersData));
        }
      } else {
        _handleHttpError(response.statusCode);
      }
    } catch (e) {
      _handleHttpError();
    }
    return lisnotification;
  }

  /// Método para obtener el ID del viaje compartido.
  ///
  /// Este método realiza una solicitud al backend para obtener el ID del viaje compartido.
  ///
  /// Flujo del método:
  /// 1. Realiza la solicitud al backend utilizando `NotificationService`.
  /// 2. Procesa la respuesta del backend:
  ///    - Si la respuesta es exitosa (código 200 o 201), extrae el ID del viaje compartido.
  ///    - Si ocurre un error HTTP, maneja el error utilizando `_handleHttpError`.
  /// 3. Maneja excepciones inesperadas registrando el error.
  ///
  /// Retorna el ID del viaje compartido como un `String` si la operación es exitosa, de lo contrario una cadena vacía.
  Future<String> getTripSharedId() async {
    try {
      final response = await _notificationService.getTripSharedId();

      if (response.statusCode == 200 || response.statusCode == 201) {
        final Map<String, dynamic> responseDataUser =
            json.decode(response.body);
        return responseDataUser["data"][0]["data"]["tripSharedId"];
      } else {
        _handleHttpError(response.statusCode);
      }
    } catch (e) {
      _handleHttpError();
    }
    return "";
  }

  /// Método para obtener los detalles de todos los viajes compartidos.
  ///
  /// Este método realiza una solicitud al backend para obtener los detalles de los viajes compartidos.
  ///
  /// Flujo del método:
  /// 1. Realiza la solicitud al backend utilizando `SharedService`.
  /// 2. Procesa la respuesta del backend:
  ///    - Si la respuesta es exitosa (código 200), convierte los datos en una lista de `TripDetails`.
  ///    - Si ocurre un error HTTP, maneja el error utilizando `_handleHttpError`.
  /// 3. Maneja excepciones inesperadas registrando el error.
  ///
  /// Retorna una lista de objetos `TripDetails` si la operación es exitosa, de lo contrario una lista vacía.
  Future<List<TripDetails>> getAllTripDetails() async {
    List<TripDetails> listTripShared = [];
    try {
      final response = await _sharedService.getTripDetailsService();

      if (response.statusCode == 200) {
        final List<dynamic> userData = jsonDecode(response.body)['data'];

        for (var usersData in userData) {
          listTripShared.add(TripDetails.fromJson(usersData));
        }
        return listTripShared;
      } else {
        final Map<String, dynamic> responseBody = jsonDecode(response.body);
        _handleHttpError(response.statusCode, responseBody['Message']);
      }
    } catch (e) {
      _handleHttpError();
    }
    return listTripShared;
  }

  /// Método para obtener todos los viajes pendientes.
  ///
  /// Este método realiza una solicitud al backend para obtener los viajes pendientes.
  ///
  /// [context]: Contexto de la aplicación para mostrar diálogos.
  ///
  /// Flujo del método:
  /// 1. Realiza la solicitud al backend utilizando `SharedService`.
  /// 2. Procesa la respuesta del backend:
  ///    - Si la respuesta es exitosa (código 200), convierte los datos en una lista de `Datum`.
  ///    - Si ocurre un error HTTP, maneja el error utilizando `_handleHttpError`.
  /// 3. Maneja excepciones inesperadas registrando el error.
  ///
  /// Retorna una lista de objetos `Datum` si la operación es exitosa, de lo contrario una lista vacía.
  Future<List<Datum>> getAllTripsPending({
    required BuildContext context,
  }) async {
    List<Datum> listTripShared = [];
    try {
      final response = await _sharedService.getAllTripsPendingService();

      if (response.statusCode == 200) {
        final List<dynamic> responseData = jsonDecode(response.body)['data'];
        for (var data in responseData) {
          listTripShared.add(Datum.fromJson(data));
        }
        return listTripShared;
      } else {
        final Map<String, dynamic> responseBody = jsonDecode(response.body);
        _handleHttpError(response.statusCode, responseBody['Message']);
      }
    } catch (e) {
      _handleHttpError();
    }
    return listTripShared;
  }

  /// Método privado para manejar errores HTTP.
  ///
  /// [statusCode]: Código de estado HTTP recibido en la respuesta.
  ///
  /// Este método maneja los errores HTTP comunes:
  /// - Si el código de estado es 401, muestra un diálogo de sesión expirada.
  /// - Si el código de estado es 500, muestra un mensaje de error del servidor.
  /// - Para otros códigos de estado, muestra un mensaje genérico de error.
  void _handleHttpError([int statusCode = -1, String? message]) {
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
