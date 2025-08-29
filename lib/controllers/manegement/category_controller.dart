import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../controllers.dart';

/// Proveedor de `CategoryController` utilizando Riverpod.
/// Este proveedor inyecta las dependencias necesarias para el controlador,
/// como los servicios de categorías.
final categoryControllerProvider = Provider<CategoryController>((ref) {
  return CategoryController(
    CategoryServices(),
  );
});

/// Controlador para manejar la lógica relacionada con las categorías y vehículos.
///
/// Este controlador interactúa con el servicio `CategoryServices` para realizar solicitudes
/// al backend y procesar los datos relacionados con categorías y vehículos.
class CategoryController {
  final CategoryServices _categoryService;

  /// Constructor del controlador `CategoryController`.
  ///
  /// Recibe las dependencias necesarias para manejar las categorías.
  CategoryController(
    this._categoryService,
  );

  /// Método para verificar las categorías disponibles.
  ///
  /// Este método realiza una solicitud al backend para obtener las categorías
  /// basadas en el cliente y la ubicación del usuario.
  ///
  /// [clienteId]: ID del cliente.
  /// [email]: Correo electrónico del usuario.
  /// [firstInformationModel]: Información personal del usuario.
  /// [workInformationModel]: Información laboral del usuario.
  ///
  /// Retorna una lista de objetos `CategoryClaimsModel` si la operación es exitosa.
  Future<List<CategoryClaimsModel>> categoryVerifyController({
    required String clienteId,
    required String email,
    required FirstInformationModel firstInformationModel,
    required WorkInformationModel workInformationModel,
  }) async {
    try {
      final response = await _categoryService.getCategoryService(
        clienteId: clienteId,
        idCountry: workInformationModel.zoneId,
        idState: workInformationModel.estadoId,
        idCity: workInformationModel.ciudadId,
      );

      if (response.statusCode == 200) {
        return _parseCategories(response.body);
      } else {
        log("Error ${response.statusCode}: No se pudieron obtener las categorías.");
        return [];
      }
    } catch (e) {
      log("Error al obtener las categorías: ${e.toString()}");
      return [];
    }
  }

  /// Método para verificar las categorías de reclamos.
  ///
  /// Este método realiza una solicitud al backend para obtener las categorías de reclamos.
  ///
  /// Retorna una lista de objetos `CategoryClaimsModel` si la operación es exitosa.
  Future<List<CategoryClaimsModel>> categoryVerifyClaimsController() async {
    try {
      final response = await _categoryService.getCategoryClaimsService();

      if (response.statusCode == 200) {
        return _parseCategories(response.body);
      } else {
        log("Error ${response.statusCode}: No se pudieron obtener las categorías.");
        return [];
      }
    } catch (e) {
      log("Error al obtener las categorías: ${e.toString()}");
      return [];
    }
  }

  /// Método para verificar los tipos de vehículos disponibles.
  ///
  /// Este método realiza una solicitud al backend para obtener los tipos de vehículos
  /// asociados a las categorías.
  ///
  /// Retorna una lista de objetos `VehicleTypeModel` si la operación es exitosa.
  Future<List<VehicleTypeModel>> vehicleVerifyClaimsController() async {
    try {
      final response = await _categoryService.getCategoryClaimsService();

      if (response.statusCode == 200) {
        return _parseVehicleTypes(response.body);
      } else {
        log("Error ${response.statusCode}: No se pudieron obtener los vehículos sugeridos.");
        return [];
      }
    } catch (e) {
      log("Error al obtener vehículos sugeridos: ${e.toString()}");
      return [];
    }
  }

  /// Método para obtener vehículos sugeridos basados en el origen y destino.
  ///
  /// Este método realiza una solicitud al backend para obtener vehículos sugeridos
  /// según la ubicación de origen y destino.
  ///
  /// [origin]: Coordenadas de origen.
  /// [destination]: Coordenadas de destino.
  ///
  /// Retorna una lista de objetos `VehicleSuggestedModel` si la operación es exitosa.
  Future<List<VehicleSuggestedModel>> categorySuggestedController({
    required LatLng origin,
    required LatLng destination,
  }) async {
    try {
      final response = await _categoryService.categorySuggestedService(
        origin: origin,
        destination: destination,
      );

      if (response.statusCode == 200) {
        final List<VehicleSuggestedModel> vehicles =
            (json.decode(response.body)["data"] as List)
                .map((item) => VehicleSuggestedModel.fromJson(item))
                .toList();
        return vehicles;
      } else {
        throw Exception(
            "Error ${response.statusCode}: No se pudieron obtener las sugerencias.");
      }
    } catch (e) {
      log("Error al obtener las sugerencias de vehículos: ${e.toString()}");
      throw Exception("Error: $e");
    }
  }

  // Métodos auxiliares para parsing

  /// Método auxiliar para parsear las categorías desde la respuesta del backend.
  ///
  /// [responseBody]: Cuerpo de la respuesta en formato JSON.
  ///
  /// Retorna una lista de objetos `CategoryClaimsModel`.
  List<CategoryClaimsModel> _parseCategories(String responseBody) {
    final Map<String, dynamic> responseData = json.decode(responseBody);
    return (responseData["data"] as List).map((data) {
      return CategoryClaimsModel.fromJson(data);
    }).toList();
  }

  /// Método auxiliar para parsear los tipos de vehículos desde la respuesta del backend.
  ///
  /// [responseBody]: Cuerpo de la respuesta en formato JSON.
  ///
  /// Retorna una lista de objetos `VehicleTypeModel`.
  List<VehicleTypeModel> _parseVehicleTypes(String responseBody) {
    final Map<String, dynamic> responseData = json.decode(responseBody);
    return (responseData["data"] as List)
        .expand((data) => _parseVehicleTypesFromCategory(data['vehicleTypes']))
        .toList();
  }

  /// Método auxiliar para parsear los tipos de vehículos desde una categoría.
  ///
  /// [vehicleTypesData]: Lista de datos de tipos de vehículos.
  ///
  /// Retorna una lista de objetos `VehicleTypeModel`.
  List<VehicleTypeModel> _parseVehicleTypesFromCategory(
      List<dynamic>? vehicleTypesData) {
    if (vehicleTypesData == null) return [];
    return vehicleTypesData.map((e) => VehicleTypeModel.fromJson(e)).toList();
  }
}
