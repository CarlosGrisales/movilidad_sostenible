import 'dart:developer';
import 'package:appimotion_plus/controllers/preferences/user_data_prefs.dart';
import 'package:appimotion_plus/utils/endpoint.dart';
import 'package:http/http.dart' as http;

/// Servicio para manejar las operaciones relacionadas con la administración de superusuarios.
///
/// La clase `SuperAdminServices` proporciona métodos para interactuar con el backend
/// y realizar operaciones como obtener géneros, prefijos telefónicos, ventanas de mantenimiento
/// y zonas geográficas.
class SuperAdminServices {
  /// Cliente HTTP utilizado para realizar solicitudes al backend.
  final http.Client httpClient;

  /// Constructor de `SuperAdminServices`.
  ///
  /// [httpClient]: Cliente HTTP opcional. Si no se proporciona, se utiliza un cliente por defecto.
  SuperAdminServices({http.Client? httpClient})
      : httpClient = httpClient ?? http.Client();

  /// Método para obtener la lista de géneros.
  ///
  /// Este método realiza una solicitud GET al endpoint correspondiente para obtener
  /// la lista de géneros disponibles.
  ///
  /// Retorna:
  /// - Un objeto `http.Response` con la lista de géneros.
  ///
  /// Lanza:
  /// - Una excepción si ocurre un error durante la solicitud.
  Future<http.Response> getGenderService() async {
    try {
      final response = await httpClient.get(
        Uri.parse(gender),
        headers: <String, String>{
          'Content-Type': 'application/json',
        },
      );
      return response;
    } catch (e) {
      log("Error en el servidor [${e.toString()}]");
      throw Exception('Error en el servidor: $e');
    }
  }

  /// Método para obtener la lista de prefijos telefónicos.
  ///
  /// Este método realiza una solicitud GET al endpoint correspondiente para obtener
  /// la lista de prefijos telefónicos disponibles.
  ///
  /// Retorna:
  /// - Un objeto `http.Response` con la lista de prefijos telefónicos.
  ///
  /// Lanza:
  /// - Una excepción si ocurre un error durante la solicitud.
  Future<http.Response> getPrefixService() async {
    try {
      final response = await httpClient.get(
        Uri.parse(telephonePrefix),
        headers: <String, String>{
          'Content-Type': 'application/json',
        },
      );
      return response;
    } catch (e) {
      log("Error en el servidor [${e.toString()}]");
      throw Exception('Error en el servidor: $e');
    }
  }

  /// Método para obtener la ventana de mantenimiento.
  ///
  /// Este método realiza una solicitud GET al endpoint correspondiente para obtener
  /// información sobre la ventana de mantenimiento más reciente.
  ///
  /// Retorna:
  /// - Un objeto `http.Response` con la información de la ventana de mantenimiento.
  ///
  /// Lanza:
  /// - Una excepción si ocurre un error durante la solicitud.
  Future<http.Response> maintenanceWindowService() async {
    try {
      final response = await httpClient.get(
        Uri.parse(versionLatest),
        headers: <String, String>{
          'Content-Type': 'application/json',
        },
      );
      return response;
    } catch (e) {
      log("Error en el servicio [${e.toString()}]");
      throw Exception('Error en el servicio: $e');
    }
  }

  /// Método para obtener las zonas geográficas.
  ///
  /// Este método realiza una solicitud GET al endpoint correspondiente para obtener
  /// las zonas geográficas basadas en el país, estado y ciudad proporcionados.
  ///
  /// [country]: Nombre del país.
  /// [state]: Nombre del estado.
  /// [city]: Nombre de la ciudad.
  ///
  /// Retorna:
  /// - Un objeto `http.Response` con las zonas geográficas.
  ///
  /// Lanza:
  /// - Una excepción si ocurre un error durante la solicitud.
  Future<http.Response> getZonesService({
    required String country,
    required String state,
    required String city,
  }) async {
    try {
      String? token = await UserDataPrefs().getUserToken();

      final response = await httpClient.get(
        Uri.parse(zones).replace(queryParameters: {
          'country': country,
          'state': state,
          'city': city
        }),
        headers: <String, String>{
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token'
        },
      );
      return response;
    } catch (e) {
      log("Error en el servicio [${e.toString()}]");
      throw Exception('Error en el servicio: $e');
    }
  }
}
