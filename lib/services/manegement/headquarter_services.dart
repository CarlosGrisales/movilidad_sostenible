import 'dart:async';
import 'dart:developer';
import 'package:http/http.dart' as http;
import '../../controllers/preferences/user_data_prefs.dart';
import '../../utils/endpoint.dart';

/// Servicio para manejar las operaciones relacionadas con las sedes.
///
/// La clase `HeadquarterServices` proporciona métodos para interactuar con el backend
/// y realizar operaciones relacionadas con las sedes, zonas, áreas y ubicaciones favoritas.
class HeadquarterServices {
  /// Cliente HTTP utilizado para realizar solicitudes al backend.
  final http.Client httpClient;

  /// Constructor de `HeadquarterServices`.
  ///
  /// [httpClient]: Cliente HTTP opcional. Si no se proporciona, se utiliza un cliente por defecto.
  HeadquarterServices({http.Client? httpClient})
      : httpClient = httpClient ?? http.Client();

  /// Método para obtener las sedes de un cliente.
  ///
  /// Este método realiza una solicitud GET al endpoint correspondiente para obtener
  /// las sedes asociadas a un cliente específico.
  ///
  /// [clientId]: ID del cliente.
  ///
  /// Retorna:
  /// - Un objeto `http.Response` con la respuesta del backend.
  ///
  /// Lanza:
  /// - Una excepción si ocurre un error durante la solicitud.
  Future<http.Response> headquarterGetService({
    required String clientId,
  }) async {
    try {
      final response = await httpClient.get(
        Uri.parse(headquarter)
            .replace(queryParameters: {'clientId': clientId.toString()}),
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

  /// Método para obtener las zonas de una sede.
  ///
  /// Este método realiza una solicitud GET al endpoint correspondiente para obtener
  /// las zonas asociadas a una sede específica.
  ///
  /// [headquarterId]: ID de la sede.
  ///
  /// Retorna:
  /// - Un objeto `http.Response` con la respuesta del backend.
  ///
  /// Lanza:
  /// - Una excepción si ocurre un error durante la solicitud.
  Future<http.Response> headquarterZoneService({
    required String headquarterId,
  }) async {
    try {
      final response = await httpClient.get(
        Uri.parse(headquarterZone).replace(
            queryParameters: {'idHeadquarter': headquarterId.toString()}),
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

  /// Método para obtener las áreas de una sede.
  ///
  /// Este método realiza una solicitud GET al endpoint correspondiente para obtener
  /// las áreas asociadas a un cliente específico.
  ///
  /// [clientId]: ID del cliente.
  ///
  /// Retorna:
  /// - Un objeto `http.Response` con la respuesta del backend.
  ///
  /// Lanza:
  /// - Una excepción si ocurre un error durante la solicitud.
  Future<http.Response> headquarterAreaService({
    required String clientId,
  }) async {
    try {
      final response = await httpClient.get(
        Uri.parse(headquarterArea)
            .replace(queryParameters: {'clientId': clientId.toString()}),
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

  /// Método para obtener las ubicaciones favoritas de una sede.
  ///
  /// Este método realiza una solicitud GET al endpoint correspondiente para obtener
  /// las ubicaciones favoritas basadas en la zona del usuario autenticado.
  ///
  /// Retorna:
  /// - Un objeto `http.Response` con la respuesta del backend.
  ///
  /// Lanza:
  /// - Una excepción si ocurre un error durante la solicitud.
  Future<http.Response> getHeadquarterFavoriteLocations() async {
    String? token = await UserDataPrefs().getUserToken();
    List<String?> zonesId = await UserDataPrefs().getZoneId();
    try {
      final response = await httpClient.get(
        Uri.parse(getFavoriteLocation).replace(queryParameters: {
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
      log("Error en el servicio [${e.toString()}]");
      throw Exception('Error en el servicio: $e');
    }
  }
}
