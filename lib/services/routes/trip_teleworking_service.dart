import 'dart:convert';
import 'dart:developer';
import 'package:appimotion_plus/controllers/preferences/user_data_prefs.dart';
import 'package:appimotion_plus/models/trips/trip_teletrabajo_model.dart';
import 'package:appimotion_plus/utils/endpoint.dart';
import 'package:http/http.dart' as http;

/// Servicio para manejar las operaciones relacionadas con los viajes de teletrabajo.
///
/// La clase `TeleworkingService` proporciona métodos para interactuar con el backend
/// y realizar operaciones como obtener la lista de viajes, cancelar viajes, finalizar viajes
/// y obtener puntos de teletrabajo.
class TeleworkingService {
  /// Cliente HTTP utilizado para realizar solicitudes al backend.
  final http.Client httpClient;

  /// Constructor de `TeleworkingService`.
  ///
  /// [httpClient]: Cliente HTTP opcional. Si no se proporciona, se utiliza un cliente por defecto.
  TeleworkingService({http.Client? httpClient})
      : httpClient = httpClient ?? http.Client();

  /// Método para obtener la lista de viajes de teletrabajo.
  ///
  /// Este método realiza una solicitud GET al endpoint correspondiente para obtener
  /// la lista de viajes de teletrabajo asociados al usuario autenticado.
  ///
  /// Retorna:
  /// - Un objeto `http.Response` con la lista de viajes de teletrabajo.
  ///
  /// Lanza:
  /// - Una excepción si ocurre un error durante la solicitud.
  Future<http.Response> getListTeleworkingservices() async {
    String? token = await UserDataPrefs().getUserToken();
    try {
      final response = await httpClient.get(
        Uri.parse('$tripEndpoint/user/0'),
        headers: <String, String>{
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
      return response;
    } catch (e) {
      log('Error fetching trips: $e');
      throw Exception('Error fetching trips: $e');
    }
  }

  /// Método para cancelar un viaje de teletrabajo.
  ///
  /// Este método realiza una solicitud DELETE al endpoint correspondiente para cancelar
  /// un viaje de teletrabajo con el ID proporcionado.
  ///
  /// [tripId]: ID del viaje de teletrabajo a cancelar.
  ///
  /// Retorna:
  /// - Un objeto `http.Response` con la respuesta del backend.
  ///
  /// Lanza:
  /// - Una excepción si ocurre un error durante la solicitud.
  Future<http.Response> cancelTeleworkingSevices(String tripId) async {
    String? token = await UserDataPrefs().getUserToken();
    try {
      final response = await httpClient.delete(
        Uri.parse('$canceltrip/$tripId'),
        headers: <String, String>{
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
      return response;
    } catch (e) {
      log('Error cancelling trip: $e');
      throw Exception('Error cancelling trip: $e');
    }
  }

  /// Método para finalizar un viaje de teletrabajo.
  ///
  /// Este método realiza una solicitud PUT al endpoint correspondiente para finalizar
  /// un viaje de teletrabajo con los datos proporcionados.
  ///
  /// [trip]: Modelo `TripTeletrabajoModel` que contiene los datos del viaje a finalizar.
  ///
  /// Retorna:
  /// - Un objeto `http.Response` con la respuesta del backend.
  ///
  /// Lanza:
  /// - Una excepción si ocurre un error durante la solicitud.
  Future<http.Response> finishTeleworkingServices(
    TripTeletrabajoModel trip,
  ) async {
    String? token = await UserDataPrefs().getUserToken();
    var jsonTrip = jsonEncode(trip.toJson());
    final response = await httpClient.put(
      Uri.parse(tripEndpoint), // Asegúrate de incluir el ID del viaje en la URL
      headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      },
      body: jsonTrip,
    );
    return response;
  }

  /// Método para obtener los puntos de teletrabajo.
  ///
  /// Este método realiza una solicitud GET al endpoint correspondiente para obtener
  /// los puntos de teletrabajo asociados al usuario autenticado.
  ///
  /// Retorna:
  /// - Un objeto `http.Response` con los puntos de teletrabajo.
  ///
  /// Lanza:
  /// - Una excepción si ocurre un error durante la solicitud.
  Future<http.Response> getPointsTeleworkingService() async {
    String? token = await UserDataPrefs().getUserToken();
    try {
      final response = await httpClient.get(
        Uri.parse(getPointsTeleworking),
        headers: <String, String>{
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
      return response;
    } catch (e) {
      log("Error en el servicio [${e.toString()}]");
      throw Exception('Error en el servicio: $e');
    }
  }
}
