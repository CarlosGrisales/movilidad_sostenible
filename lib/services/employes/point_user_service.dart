import 'dart:developer';
import 'package:appimotion_plus/controllers/preferences/user_data_prefs.dart';
import 'package:appimotion_plus/utils/endpoint.dart';
import 'package:http/http.dart' as http;

/// Servicio para manejar las operaciones relacionadas con los puntos de usuario.
///
/// La clase `PointsService` proporciona métodos para interactuar con el backend
/// y realizar operaciones relacionadas con las campañas de puntos del usuario.
class PointsService {
  /// Cliente HTTP utilizado para realizar solicitudes al backend.
  final http.Client httpClient;

  /// Constructor de `PointsService`.
  ///
  /// [httpClient]: Cliente HTTP opcional. Si no se proporciona, se utiliza un cliente por defecto.
  PointsService({http.Client? httpClient})
      : httpClient = httpClient ?? http.Client();

  /// Método para obtener las campañas de puntos del usuario.
  ///
  /// Este método realiza una solicitud GET al endpoint correspondiente para obtener
  /// las campañas de puntos asociadas al usuario actual.
  ///
  /// Flujo del método:
  /// 1. Obtiene el token del usuario desde las preferencias locales utilizando `UserDataPrefs`.
  /// 2. Realiza una solicitud GET al endpoint `getUserCampaigns` con el token en los encabezados.
  /// 3. Retorna la respuesta HTTP del backend.
  /// 4. Si ocurre un error, lanza una excepción con un mensaje descriptivo.
  ///
  /// Retorna:
  /// - Un objeto `http.Response` con la respuesta del backend.
  ///
  /// Lanza:
  /// - Una excepción si ocurre un error durante la solicitud.
  Future<http.Response> getUserCampaignService() async {
    // Obtiene el token del usuario
    String? token = await UserDataPrefs().getUserToken();
    try {
      // Realiza la solicitud GET al backend
      final response = await httpClient
          .get(Uri.parse(getUserCampaigns), headers: <String, String>{
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      });

      // Retorna la respuesta del backend
      return response;
    } catch (e) {
      // Registra el error y lanza una excepción
      log("Error en el servicio [${e.toString()}]");
      throw Exception('Error in user campaign: $e');
    }
  }
}
