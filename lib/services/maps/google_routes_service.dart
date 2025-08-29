import 'dart:developer';
import 'package:appimotion_plus/models/maps/google_routes_model.dart';
import 'package:appimotion_plus/utils/endpoint.dart';
import 'package:appimotion_plus/utils/globals.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:http/http.dart' as http;

/// Servicio para manejar las operaciones relacionadas con las rutas de Google Maps.
///
/// La clase `GoogleRoutesService` proporciona métodos para interactuar con la API de Google Maps
/// y obtener información sobre rutas entre dos ubicaciones.
class GoogleRoutesService {
  /// Cliente HTTP utilizado para realizar solicitudes al backend.
  final http.Client httpClient;

  /// Constructor de `GoogleRoutesService`.
  ///
  /// [httpClient]: Cliente HTTP opcional. Si no se proporciona, se utiliza un cliente por defecto.
  GoogleRoutesService({http.Client? httpClient})
      : httpClient = httpClient ?? http.Client();

  /// Método para obtener información de una ruta.
  ///
  /// Este método realiza una solicitud POST a la API de Google Maps para obtener información
  /// sobre una ruta entre dos ubicaciones específicas.
  ///
  /// [origin]: Coordenadas de origen (`LatLng`).
  /// [destination]: Coordenadas de destino (`LatLng`).
  /// [transportType]: Tipo de transporte (por ejemplo, "DRIVING", "WALKING").
  ///
  /// Flujo del método:
  /// 1. Convierte los datos de la ruta en formato JSON utilizando `googleRoutesToJson`.
  /// 2. Realiza una solicitud POST al endpoint `routesApi` con los datos en el cuerpo.
  /// 3. Incluye las claves de API y los encabezados necesarios para la solicitud.
  /// 4. Retorna la respuesta HTTP del backend.
  /// 5. Si ocurre un error, lanza una excepción con un mensaje descriptivo.
  ///
  /// Retorna:
  /// - Un objeto `http.Response` con la respuesta de la API de Google Maps.
  ///
  /// Lanza:
  /// - Una excepción si ocurre un error durante la solicitud.
  Future<http.Response> getRouteInfoService({
    required LatLng origin,
    required LatLng destination,
    required String transportType,
  }) async {
    try {
      // Convierte los datos de la ruta en formato JSON
      var jsonDatos = googleRoutesToJson(RouteJson(
          origin: origin,
          destination: destination,
          travelMode: transportType,
          languageCode: deviceLanguage!,
          units: 'METRIC'));

      // Realiza la solicitud POST a la API de Google Maps
      final response = await httpClient.post(
        Uri.parse(routesApi),
        headers: <String, String>{
          'Content-Type': 'application/json',
          'X-Goog-Api-key': googleServicesKey,
          'X-Goog-FieldMask':
              'routes.duration,routes.distanceMeters,routes.legs'
        },
        body: jsonDatos,
      );

      // Retorna la respuesta de la API
      return response;
    } catch (e) {
      // Registra el error y lanza una excepción
      log("Error en el servicio [${e.toString()}]");
      throw Exception('Error en el servicio: $e');
    }
  }
}
