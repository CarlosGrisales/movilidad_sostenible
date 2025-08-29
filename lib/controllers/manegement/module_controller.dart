import 'package:appimotion_plus/controllers/controllers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Proveedor de `ModuleController` utilizando Riverpod.
/// Este proveedor inyecta las dependencias necesarias para el controlador,
/// como los servicios de módulos.
final moduleControllerProvider = Provider<ModuleController>((ref) {
  return ModuleController(
    ModuleServices(),
  );
});

/// Controlador para manejar la lógica relacionada con los módulos.
///
/// Este controlador interactúa con el servicio `ModuleServices` para realizar solicitudes
/// al backend y procesar los datos relacionados con los módulos.
class ModuleController {
  final ModuleServices _moduleService;

  /// Constructor del controlador `ModuleController`.
  ///
  /// Recibe las dependencias necesarias para manejar los módulos.
  ModuleController(
    this._moduleService,
  );

  /// Método para obtener la información del módulo.
  ///
  /// Este método realiza una solicitud al backend para obtener la información del módulo.
  ///
  /// Flujo del método:
  /// 1. Realiza la solicitud al backend utilizando `ModuleServices`.
  /// 2. Procesa la respuesta del backend:
  ///    - Si la respuesta es exitosa (código 200 o 201), convierte los datos en un objeto `ModuleModel`.
  ///    - Si ocurre un error, lanza una excepción con un mensaje adecuado.
  /// 3. Maneja excepciones inesperadas registrando el error.
  ///
  /// Retorna un objeto `ModuleModel` si la operación es exitosa, de lo contrario `null`.
  Future<ModuleModel?> getModuleController() async {
    try {
      // Realiza la solicitud al backend
      final response = await _moduleService.getmoduleInformationService();

      // Procesa la respuesta del backend
      if (response.statusCode == 200 || response.statusCode == 201) {
        return moduleResponseFromJson(response.body);
      } else {
        // Manejo de errores
        String message = 'Error Desconocido';
        if (response.statusCode == -1) {
          message = 'Sin conexión a Internet';
        } else if (response.statusCode == 401 ||
            response.statusCode == 400 ||
            response.statusCode == 404) {
          message = 'Tus credenciales no coinciden.';
        }
        throw Exception(message);
      }
    } catch (e) {
      // Manejo de excepciones inesperadas
      log("Error al obtener el módulo: ${e.toString()}");
    }
    return null;
  }
}
