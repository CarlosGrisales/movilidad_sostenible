import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:appimotion_plus/models/trips/tripshared_users_applicants_model.dart';
import 'package:appimotion_plus/config/providers/app_localizations_provider.dart';
import 'package:appimotion_plus/controllers/controllers.dart';
import 'package:appimotion_plus/models/trips/trip_zone_model.dart';
import 'package:appimotion_plus/ui/widgets/dialogs/custom_dialogs.dart';
import 'package:appimotion_plus/ui/widgets/dialogs/custom_progress_dialog.dart';
import 'package:appimotion_plus/ui/widgets/dialogs/custom_session_dialogs.dart';
import 'package:appimotion_plus/ui/widgets/providers/dialgos_provider.dart';

/// Proveedor de `SharedTripController` utilizando Riverpod.
///
/// Este proveedor inyecta las dependencias necesarias para el controlador,
/// como los servicios de viajes compartidos, diálogos personalizados y localización.
final sharedTripControllerProvider = Provider<SharedTripController>((ref) {
  final customDialogs = ref.watch(customDialogsProvider);
  final customSessionDialogs = ref.watch(customSessionDialogsProvider);
  final customProgressDialog = ref.watch(customProgressDialogProvider);
  final appLocalizations = ref.watch(appLocalizationsProvider);

  return SharedTripController(
    SharedService(),
    customDialogs,
    customSessionDialogs,
    customProgressDialog,
    appLocalizations,
  );
});

/// Controlador para manejar la lógica relacionada con los viajes compartidos.
///
/// Este controlador interactúa con el servicio `SharedService` para realizar solicitudes
/// al backend y procesar los datos relacionados con viajes compartidos, solicitudes de usuarios
/// y registro de viajes.
class SharedTripController {
  final SharedService _service;
  final CustomDialogs _customDialogs;
  final CustomSessionDialogs _customSessionDialogs;
  final CustomProgressDialog _customProgressDialog;
  final AppLocalizations _appLocalizations;

  /// Constructor del controlador `SharedTripController`.
  ///
  /// Recibe las dependencias necesarias para manejar los viajes compartidos.
  SharedTripController(
    this._service,
    this._customDialogs,
    this._customSessionDialogs,
    this._customProgressDialog,
    this._appLocalizations,
  );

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

  /// Método para obtener los viajes compartidos.
  ///
  /// [driverName]: Nombre del conductor (opcional).
  /// [tripDate]: Fecha del viaje (opcional).
  /// [finalZone]: Zona final del viaje.
  ///
  /// Retorna una lista de objetos `TripSharedUser` si la operación es exitosa, de lo contrario una lista vacía.
  Future<List<TripSharedUser>> getTripSharedController(
      String? driverName, DateTime? tripDate, TripZone finalZone) async {
    List<TripSharedUser> listTripShared = [];
    try {
      _customProgressDialog.show();
      final response =
          await _service.getTripSharedService(driverName, tripDate, finalZone);
      _customProgressDialog.dissmiss();
      final responseData = json.decode(response.body);
      if (response.statusCode != 200) {
        _handleHttpError(response.statusCode, responseData["Message"]);
        return listTripShared;
      }

      final List<dynamic> userData = responseData['data'];
      for (var usersData in userData) {
        listTripShared.add(TripSharedUser.fromJson(usersData));
      }
    } catch (e) {
      _customProgressDialog.dissmiss();
      _customDialogs.errorAlert(
        title: "¡Ups!",
        description: _appLocalizations.somethingWentWrong,
      );
    }
    return listTripShared;
  }

  /// Método para iniciar un viaje compartido.
  ///
  /// [tripSharedId]: ID del viaje compartido.
  /// [timeZone]: Zona horaria.
  ///
  /// Lanza una excepción si ocurre un error durante la operación.
  Future<void> startCarpoolingTripController(
      {required String tripSharedId, required timeZone}) async {
    try {
      _customProgressDialog.show();
      final response = await _service.startCarpoolingTripService(
          tripSharedId: tripSharedId, timeZone: timeZone);
      _customProgressDialog.dissmiss();
      if (response.statusCode != 200 && response.statusCode != 201) {
        _handleHttpError(response.statusCode);
        throw Exception(
            'Error starting carpooling trip: ${response.statusCode}');
      }
      final Map<String, dynamic> responseData = json.decode(response.body);
      String id = responseData['data']['id'];
      await TravelDataPrefs().setTripId(id);
    } catch (e) {
      rethrow;
    }
  }

  /// Método para cancelar un viaje compartido.
  ///
  /// [tripSharedId]: ID del viaje compartido.
  ///
  /// Retorna `true` si la operación es exitosa, de lo contrario `false`.
  Future<bool> cancelCarpoolingTripController(
      {required String tripSharedId}) async {
    try {
      _customProgressDialog.show();
      final response = await _service.cancelCarpoolingTripService(
          tripSharedId: tripSharedId);
      _customProgressDialog.dissmiss();

      if (response.statusCode == 200 || response.statusCode == 201) {
        return true;
      } else {
        _handleHttpError(response.statusCode);
        return false;
      }
    } catch (e) {
      _customProgressDialog.dissmiss();
      _customDialogs.errorAlert(
        title: "¡Ups!",
        description: _appLocalizations.somethingWentWrong,
      );
      return false;
    }
  }

  /// Método para que un usuario cancele su solicitud de viaje compartido.
  ///
  /// Este método realiza una solicitud al backend para cancelar la solicitud de un usuario
  /// en un viaje compartido.
  ///
  /// [tripSharedId]: ID del viaje compartido.
  ///
  /// Flujo del método:
  /// 1. Muestra un diálogo de progreso mientras se realiza la solicitud.
  /// 2. Realiza la solicitud al backend utilizando `_service.userCancelRequestServiceController`.
  /// 3. Verifica el código de estado de la respuesta:
  ///    - Si no es 200 o 201, maneja el error utilizando `_handleHttpError`.
  /// 4. Si la respuesta es exitosa, retorna `true`.
  /// 5. Maneja excepciones inesperadas cerrando el diálogo de progreso y mostrando un mensaje de error.
  ///
  /// Retorna:
  /// - `true` si la operación es exitosa.
  /// - `false` si ocurre un error.
  Future<bool> userCancelRequestController(String tripSharedId) async {
    try {
      // Muestra el diálogo de progreso
      _customProgressDialog.show();

      // Realiza la solicitud al backend
      final response =
          await _service.userCancelRequestServiceController(tripSharedId);

      // Cierra el diálogo de progreso
      _customProgressDialog.dissmiss();

      // Verifica el código de estado de la respuesta
      if (response.statusCode != 200 && response.statusCode != 201) {
        _handleHttpError(response.statusCode);
        return false;
      }

      // Retorna `true` si la operación es exitosa
      return true;
    } catch (e) {
      // Maneja excepciones inesperadas
      _customProgressDialog.dissmiss();
      _customDialogs.errorAlert(
        title: "¡Ups!",
        description: _appLocalizations.somethingWentWrong,
      );
      return false;
    }
  }

  /// Método para crear una solicitud de viaje compartido.
  ///
  /// [tripSharedId]: ID del viaje compartido.
  /// [latitude]: Latitud de la ubicación actual.
  /// [longitude]: Longitud de la ubicación actual.
  /// [adress]: Dirección de la ubicación actual.
  ///
  /// Lanza una excepción si ocurre un error durante la operación.
  Future<void> createRequestTripSharedController(String tripSharedId,
      double latitude, double longitude, String adress) async {
    final tripLocation = TripSharedUser(
      tripSharedId: tripSharedId,
      currentTripLocation: TripLocation(
        latitude: latitude,
        longitude: longitude,
        adress: adress,
      ),
    );

    try {
      _customProgressDialog.show();
      final response =
          await _service.createRequestTripSharedServiceController(tripLocation);
      _customProgressDialog.dissmiss();
      if (response.statusCode == 200 || response.statusCode == 201) {
        return;
      }
      _handleHttpError(response.statusCode);
    } catch (e) {
      _customProgressDialog.dissmiss();
      _customDialogs.errorAlert(
        title: "¡Ups!",
        description: _appLocalizations.somethingWentWrong,
      );
      rethrow;
    }
  }

  /// Método para aceptar una solicitud de usuario en un viaje compartido.
  ///
  /// [tripSharedId]: ID del viaje compartido.
  /// [userId]: ID del usuario.
  ///
  /// Retorna `true` si la operación es exitosa, de lo contrario `false`.
  Future<bool> acceptUserRequestController(
      String tripSharedId, String userId) async {
    try {
      _customProgressDialog.show();
      final response = await _service.acceptuserrequestServiceController(
          tripSharedId, userId);
      _customProgressDialog.dissmiss();

      if (response.statusCode == 200 || response.statusCode == 201) {
        return true;
      } else {
        _handleHttpError(response.statusCode, response.body);
        return false;
      }
    } catch (e) {
      _customProgressDialog.dissmiss();
      _customDialogs.errorAlert(
        title: "¡Ups!",
        description: _appLocalizations.somethingWentWrong,
      );
      return false;
    }
  }

  /// Método para registrar un viaje compartido.
  ///
  /// [vehicleId]: ID del vehículo.
  /// [kilometres]: Kilómetros estimados del viaje.
  /// [tripDuration]: Duración estimada del viaje.
  /// [currentLatitude]: Latitud de la ubicación inicial.
  /// [currentLongitude]: Longitud de la ubicación inicial.
  /// [currentAddress]: Dirección inicial.
  /// [finalLatitude]: Latitud de la ubicación final.
  /// [finalLongitude]: Longitud de la ubicación final.
  /// [finalAddress]: Dirección final.
  /// [initialZone]: Zona inicial del viaje.
  /// [finalZone]: Zona final del viaje.
  /// [spaceAvailable]: Espacios disponibles en el vehículo.
  /// [scheduleDate]: Fechas programadas para el viaje.
  ///
  /// Retorna `true` si la operación es exitosa, de lo contrario `false`.
  Future<bool> registerTripSharedController(
      {required String vehicleId,
      required double kilometres,
      required int tripDuration,
      required double currentLatitude,
      required double currentLongitude,
      required String currentAddress,
      required double finalLatitude,
      required double finalLongitude,
      required String finalAddress,
      required TripZone initialZone,
      required TripZone finalZone,
      required int spaceAvailable,
      required List<DateTime> scheduleDate}) async {
    try {
      _customProgressDialog.show();
      final response = await _service.registerTripSharedService(
          vehicleId: vehicleId,
          kilometres: kilometres,
          tripDuration: tripDuration,
          currentLatitude: currentLatitude,
          currentLongitude: currentLongitude,
          currentAddress: currentAddress,
          finalLatitude: finalLatitude,
          finalLongitude: finalLongitude,
          finalAddress: finalAddress,
          initialZone: initialZone,
          finalZone: finalZone,
          spaceAvailable: spaceAvailable,
          scheduleDate: scheduleDate);
      _customProgressDialog.dissmiss();

      final Map<String, dynamic> responseData = json.decode(response.body);

      if (response.statusCode == 200 || response.statusCode == 201) {
        return true;
      } else {
        _handleHttpError(response.statusCode, responseData["Message"]);
        return false;
      }
    } catch (e) {
      _customProgressDialog.dissmiss();
      _customDialogs.errorAlert(
        title: "¡Ups!",
        description: _appLocalizations.somethingWentWrong,
      );
      return false;
    }
  }

  /// Método para rechazar la solicitud de un usuario en un viaje compartido.
  ///
  /// Este método realiza una solicitud al backend para rechazar la solicitud de un usuario
  /// en un viaje compartido.
  ///
  /// [userId]: ID del usuario cuya solicitud será rechazada.
  /// [tripSharedId]: ID del viaje compartido.
  ///
  /// Flujo del método:
  /// 1. Crea un objeto `TripSharedUser` con el `userId` y el `tripSharedId`.
  /// 2. Muestra un diálogo de progreso mientras se realiza la solicitud.
  /// 3. Realiza la solicitud al backend utilizando `_service.rejectUserRequestService`.
  /// 4. Verifica el código de estado de la respuesta:
  ///    - Si no es 200 o 201, maneja el error utilizando `_handleHttpError`.
  /// 5. Si la respuesta es exitosa, retorna `true`.
  /// 6. Maneja excepciones inesperadas cerrando el diálogo de progreso y mostrando un mensaje de error.
  ///
  /// Retorna:
  /// - `true` si la operación es exitosa.
  /// - `false` si ocurre un error.
  Future<bool> rejectUserRequestController(
      String userId, String tripSharedId) async {
    final tripLocation =
        TripSharedUser(userId: userId, tripSharedId: tripSharedId);
    try {
      // Muestra el diálogo de progreso
      _customProgressDialog.show();

      // Realiza la solicitud al backend
      final response = await _service.rejectUserRequestService(tripLocation);

      // Cierra el diálogo de progreso
      _customProgressDialog.dissmiss();

      // Verifica el código de estado de la respuesta
      if (response.statusCode == 200 || response.statusCode == 201) {
        return true;
      }

      // Maneja errores HTTP
      _handleHttpError(response.statusCode, response.body);
      return false;
    } catch (e) {
      // Maneja excepciones inesperadas
      _customProgressDialog.dissmiss();
      _customDialogs.errorAlert(
        title: "¡Ups!",
        description: _appLocalizations.somethingWentWrong,
      );
      return false;
    }
  }

  /// Método para obtener las solicitudes de usuarios para viajes compartidos.
  ///
  /// Este método realiza una solicitud al backend para obtener la lista de usuarios
  /// que han solicitado unirse a viajes compartidos.
  ///
  /// Flujo del método:
  /// 1. Realiza la solicitud al backend utilizando `_service.getTripSharedUsersApplicantsService()`.
  /// 2. Verifica el código de estado de la respuesta:
  ///    - Si no es 200 o 201, maneja el error utilizando `_handleHttpError`.
  /// 3. Si la respuesta es exitosa, procesa los datos y los convierte en una lista de objetos `TripsharedUsersApplicants`.
  /// 4. Maneja excepciones inesperadas mostrando un mensaje de error.
  ///
  /// Retorna:
  /// - Una lista de objetos `TripsharedUsersApplicants` si la operación es exitosa.
  /// - Una lista vacía si ocurre un error.
  Future<List<TripsharedUsersApplicants>>
      getTripSharedUsersApplicantsController() async {
    List<TripsharedUsersApplicants> tripsharedIfo = [];

    try {
      // Realiza la solicitud al backend
      final response = await _service.getTripSharedUsersApplicantsService();
      final Map<String, dynamic> responseData = json.decode(response.body);

      // Verifica el código de estado de la respuesta
      if (response.statusCode != 200 && response.statusCode != 201) {
        _handleHttpError(response.statusCode, responseData["Message"]);
        return tripsharedIfo;
      }

      // Procesa los datos y los convierte en objetos `TripsharedUsersApplicants`
      for (var item in responseData["data"]) {
        tripsharedIfo.add(TripsharedUsersApplicants(
            tripSharedId: item["tripSharedId"],
            userId: item["userId"],
            currentAddress: item["currentAdress"],
            finalAddress: item["finalAdress"],
            telephone: item["telephone"],
            userName: item["userName"],
            email: item["email"],
            state: item["state"],
            meetingPoint: MeetingPoints(
                latitude: item["meetingPoint"]["latitude"],
                longitude: item["meetingPoint"]["longitude"],
                adress: item["meetingPoint"]["adress"])));
      }

      return tripsharedIfo;
    } catch (e) {
      // Maneja excepciones inesperadas
      _customDialogs.errorAlert(
        title: "¡Ups!",
        description: _appLocalizations.somethingWentWrong,
      );
    }

    // Retorna una lista vacía en caso de error
    return tripsharedIfo;
  }
}
