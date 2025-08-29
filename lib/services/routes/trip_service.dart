import 'dart:convert';
import 'dart:developer';
import 'package:appimotion_plus/controllers/preferences/user_data_prefs.dart';
import 'package:appimotion_plus/models/trips/trip.dart';
import 'package:appimotion_plus/utils/endpoint.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:http/http.dart' as http;
import '../../controllers/preferences/travel_data_prefs.dart';
import '../../models/trips/end_trip_model.dart';

/// Servicio para manejar las operaciones relacionadas con los viajes.
///
/// La clase `TripService` proporciona métodos para interactuar con el backend
/// y realizar operaciones como crear viajes, finalizar viajes, obtener el historial
/// de viajes y consultar lugares recientes.
class TripService {
  /// Cliente HTTP utilizado para realizar solicitudes al backend.
  final http.Client httpClient;

  /// Constructor de `TripService`.
  ///
  /// [httpClient]: Cliente HTTP opcional. Si no se proporciona, se utiliza un cliente por defecto.
  TripService({http.Client? httpClient})
      : httpClient = httpClient ?? http.Client();

  /// Método para crear un viaje.
  ///
  /// Este método realiza una solicitud POST al endpoint correspondiente para crear un nuevo viaje.
  ///
  /// [trip]: Modelo que contiene los datos del viaje a crear.
  ///
  /// Retorna:
  /// - Un objeto `http.Response` con la respuesta del backend.
  ///
  /// Lanza:
  /// - Una excepción si ocurre un error durante la solicitud.
  Future<http.Response> createTripService(CreateTripModel trip) async {
    try {
      String? token = await UserDataPrefs().getUserToken();
      var jsonTrip = json.encode(trip.toJson());

      final response = await httpClient.post(
        Uri.parse(tripEndpoint),
        headers: <String, String>{
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token'
        },
        body: jsonTrip,
      );
      return response;
    } catch (e) {
      log("Error en el servicio: $e");
      throw Exception('Error en el servicio: $e');
    }
  }

  /// Método para finalizar un viaje.
  ///
  /// Este método realiza una solicitud PUT al endpoint correspondiente para finalizar un viaje.
  ///
  /// [endTripData]: Modelo que contiene los datos necesarios para finalizar el viaje.
  ///
  /// Retorna:
  /// - Un objeto `http.Response` con la respuesta del backend.
  ///
  /// Lanza:
  /// - Una excepción si ocurre un error durante la solicitud.
  Future<http.Response> finishTripService({
    required EndTrip endTripData,
  }) async {
    try {
      String timeZone = await FlutterTimezone.getLocalTimezone();
      String? token = await UserDataPrefs().getUserToken();
      String? tripId = await TravelDataPrefs().getTripId();

      var jsonDatos = endTripToJson(EndTrip(
          tripId: tripId!,
          type: endTripData.type,
          tripSharedId: endTripData.tripSharedId,
          points: endTripData.points,
          kilometres: endTripData.kilometres,
          dataTracking: endTripData.dataTracking,
          timeZone: timeZone));

      final response = await httpClient.put(
        Uri.parse(tripEndpoint),
        headers: <String, String>{
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonDatos,
      );
      return response;
    } catch (e) {
      log("Error en el servicio [${e.toString()}]");
      throw Exception('Error en el servicio: $e');
    }
  }

  /// Método para obtener el historial de viajes.
  ///
  /// Este método realiza una solicitud GET al endpoint correspondiente para obtener
  /// el historial de viajes del usuario autenticado.
  ///
  /// Retorna:
  /// - Un objeto `http.Response` con el historial de viajes.
  ///
  /// Lanza:
  /// - Una excepción si ocurre un error durante la solicitud.
  Future<http.Response> tripHistoryService() async {
    String? token = await UserDataPrefs().getUserToken();
    try {
      final response = await httpClient.get(
        Uri.parse(tripHistory),
        headers: <String, String>{
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );
      return response;
    } catch (e) {
      log("Error en el servicio al obtener viaje [${e.toString()}]");
      throw Exception('Error en el servicio: $e');
    }
  }

  /// Método para obtener los lugares recientes.
  ///
  /// Este método realiza una solicitud GET al endpoint correspondiente para obtener
  /// los lugares recientes visitados por el usuario.
  ///
  /// [amount]: Cantidad de lugares recientes a obtener.
  ///
  /// Retorna:
  /// - Un objeto `http.Response` con los lugares recientes.
  ///
  /// Lanza:
  /// - Una excepción si ocurre un error durante la solicitud.
  Future<http.Response> recentPlacesService(int amount) async {
    String? token = await UserDataPrefs().getUserToken();
    try {
      final response = await httpClient
          .get(Uri.parse('$lastesttrip/$amount'), headers: <String, String>{
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      });
      return response;
    } catch (e) {
      log("Error en el servicio al obtener vehículo [${e.toString()}]");
      throw Exception('Error en el servicio: $e');
    }
  }

  /// Método para obtener el último viaje.
  ///
  /// Este método realiza una solicitud GET al endpoint correspondiente para obtener
  /// los datos del último viaje realizado por el usuario.
  ///
  /// Retorna:
  /// - Un objeto `http.Response` con los datos del último viaje.
  ///
  /// Lanza:
  /// - Una excepción si ocurre un error durante la solicitud.
  Future<http.Response> lastTripService() async {
    try {
      String? token = await UserDataPrefs().getUserToken();
      final response = await httpClient.get(
        Uri.parse(tripEndpoint),
        headers: <String, String>{
          'Content-Type': 'application/json',
          'Authorization': 'Bearer  $token',
        },
      );
      return response;
    } catch (e) {
      log("Error en el servicio [${e.toString()}]");
      throw Exception('Error en el servicio: $e');
    }
  }
}
