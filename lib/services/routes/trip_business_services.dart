import 'dart:developer';
import 'package:appimotion_plus/utils/endpoint.dart';
import 'package:http/http.dart' as http;
import '../../controllers/preferences/user_data_prefs.dart';

/// Servicio para manejar las operaciones relacionadas con las reservas de rutas empresariales.
///
/// La clase `BusinessService` proporciona métodos para interactuar con el backend
/// y realizar operaciones como cancelar reservas, realizar reservas y obtener información
/// sobre las reservas de usuarios y clientes.
class BusinessService {
  /// Cliente HTTP utilizado para realizar solicitudes al backend.
  final http.Client httpClient;

  /// Constructor de `BusinessService`.
  ///
  /// [httpClient]: Cliente HTTP opcional. Si no se proporciona, se utiliza un cliente por defecto.
  BusinessService({http.Client? httpClient})
      : httpClient = httpClient ?? http.Client();

  /// Método para cancelar una reserva.
  ///
  /// Este método realiza una solicitud PUT al endpoint correspondiente para cancelar
  /// una reserva específica.
  ///
  /// [reservationId]: ID de la reserva a cancelar.
  ///
  /// Retorna:
  /// - Un objeto `http.Response` con la respuesta del backend.
  ///
  /// Lanza:
  /// - Una excepción si ocurre un error durante la solicitud.
  Future<http.Response> cancelReservationServices(String reservationId) async {
    String? token = await UserDataPrefs().getUserToken();
    try {
      final response = await httpClient.put(
        Uri.parse(cancelReservationRoute)
            .replace(queryParameters: {'reservationId': reservationId}),
        headers: <String, String>{
          'Authorization': 'Bearer $token',
        },
      );
      return response;
    } catch (e) {
      log("Error en el servicio [${e.toString()}]");
      throw Exception('Error en el servicio: $e');
    }
  }

  /// Método para realizar una reserva de ruta empresarial.
  ///
  /// Este método realiza una solicitud POST al endpoint correspondiente para realizar
  /// una reserva de ruta empresarial.
  ///
  /// [reservationId]: ID de la reserva a realizar.
  ///
  /// Retorna:
  /// - Un objeto `http.Response` con la respuesta del backend.
  ///
  /// Lanza:
  /// - Una excepción si ocurre un error durante la solicitud.
  Future<http.Response> reserveBussinesRouteServices(
      String reservationId) async {
    String? token = await UserDataPrefs().getUserToken();
    try {
      final response = await httpClient.post(
        Uri.parse(reserveBussinesRoutes)
            .replace(queryParameters: {'reservationId': reservationId}),
        headers: <String, String>{
          'Authorization': 'Bearer $token',
        },
      );
      return response;
    } catch (e) {
      log("Error en el servicio [${e.toString()}]");
      throw Exception('Error en el servicio: $e');
    }
  }

  /// Método para obtener las reservas de un usuario.
  ///
  /// Este método realiza una solicitud GET al endpoint correspondiente para obtener
  /// las reservas asociadas al usuario autenticado.
  ///
  /// Retorna:
  /// - Un objeto `http.Response` con las reservas del usuario.
  ///
  /// Lanza:
  /// - Una excepción si ocurre un error durante la solicitud.
  Future<http.Response> getReservationOfUserServices() async {
    String? token = await UserDataPrefs().getUserToken();
    try {
      final response = await httpClient.get(
        Uri.parse(reservationsOfUser),
        headers: <String, String>{
          'Authorization': 'Bearer $token',
        },
      );
      return response;
    } catch (e) {
      log("Error en el servicio al obtener vehículo [${e.toString()}]");
      throw Exception('Error en el servicio: $e');
    }
  }

  /// Método para obtener las reservas de un cliente.
  ///
  /// Este método realiza una solicitud GET al endpoint correspondiente para obtener
  /// las reservas asociadas a un cliente específico, basándose en la zona del usuario.
  ///
  /// Retorna:
  /// - Un objeto `http.Response` con las reservas del cliente.
  ///
  /// Lanza:
  /// - Una excepción si ocurre un error durante la solicitud.
  Future<http.Response> getReservationsOfClientServices() async {
    String? token = await UserDataPrefs().getUserToken();
    try {
      List<String?> zonesId = await UserDataPrefs().getZoneId();
      final response = await httpClient.get(
        Uri.parse(reservationsClients).replace(queryParameters: {
          'countryId': zonesId[0],
          'stateId': zonesId[1],
          'cityId': zonesId[2],
        }),
        headers: <String, String>{
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
      return response;
    } catch (e) {
      log("Error en el servicio al obtener vehículo [${e.toString()}]");
      throw Exception('Error en el servicio: $e');
    }
  }
}
