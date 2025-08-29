import 'dart:developer';
import 'package:appimotion_plus/controllers/preferences/user_data_prefs.dart';
import 'package:appimotion_plus/utils/endpoint.dart';
import 'package:http/http.dart' as http;

/// Servicio para manejar las operaciones relacionadas con los módulos.
///
/// La clase `ModuleServices` proporciona métodos para interactuar con el backend
/// y obtener información sobre los módulos disponibles en la aplicación.
class ModuleServices {
  /// Cliente HTTP utilizado para realizar solicitudes al backend.
  final http.Client httpClient;

  /// Constructor de `ModuleServices`.
  ///
  /// [httpClient]: Cliente HTTP opcional. Si no se proporciona, se utiliza un cliente por defecto.
  ModuleServices({http.Client? httpClient})
      : httpClient = httpClient ?? http.Client();

  /// Método para obtener información de los módulos.
  ///
  /// Este método realiza una solicitud GET al endpoint correspondiente para obtener
  /// información sobre los módulos disponibles.
  ///
  /// Flujo del método:
  /// 1. Obtiene el token del usuario desde las preferencias locales utilizando `UserDataPrefs`.
  /// 2. Realiza una solicitud GET al endpoint `module` con el token en los encabezados.
  /// 3. Retorna la respuesta HTTP del backend.
  /// 4. Si ocurre un error, lanza una excepción con un mensaje descriptivo.
  ///
  /// Retorna:
  /// - Un objeto `http.Response` con la respuesta del backend.
  ///
  /// Lanza:
  /// - Una excepción si ocurre un error durante la solicitud.
  Future<http.Response> getmoduleInformationService() async {
    // Obtiene el token del usuario
    String? token = await UserDataPrefs().getUserToken();
    try {
      // Realiza la solicitud GET al backend
      final response = await httpClient.get(
        Uri.parse(module),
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
