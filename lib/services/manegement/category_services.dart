import 'dart:convert';
import 'dart:developer';
import 'package:appimotion_plus/controllers/preferences/user_data_prefs.dart';
import 'package:http/http.dart' as http;
import '../../utils/endpoint.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

/// Servicio para manejar las operaciones relacionadas con las categorías.
///
/// La clase `CategoryServices` proporciona métodos para interactuar con el backend
/// y realizar operaciones relacionadas con las categorías de transporte, reclamos y sugerencias.
class CategoryServices {
  /// Cliente HTTP utilizado para realizar solicitudes al backend.
  final http.Client httpClient;

  /// Constructor de `CategoryServices`.
  ///
  /// [httpClient]: Cliente HTTP opcional. Si no se proporciona, se utiliza un cliente por defecto.
  CategoryServices({http.Client? httpClient})
      : httpClient = httpClient ?? http.Client();

  /// Método para obtener las categorías de transporte.
  ///
  /// Este método realiza una solicitud GET al endpoint correspondiente para obtener
  /// las categorías de transporte disponibles según los parámetros proporcionados.
  ///
  /// [clienteId]: ID del cliente de transporte.
  /// [idCountry]: ID del país.
  /// [idState]: ID del estado.
  /// [idCity]: ID de la ciudad.
  ///
  /// Retorna:
  /// - Un objeto `http.Response` con la respuesta del backend.
  ///
  /// Lanza:
  /// - Una excepción si ocurre un error durante la solicitud.
  Future<http.Response> getCategoryService({
    required String clienteId,
    required String idCountry,
    required String idState,
    required String idCity,
  }) async {
    try {
      final response = await httpClient.get(
        Uri.parse('$categoryCall'
            "/"
            '?IdClientTransportation=$clienteId&IdCountry=$idCountry&IdState=$idState&IdCity=$idCity'),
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

  /// Método para obtener las categorías de reclamos.
  ///
  /// Este método realiza una solicitud GET al endpoint correspondiente para obtener
  /// las categorías de reclamos disponibles. Implementa un mecanismo de reintento
  /// en caso de errores 502 o 504.
  ///
  /// Retorna:
  /// - Un objeto `http.Response` con la respuesta del backend.
  ///
  /// Lanza:
  /// - Una excepción si ocurre un error persistente tras varios intentos.
  Future<http.Response> getCategoryClaimsService() async {
    const int maxRetries = 3;
    int retryCount = 0;
    String? token = await UserDataPrefs().getUserToken();

    while (retryCount < maxRetries) {
      try {
        final response = await httpClient.get(
          Uri.parse(categoryCallClaims),
          headers: <String, String>{
            'Content-Type': 'application/json',
            'Authorization': 'Bearer $token',
          },
        );

        if (response.statusCode != 502 && response.statusCode != 504) {
          return response;
        }
        throw 'Error 502 o 504: Reintentando...';
      } catch (e) {
        log("Intento ${retryCount + 1}: Excepción: $e");
        await Future.delayed(const Duration(seconds: 2));
      }

      retryCount++;
      await Future.delayed(const Duration(seconds: 2));
    }

    throw Exception('Error persistente tras $maxRetries intentos.');
  }

  /// Método para obtener categorías sugeridas basadas en la ubicación.
  ///
  /// Este método realiza una solicitud POST al endpoint correspondiente para obtener
  /// categorías sugeridas según las coordenadas de origen y destino proporcionadas.
  /// Implementa un mecanismo de reintento en caso de errores 502 o 504.
  ///
  /// [origin]: Coordenadas de origen (`LatLng`).
  /// [destination]: Coordenadas de destino (`LatLng`).
  ///
  /// Retorna:
  /// - Un objeto `http.Response` con la respuesta del backend.
  ///
  /// Lanza:
  /// - Una excepción si ocurre un error persistente tras varios intentos.
  Future<http.Response> categorySuggestedService({
    required LatLng origin,
    required LatLng destination,
  }) async {
    const int maxRetries = 3; // Número máximo de intentos
    int retryCount = 0;
    String? token = await UserDataPrefs().getUserToken();
    while (retryCount < maxRetries) {
      try {
        var datos = {
          "location": {
            "origin": {
              "latitude": origin.latitude,
              "longitude": origin.longitude
            },
            "destination": {
              "latitude": destination.latitude,
              "longitude": destination.longitude
            }
          },
        };
        var jsonDatos = jsonEncode(datos);

        final response = await httpClient.post(
          Uri.parse(categorySuggested),
          headers: <String, String>{
            'Content-Type': 'application/json',
            'Authorization': 'Bearer $token',
          },
          body: jsonDatos,
        );

        if (response.statusCode != 502 || response.statusCode != 504) {
          return response;
        }
        throw 'Error 502 o 504: Reintentando...';
      } catch (e) {
        retryCount++;
        await Future.delayed(const Duration(seconds: 2));
      }
    }

    throw Exception(
        "El servicio falló después de $maxRetries intentos al obtener vehículos sugeridos");
  }
}
