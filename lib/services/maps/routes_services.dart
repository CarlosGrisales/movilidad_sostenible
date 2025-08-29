import 'dart:convert';
import 'dart:developer';
import 'package:appimotion_plus/controllers/preferences/user_data_prefs.dart';
import 'package:appimotion_plus/utils/endpoint.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:http/http.dart' as http;

/// Servicio para manejar las operaciones relacionadas con las rutas y emisiones.
///
/// La clase `DetailsRoutesServices` proporciona métodos para interactuar con el backend
/// y realizar operaciones como obtener detalles de rutas y calcular emisiones de carbono.
class DetailsRoutesServices {
  /// Cliente HTTP utilizado para realizar solicitudes al backend.
  final http.Client httpClient;

  /// Constructor de `DetailsRoutesServices`.
  ///
  /// [httpClient]: Cliente HTTP opcional. Si no se proporciona, se utiliza un cliente por defecto.
  DetailsRoutesServices({http.Client? httpClient})
      : httpClient = httpClient ?? http.Client();

  /// Método para obtener detalles de una ruta.
  ///
  /// Este método realiza una solicitud POST al endpoint correspondiente para obtener
  /// información detallada sobre una ruta entre dos ubicaciones específicas.
  ///
  /// [origin]: Coordenadas de origen (`LatLng`).
  /// [destination]: Coordenadas de destino (`LatLng`).
  /// [transportType]: Tipo de transporte (por ejemplo, "DRIVING", "WALKING").
  ///
  /// Retorna:
  /// - Un objeto `http.Response` con los detalles de la ruta.
  ///
  /// Lanza:
  /// - Una excepción si ocurre un error durante la solicitud.
  Future<http.Response> getDetailRouteService({
    required LatLng origin,
    required LatLng destination,
    required String transportType,
  }) async {
    String? token = await UserDataPrefs().getUserToken();
    try {
      // Cuerpo de la solicitud
      var datos = {
        "travelRequest": {
          "origin": {
            "location": {
              "latLng": {
                "latitude": origin.latitude,
                "longitude": origin.longitude
              }
            }
          },
          "destination": {
            "location": {
              "latLng": {
                "latitude": destination.latitude,
                "longitude": destination.longitude
              }
            }
          },
          "travelMode": transportType
        }
      };
      var jsonDatos = jsonEncode(datos);

      // Realiza la solicitud POST
      final response = await httpClient.post(
        Uri.parse(routes),
        headers: <String, String>{
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonDatos,
      );

      // Retorna la respuesta
      return response;
    } catch (e) {
      // Registra el error y lanza una excepción
      log("Error en el servicio [${e.toString()}]");
      throw Exception('Error en el servicio: $e');
    }
  }

  /// Método para calcular las emisiones de carbono.
  ///
  /// Este método realiza una solicitud POST al endpoint correspondiente para calcular
  /// las emisiones de carbono basadas en la distancia recorrida y el tipo de transporte.
  ///
  /// [kilometers]: Distancia recorrida en kilómetros.
  /// [transportType]: Tipo de transporte utilizado.
  ///
  /// Retorna:
  /// - Un objeto `http.Response` con los datos de las emisiones calculadas.
  ///
  /// Lanza:
  /// - Una excepción si ocurre un error durante la solicitud.
  Future<http.Response> getEmissionsService({
    required double kilometers,
    required String transportType,
  }) async {
    String? token = await UserDataPrefs().getUserToken();
    try {
      // Cuerpo de la solicitud
      var datos = {"vehicleTypeId": transportType, "kilometer": kilometers};
      var jsonDatos = jsonEncode(datos);

      // Realiza la solicitud POST
      final response = await httpClient.post(
        Uri.parse(emissions),
        headers: <String, String>{
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonDatos,
      );

      // Retorna la respuesta
      return response;
    } catch (e) {
      // Registra el error y lanza una excepción
      log("Error en el servicio [${e.toString()}]");
      throw Exception('Error en el servicio: $e');
    }
  }
}
