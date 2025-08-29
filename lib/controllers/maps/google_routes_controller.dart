import 'package:appimotion_plus/controllers/controllers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Proveedor de `GoogleRoutesController` utilizando Riverpod.
/// Este proveedor inyecta las dependencias necesarias para el controlador,
/// como los servicios de rutas de Google.
final googleRoutesControllerProvider = Provider<GoogleRoutesController>((ref) {
  return GoogleRoutesController(
    GoogleRoutesService(),
  );
});

/// Controlador para manejar la lógica relacionada con las rutas de Google Maps.
///
/// Este controlador interactúa con el servicio `GoogleRoutesService` para realizar solicitudes
/// al backend y procesar los datos relacionados con las rutas.
class GoogleRoutesController {
  final GoogleRoutesService _googleRouteService;

  /// Constructor del controlador `GoogleRoutesController`.
  ///
  /// Recibe las dependencias necesarias para manejar las rutas.
  GoogleRoutesController(
    this._googleRouteService,
  );

  /// Método para obtener información de una ruta entre un origen y un destino.
  ///
  /// Este método realiza una solicitud al backend para obtener información de la ruta
  /// utilizando Google Maps Directions API.
  ///
  /// [origin]: Coordenadas del punto de origen.
  /// [destination]: Coordenadas del punto de destino.
  /// [transportType]: Tipo de transporte (por ejemplo, "DRIVE", "WALK").
  /// [startIndex]: Índice inicial para probar modos de transporte alternativos.
  ///
  /// Flujo del método:
  /// 1. Realiza la solicitud al backend utilizando `GoogleRoutesService`.
  /// 2. Procesa la respuesta del backend:
  ///    - Si la respuesta es exitosa (código 200 o 201), convierte los datos en un objeto `GoogleRoutes`.
  ///    - Si la respuesta está vacía o es un JSON vacío, intenta con modos de transporte alternativos.
  ///    - Si ocurre un error HTTP, registra un mensaje de error adecuado.
  /// 3. Maneja excepciones inesperadas registrando el error.
  ///
  /// Retorna un objeto `GoogleRoutes` si la operación es exitosa, de lo contrario `null`.
  Future<GoogleRoutes?> getRouteInfoController({
    required LatLng origin,
    required LatLng destination,
    required String transportType,
    int startIndex = 0,
  }) async {
    try {
      // Realiza la solicitud al backend
      final response = await _googleRouteService.getRouteInfoService(
        origin: origin,
        destination: destination,
        transportType: transportType,
      );

      // Procesa la respuesta del backend
      if (response.statusCode == 200 || response.statusCode == 201) {
        final responseBody = response.body.trim();

        // Verifica si la respuesta está vacía o es un JSON vacío "{}"
        if (responseBody.isEmpty || responseBody == "{}") {
          log("Respuesta vacía, intentando con otro modo de transporte...");

          // Lista de modos de transporte alternativos
          List<String> transportModes = [
            "TWO_WHEELER",
            "DRIVE",
            "TRANSIT",
            "WALK",
            "BICYCLE"
          ];

          for (int i = startIndex; i < transportModes.length; i++) {
            String newMode = transportModes[i];

            if (newMode == transportType) continue;

            log("Intentando con transporte: $newMode");

            return await getRouteInfoController(
              origin: origin,
              destination: destination,
              transportType: newMode,
              startIndex: i + 1,
            );
          }

          log("No se encontraron rutas válidas.");
          return null;
        }

        return googleRoutesFromJson(responseBody);
      } else {
        // Manejo de errores HTTP
        String message = 'Error Desconocido';
        if (response.statusCode == -1) {
          message = 'Sin conexión a Internet';
        } else if ([400, 401, 404].contains(response.statusCode)) {
          message = 'Tus credenciales no coinciden.';
        }
        log(message);
      }
    } catch (e) {
      // Manejo de excepciones inesperadas
      log("Error al obtener ruta: ${e.toString()}");
    }
    return null;
  }
}
