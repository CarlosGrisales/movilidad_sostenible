import 'dart:convert';
import 'dart:developer';
import 'package:appimotion_plus/utils/endpoint.dart';
import 'package:appimotion_plus/utils/globals.dart';
import 'package:http/http.dart' as http;
import 'package:geolocator/geolocator.dart';

/// Servicio para manejar las operaciones relacionadas con los lugares.
///
/// La clase `PlacesApiService` proporciona métodos para interactuar con la API de Google Places
/// y realizar operaciones como sugerencias de lugares y obtención de detalles de un lugar.
class PlacesApiService {
  /// Cliente HTTP utilizado para realizar solicitudes al backend.
  final http.Client httpClient;

  /// Constructor de `PlacesApiService`.
  ///
  /// [httpClient]: Cliente HTTP opcional. Si no se proporciona, se utiliza un cliente por defecto.
  PlacesApiService({http.Client? httpClient})
      : httpClient = httpClient ?? http.Client();

  /// Método para obtener sugerencias de lugares.
  ///
  /// Este método realiza una solicitud POST a la API de Google Places para obtener
  /// sugerencias de lugares basadas en un texto de entrada, un código de país y una ubicación.
  ///
  /// [input]: Texto de entrada para buscar sugerencias.
  /// [contryCode]: Código del país para filtrar las sugerencias.
  /// [position]: Ubicación actual del usuario (`Position`).
  ///
  /// Retorna:
  /// - Un objeto `http.Response` con las sugerencias de lugares.
  ///
  /// Lanza:
  /// - Una excepción si ocurre un error durante la solicitud.
  Future<http.Response> placeSuggestionService({
    required String input,
    required String contryCode,
    required Position position,
  }) async {
    String apiKey = googleServicesKey;

    try {
      // Cuerpo de la solicitud
      final body = {
        "input": input,
        "regionCode": contryCode,
        "locationBias": {
          "circle": {
            "center": {
              "latitude": position.latitude,
              "longitude": position.longitude,
            },
            "radius": 8000.0
          }
        }
      };

      // Encabezados de la solicitud
      final headers = {
        'Content-Type': 'application/json',
        'X-Goog-Api-Key': apiKey,
        'X-Goog-FieldMask':
            'suggestions.placePrediction.placeId,suggestions.placePrediction.text,suggestions.placePrediction.structuredFormat.mainText,suggestions.placePrediction.structuredFormat.secondaryText,suggestions.placePrediction.types'
      };

      // Realiza la solicitud POST
      final response = await httpClient.post(
        Uri.parse(suggestion),
        headers: headers,
        body: jsonEncode(body),
      );

      // Retorna la respuesta
      return response;
    } catch (e) {
      // Registra el error y lanza una excepción
      log("Error en el servicio [${e.toString()}]");
      throw Exception('Error en el servicio: $e');
    }
  }

  /// Método para obtener detalles de un lugar.
  ///
  /// Este método realiza una solicitud GET a la API de Google Places para obtener
  /// detalles de un lugar específico utilizando su `placeId`.
  ///
  /// [placeId]: ID del lugar para obtener los detalles.
  ///
  /// Retorna:
  /// - Un objeto `http.Response` con los detalles del lugar.
  ///
  /// Lanza:
  /// - Una excepción si ocurre un error durante la solicitud.
  Future<http.Response> getPlaceDetailsService({
    required String placeId,
  }) async {
    try {
      // Construye la URI para la solicitud
      final uri = Uri.parse('https://places.googleapis.com/v1/places/$placeId');

      // Realiza la solicitud GET
      final response = await httpClient.get(
        uri,
        headers: <String, String>{
          'Content-Type': 'application/json',
          'X-Goog-Api-Key': googleServicesKey,
          'X-Goog-FieldMask': 'id,displayName,formattedAddress,location',
        },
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
