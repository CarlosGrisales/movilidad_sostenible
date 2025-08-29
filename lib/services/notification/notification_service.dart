import 'dart:developer';
import 'package:appimotion_plus/controllers/preferences/user_data_prefs.dart';
import 'package:appimotion_plus/utils/endpoint.dart';
import 'package:http/http.dart' as http;

/// Servicio para manejar las operaciones relacionadas con las notificaciones.
///
/// La clase `NotificationService` proporciona métodos para interactuar con el backend
/// y realizar operaciones relacionadas con las notificaciones de los usuarios.
class NotificationService {
  /// Cliente HTTP utilizado para realizar solicitudes al backend.
  final http.Client httpClient;

  /// Constructor de `NotificationService`.
  ///
  /// [httpClient]: Cliente HTTP opcional. Si no se proporciona, se utiliza un cliente por defecto.
  NotificationService({http.Client? httpClient})
      : httpClient = httpClient ?? http.Client();

  /// Método para obtener las notificaciones de un usuario.
  ///
  /// Este método realiza una solicitud GET al endpoint correspondiente para obtener
  /// las notificaciones asociadas al usuario autenticado.
  ///
  /// Retorna:
  /// - Un objeto `http.Response` con las notificaciones del usuario.
  ///
  /// Lanza:
  /// - Una excepción si ocurre un error durante la solicitud.
  Future<http.Response> getNotificationsOfUser() async {
    String? token = await UserDataPrefs().getUserToken();
    try {
      // Realiza la solicitud GET al backend
      final response = await httpClient.get(
        Uri.parse(notificationOfUser),
        headers: <String, String>{
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      // Retorna la respuesta del backend
      return response;
    } catch (e) {
      // Registra el error y lanza una excepción
      log("Error en el servicio [${e.toString()}]");
      throw Exception('Error en el servicio: $e');
    }
  }

  /// Método para obtener el ID de un viaje compartido.
  ///
  /// Este método realiza una solicitud GET al endpoint correspondiente para obtener
  /// el ID de un viaje compartido asociado al usuario autenticado.
  ///
  /// Retorna:
  /// - Un objeto `http.Response` con el ID del viaje compartido.
  ///
  /// Lanza:
  /// - Una excepción si ocurre un error durante la solicitud.
  Future<http.Response> getTripSharedId() async {
    String? token = await UserDataPrefs().getUserToken();
    try {
      // Realiza la solicitud GET al backend
      final response = await httpClient.get(
        Uri.parse(notificationOfUser),
        headers: <String, String>{
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      // Retorna la respuesta del backend
      return response;
    } catch (e) {
      // Registra el error y lanza una excepción
      log("Error en el servicio [${e.toString()}]");
      throw Exception('Error en el servicio: $e');
    }
  }
}
