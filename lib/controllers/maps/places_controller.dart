// ignore_for_file: unused_local_variable

import 'package:appimotion_plus/controllers/controllers.dart';
import 'package:appimotion_plus/models/trips/details_place_model.dart';
import 'package:appimotion_plus/ui/widgets/dialogs/custom_progress_dialog.dart';
import 'package:appimotion_plus/ui/widgets/providers/dialgos_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';

/// Proveedor de `PlacesApiController` utilizando Riverpod.
/// Este proveedor inyecta las dependencias necesarias para el controlador,
/// como los servicios de lugares y los diálogos personalizados.
final googleRoutesControllerProvider = Provider<PlacesApiController>((ref) {
  final customProgressDialog = ref.watch(customProgressDialogProvider);

  return PlacesApiController(
    PlacesApiService(),
    customProgressDialog,
  );
});

/// Controlador para manejar la lógica relacionada con los lugares.
///
/// Este controlador interactúa con el servicio `PlacesApiService` para realizar solicitudes
/// al backend y procesar los datos relacionados con sugerencias y detalles de lugares.
class PlacesApiController {
  final PlacesApiService _googleRouteService;
  final CustomProgressDialog _customProgressDialog;

  /// Constructor del controlador `PlacesApiController`.
  ///
  /// Recibe las dependencias necesarias para manejar las sugerencias y detalles de lugares.
  PlacesApiController(
    this._googleRouteService,
    this._customProgressDialog,
  );

  /// Método para obtener sugerencias de lugares basadas en un texto de entrada.
  ///
  /// Este método realiza una solicitud al backend para obtener sugerencias de lugares
  /// utilizando la API de Google Places.
  ///
  /// [input]: Texto de entrada para buscar lugares.
  /// [contryCode]: Código del país para filtrar los resultados.
  /// [position]: Posición actual del usuario para mejorar los resultados.
  ///
  /// Flujo del método:
  /// 1. Muestra un diálogo de progreso mientras se realiza la solicitud.
  /// 2. Realiza la solicitud al backend utilizando `PlacesApiService`.
  /// 3. Procesa la respuesta del backend:
  ///    - Si la respuesta es exitosa (código 200 o 201), convierte los datos en una lista de `GooglePrediction`.
  ///    - Si no hay sugerencias, retorna una lista vacía.
  ///    - Si ocurre un error HTTP, registra un mensaje de error adecuado.
  /// 4. Maneja excepciones inesperadas cerrando el diálogo de progreso y registrando el error.
  ///
  /// Retorna una lista de objetos `GooglePrediction` si la operación es exitosa, de lo contrario una lista vacía.
  Future<List<GooglePrediction>> placeSuggestionController({
    required String input,
    required String contryCode,
    required Position position,
  }) async {
    try {
      _customProgressDialog.show();
      final response = await _googleRouteService.placeSuggestionService(
        input: input,
        contryCode: contryCode,
        position: position,
      );
      _customProgressDialog.dissmiss();

      final Map<String, dynamic> responseData = json.decode(response.body);

      if (response.statusCode == 200 || response.statusCode == 201) {
        final suggestions = responseData["suggestions"] != null
            ? responseData["suggestions"] as List
            : [];

        if (suggestions.isNotEmpty) {
          return suggestions
              .map((item) => GooglePrediction.fromJson(item["placePrediction"]))
              .toList();
        } else {
          return [];
        }
      } else {
        log('Error en autocompletePlace: ${response.body}');
        // Manejo de errores
        String message = 'Error Desconocido';

        if (response.statusCode == -1) {
          message = 'Sin conexión a Internet';
        } else if (response.statusCode == 401) {
          message = 'Error al intentar contactar con el API';
        }
      }
    } catch (e) {
      _customProgressDialog.dissmiss();
      log("Error al obtener datos suggestion[${e.toString()}]");
    }
    return [];
  }

  /// Método para obtener los detalles de un lugar específico.
  ///
  /// Este método realiza una solicitud al backend para obtener los detalles de un lugar
  /// utilizando la API de Google Places.
  ///
  /// [placeId]: ID del lugar para obtener los detalles.
  ///
  /// Flujo del método:
  /// 1. Realiza la solicitud al backend utilizando `PlacesApiService`.
  /// 2. Procesa la respuesta del backend:
  ///    - Si la respuesta es exitosa (código 200 o 201), convierte los datos en un objeto `GooglePlaceDetails`.
  ///    - Si el JSON está vacío, retorna `null`.
  ///    - Si ocurre un error HTTP, registra un mensaje de error adecuado.
  /// 3. Maneja excepciones inesperadas registrando el error.
  ///
  /// Retorna un objeto `GooglePlaceDetails` si la operación es exitosa, de lo contrario `null`.
  Future<GooglePlaceDetails?> placeDetailsController({
    required String placeId,
  }) async {
    try {
      final response = await _googleRouteService.getPlaceDetailsService(
        placeId: placeId,
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final Map<String, dynamic> responseData = json.decode(response.body);

        // Verifica si el JSON está vacío
        if (responseData.isEmpty) {
          return null;
        }
        return GooglePlaceDetails.fromJson(responseData);
      } else {
        // Manejo de errores
        String message = 'Error Desconocido';

        if (response.statusCode == -1) {
          message = 'Sin conexión a Internet';
        } else if (response.statusCode == 401) {
          message = 'Error al intentar contactar con el API';
        }
      }
    } catch (e) {
      log("Error al obtener datos[${e.toString()}]");
    }
    return null;
  }
}
