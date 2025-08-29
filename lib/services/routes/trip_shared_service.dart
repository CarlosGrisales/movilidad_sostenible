import 'dart:convert';
import 'dart:developer';
import 'package:appimotion_plus/models/trips/trip_zone_model.dart';
import 'package:appimotion_plus/utils/endpoint.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:http/http.dart' as http;
import '../../controllers/preferences/user_data_prefs.dart';
import '../../models/trips/trip_shared.dart';

/// Servicio para manejar las operaciones relacionadas con los viajes compartidos.
///
/// La clase `SharedService` proporciona métodos para interactuar con el backend
/// y realizar operaciones como obtener viajes compartidos, registrar viajes, aceptar o rechazar solicitudes, etc.
class SharedService {
  /// Cliente HTTP utilizado para realizar solicitudes al backend.
  final http.Client httpClient;

  /// Constructor de `SharedService`.
  ///
  /// [httpClient]: Cliente HTTP opcional. Si no se proporciona, se utiliza un cliente por defecto.
  SharedService({http.Client? httpClient})
      : httpClient = httpClient ?? http.Client();

  /// Método para obtener viajes compartidos.
  ///
  /// [driverName]: Nombre del conductor (opcional).
  /// [tripDate]: Fecha del viaje (opcional).
  /// [finalZone]: Zona final del viaje.
  ///
  /// Retorna:
  /// - Un objeto `http.Response` con los viajes compartidos.
  ///
  /// Lanza:
  /// - Una excepción si ocurre un error durante la solicitud.
  Future<http.Response> getTripSharedService(
      String? driverName, DateTime? tripDate, TripZone finalZone) async {
    try {
      String? token = await UserDataPrefs().getUserToken();
      List<String?> zonesId = await UserDataPrefs().getZoneId();
      final response = await httpClient.get(
        Uri.parse(getTripshared).replace(queryParameters: {
          'initialCountryId': zonesId[0],
          'initialStateId': zonesId[1],
          'initialCityId': zonesId[2],
          'finalCountryId': finalZone.zoneId,
          'finalStateId': finalZone.countryState.stateId,
          'finalCityId': finalZone.countryState.city.cityId,
          'driverName': driverName,
          'tripDate': tripDate?.toIso8601String()
        }),
        headers: <String, String>{
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );
      return response;
    } catch (e) {
      log("Error al obtener viajes compartidos", error: e);
      throw Exception('Error en el servicio: $e');
    }
  }

  /// Método para crear una solicitud de viaje compartido.
  ///
  /// [trip]: Modelo que contiene los datos de la solicitud.
  ///
  /// Retorna:
  /// - Un objeto `http.Response` con la respuesta del backend.
  ///
  /// Lanza:
  /// - Una excepción si ocurre un error durante la solicitud.
  Future<http.Response> createRequestTripSharedServiceController(
      TripSharedUser trip) async {
    try {
      String? token = await UserDataPrefs().getUserToken();
      final modifiedJson = {
        'tripSharedId': trip.tripSharedId,
        'latitude': trip.currentTripLocation!.latitude,
        'longitude': trip.currentTripLocation!.longitude,
        'adress': trip.currentTripLocation!.adress,
      };

      final response = await httpClient.put(
        Uri.parse(sendRequest),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
        body: jsonEncode(modifiedJson),
      );

      return response;
    } catch (e) {
      log("Error al crear solicitud de viaje compartido", error: e);
      rethrow;
    }
  }

  /// Método para cancelar una solicitud de viaje compartido.
  ///
  /// [tripSharedId]: ID del viaje compartido.
  ///
  /// Retorna:
  /// - Un objeto `http.Response` con la respuesta del backend.
  ///
  /// Lanza:
  /// - Una excepción si ocurre un error durante la solicitud.
  Future<http.Response> userCancelRequestServiceController(
    String tripSharedId,
  ) async {
    try {
      String? token = await UserDataPrefs().getUserToken();
      final Map<String, dynamic> data = {"tripSharedId": tripSharedId};
      final body = json.encode(data);

      final response = await httpClient.put(
        Uri.parse(cancelRequest),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
        body: body,
      );
      return response;
    } catch (e) {
      log("Error al cancelar solicitud de viaje compartido", error: e);
      rethrow;
    }
  }

  /// Método para aceptar una solicitud de viaje compartido.
  ///
  /// [tripSharedId]: ID del viaje compartido.
  /// [userId]: ID del usuario que realizó la solicitud.
  ///
  /// Retorna:
  /// - Un objeto `http.Response` con la respuesta del backend.
  ///
  /// Lanza:
  /// - Una excepción si ocurre un error durante la solicitud.
  Future<http.Response> acceptuserrequestServiceController(
      String tripSharedId, String userId) async {
    try {
      String? token = await UserDataPrefs().getUserToken();
      final Map<String, dynamic> data = {
        "userId": userId,
        "tripSharedId": tripSharedId
      };
      final body = json.encode(data);

      final response = await httpClient.put(
        Uri.parse(acceptRequest),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
        body: body,
      );
      return response;
    } catch (e) {
      log("Error al aceptar solicitud de viaje compartido", error: e);
      rethrow;
    }
  }

  /// Método para registrar un viaje compartido.
  ///
  /// [vehicleId]: ID del vehículo.
  /// [kilometres]: Kilómetros del viaje.
  /// [tripDuration]: Duración del viaje en minutos.
  /// [currentLatitude]: Latitud de la ubicación actual.
  /// [currentLongitude]: Longitud de la ubicación actual.
  /// [currentAddress]: Dirección actual.
  /// [finalLatitude]: Latitud de la ubicación final.
  /// [finalLongitude]: Longitud de la ubicación final.
  /// [finalAddress]: Dirección final.
  /// [initialZone]: Zona inicial del viaje.
  /// [finalZone]: Zona final del viaje.
  /// [spaceAvailable]: Espacios disponibles en el vehículo.
  /// [scheduleDate]: Fechas programadas para el viaje.
  ///
  /// Retorna:
  /// - Un objeto `http.Response` con la respuesta del backend.
  ///
  /// Lanza:
  /// - Una excepción si ocurre un error durante la solicitud.
  Future<http.Response> registerTripSharedService({
    required String vehicleId,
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
    required List<DateTime> scheduleDate,
  }) async {
    String timeZone = await FlutterTimezone.getLocalTimezone();
    String? token = await UserDataPrefs().getUserToken();
    try {
      TripSharedDriver tripSharedDriver = TripSharedDriver(
        vehicleId: vehicleId,
        kilometres: kilometres,
        tripDuration: tripDuration,
        timeZone: timeZone,
        currentTripLocation: TripLocation(
          latitude: currentLatitude,
          longitude: currentLongitude,
          adress: currentAddress,
        ),
        finalTripLocation: TripLocation(
          latitude: finalLatitude,
          longitude: finalLongitude,
          adress: finalAddress,
        ),
        initialZone: initialZone,
        finalZone: finalZone,
        spaceAvailable: spaceAvailable,
        scheduledDates: scheduleDate,
      );

      final response = await httpClient.post(
        Uri.parse(sharedUser),
        headers: <String, String>{
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
        body: jsonEncode(tripSharedDriver.toJson()),
      );
      return response;
    } catch (e) {
      log("Error al registrar viaje compartido", error: e);
      throw Exception('Error en el servicio: $e');
    }
  }

  /// Método para iniciar un viaje de carpooling.
  ///
  /// Este método realiza una solicitud POST al endpoint correspondiente para iniciar
  /// un viaje de carpooling con el ID del viaje compartido y la zona horaria proporcionados.
  ///
  /// [tripSharedId]: ID del viaje compartido.
  /// [timeZone]: Zona horaria del usuario.
  ///
  /// Retorna:
  /// - Un objeto `http.Response` con la respuesta del backend.
  ///
  /// Lanza:
  /// - Una excepción si ocurre un error durante la solicitud.
  Future<http.Response> startCarpoolingTripService({
    required String tripSharedId,
    required String timeZone,
  }) async {
    try {
      String? token = await UserDataPrefs().getUserToken();
      var data = {
        "tripSharedId": tripSharedId,
        "timeZone": timeZone,
      };
      var jsonDatos = jsonEncode(data);

      final response = await httpClient.post(
        Uri.parse(startCarpoolingDriverTrip),
        headers: <String, String>{
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
        body: jsonDatos,
      );

      return response;
    } catch (e) {
      log("Error al iniciar viaje carro compartido", error: e);
      throw Exception('Error en el servicio: $e');
    }
  }

  /// Método para rechazar una solicitud de viaje compartido.
  ///
  /// Este método realiza una solicitud PUT al endpoint correspondiente para rechazar
  /// una solicitud de viaje compartido realizada por un usuario.
  ///
  /// [trip]: Modelo que contiene los datos de la solicitud a rechazar.
  ///
  /// Retorna:
  /// - Un objeto `http.Response` con la respuesta del backend.
  ///
  /// Lanza:
  /// - Una excepción si ocurre un error durante la solicitud.
  Future<http.Response> rejectUserRequestService(TripSharedUser trip) async {
    try {
      String? token = await UserDataPrefs().getUserToken();
      final response = await httpClient.put(
        Uri.parse(rejectRequest),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
        body: jsonEncode(trip.toJson()),
      );
      return response;
    } catch (e) {
      log("Error al rechazar solicitud de viaje compartido", error: e);
      rethrow;
    }
  }

  /// Método para cancelar un viaje de carpooling.
  ///
  /// Este método realiza una solicitud DELETE al endpoint correspondiente para cancelar
  /// un viaje de carpooling con el ID del viaje compartido proporcionado.
  ///
  /// [tripSharedId]: ID del viaje compartido a cancelar.
  ///
  /// Retorna:
  /// - Un objeto `http.Response` con la respuesta del backend.
  ///
  /// Lanza:
  /// - Una excepción si ocurre un error durante la solicitud.
  Future<http.Response> cancelCarpoolingTripService({
    required String tripSharedId,
  }) async {
    String? token = await UserDataPrefs().getUserToken();
    try {
      final response = await httpClient.delete(
        Uri.parse(cancelCarpoolingDriverTrip)
            .replace(queryParameters: {'tripSharedId': tripSharedId}),
        headers: <String, String>{
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );

      return response;
    } catch (e) {
      log("Error en el servicio al cancelar viaje", error: e);
      throw Exception('Error en el servicio: $e');
    }
  }

  /// Método para obtener todos los usuarios solicitantes de un viaje compartido.
  ///
  /// Este método realiza una solicitud GET al endpoint correspondiente para obtener
  /// la lista de usuarios que han solicitado unirse al viaje compartido.
  ///
  /// [tripSharedId]: ID del viaje compartido.
  ///
  /// Retorna:
  /// - Un objeto `http.Response` con la lista de usuarios solicitantes.
  ///
  /// Lanza:
  /// - Una excepción si ocurre un error durante la solicitud.
  Future<http.Response> getallusersapplicantsService({
    required String tripSharedId,
  }) async {
    String? token = await UserDataPrefs().getUserToken();
    try {
      final response = await httpClient.get(
        Uri.parse('$getTripSharedUsersApplicant?TripSharedId=$tripSharedId'),
        headers: <String, String>{
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );
      return response;
    } catch (e) {
      log("Error en el servicio al obtener vehículo", error: e);
      throw Exception('Error en el servicio: $e');
    }
  }

  /// Método para obtener los detalles de un viaje compartido.
  ///
  /// Este método realiza una solicitud GET al endpoint correspondiente para obtener
  /// los detalles del viaje compartido asociado al usuario autenticado.
  ///
  /// Retorna:
  /// - Un objeto `http.Response` con los detalles del viaje compartido.
  ///
  /// Lanza:
  /// - Una excepción si ocurre un error durante la solicitud.
  Future<http.Response> getTripDetailsService() async {
    String? token = await UserDataPrefs().getUserToken();
    try {
      final response = await httpClient.get(
        Uri.parse(getNotification),
        headers: <String, String>{
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );
      return response;
    } catch (e) {
      log("Error al obtener detalles del viaje", error: e);
      throw Exception('Error en el servicio: $e');
    }
  }

  /// Método para obtener todos los viajes de carpooling pendientes.
  ///
  /// Este método realiza una solicitud GET al endpoint correspondiente para obtener
  /// la lista de viajes de carpooling pendientes asociados al usuario autenticado.
  ///
  /// Retorna:
  /// - Un objeto `http.Response` con la lista de viajes pendientes.
  ///
  /// Lanza:
  /// - Una excepción si ocurre un error durante la solicitud.
  Future<http.Response> getAllTripsPendingService() async {
    String? token = await UserDataPrefs().getUserToken();
    try {
      final response = await httpClient.get(
        Uri.parse(getPendingCarpoolingTrips),
        headers: <String, String>{
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );
      return response;
    } catch (e) {
      log("Error al obtener viajes pendientes", error: e);
      throw Exception('Error en el servicio: $e');
    }
  }

  /// Método para obtener los usuarios solicitantes de viajes compartidos.
  ///
  /// Este método realiza una solicitud GET al endpoint correspondiente para obtener
  /// la lista de usuarios que han solicitado unirse a viajes compartidos del usuario autenticado.
  ///
  /// Retorna:
  /// - Un objeto `http.Response` con la lista de usuarios solicitantes.
  ///
  /// Lanza:
  /// - Una excepción si ocurre un error durante la solicitud.
  Future<http.Response> getTripSharedUsersApplicantsService() async {
    String? token = await UserDataPrefs().getUserToken();
    try {
      final response = await httpClient.get(
        Uri.parse(getTripSharedApplicants),
        headers: <String, String>{
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
      return response;
    } catch (e) {
      log("Error al obtener datos", error: e);
      throw Exception('Error en el servicio: $e');
    }
  }
}
