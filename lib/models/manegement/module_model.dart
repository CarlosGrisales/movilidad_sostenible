import 'dart:convert';

/// Convierte una cadena JSON en un objeto `ModuleModel`.
ModuleModel moduleResponseFromJson(String str) =>
    ModuleModel.fromJson(json.decode(str));

/// Convierte un objeto `ModuleModel` en una cadena JSON.
String moduleResponseToJson(ModuleModel data) => json.encode(data.toJson());

/// Modelo que representa la respuesta de un módulo en el sistema.
///
/// Este modelo incluye información sobre el estado de la respuesta, los datos
/// del módulo, un mensaje y posibles errores.
///
/// ### Propiedades:
/// - **`statusCode`**: Código de estado de la respuesta.
/// - **`isSuccess`**: Indica si la respuesta fue exitosa.
/// - **`data`**: Lista de datos de los módulos.
/// - **`message`**: Mensaje asociado a la respuesta.
/// - **`errors`**: Lista de errores asociados a la respuesta.
///
/// ### Métodos:
/// - **`fromJson`**: Crea una instancia de `ModuleModel` a partir de un mapa JSON.
/// - **`toJson`**: Convierte una instancia de `ModuleModel` en un mapa JSON.
///
/// ### Uso:
/// Este modelo se utiliza para manejar y representar las respuestas relacionadas
/// con los módulos en el sistema.
class ModuleModel {
  /// Código de estado de la respuesta.
  int statusCode;

  /// Indica si la respuesta fue exitosa.
  bool isSuccess;

  /// Lista de datos de los módulos.
  List<ModuleData> data;

  /// Mensaje asociado a la respuesta.
  String message;

  /// Lista de errores asociados a la respuesta.
  List<String> errors;

  /// Constructor de la clase `ModuleModel`.
  ModuleModel({
    required this.statusCode,
    required this.isSuccess,
    required this.data,
    required this.message,
    required this.errors,
  });

  /// Método para convertir JSON a modelo.
  factory ModuleModel.fromJson(Map<String, dynamic> json) {
    return ModuleModel(
      statusCode: json['statusCode'] ?? 0,
      isSuccess: json['isSuccess'] ?? false,
      data: (json['data'] as List<dynamic>?)
              ?.map((item) => ModuleData.fromJson(item))
              .toList() ??
          [],
      message: json['message'] ?? '',
      errors: (json['errors'] as List<dynamic>?)
              ?.map((item) => item.toString())
              .toList() ??
          [],
    );
  }

  /// Método para convertir el modelo a JSON.
  Map<String, dynamic> toJson() => {
        "statusCode": statusCode,
        "isSuccess": isSuccess,
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
        "message": message,
        "errors": List<dynamic>.from(errors.map((x) => x)),
      };
}

/// Modelo que representa los datos de un módulo.
///
/// Este modelo incluye información sobre el nombre, código y estado del módulo.
///
/// ### Propiedades:
/// - **`moduleName`**: Nombre del módulo.
/// - **`moduleCode`**: Código único del módulo.
/// - **`isActive`**: Indica si el módulo está activo.
///
/// ### Métodos:
/// - **`fromJson`**: Crea una instancia de `ModuleData` a partir de un mapa JSON.
/// - **`toJson`**: Convierte una instancia de `ModuleData` en un mapa JSON.
///
/// ### Uso:
/// Este modelo se utiliza para manejar y representar los datos individuales
/// de un módulo en el sistema.
class ModuleData {
  /// Nombre del módulo.
  String moduleName;

  /// Código único del módulo.
  int moduleCode;

  /// Indica si el módulo está activo.
  bool isActive;

  /// Constructor de la clase `ModuleData`.
  ModuleData({
    required this.moduleName,
    required this.moduleCode,
    required this.isActive,
  });

  /// Método para convertir JSON a modelo.
  factory ModuleData.fromJson(Map<String, dynamic> json) {
    return ModuleData(
      moduleName: json['moduleName'] ?? '',
      moduleCode: json['moduleCode'] ?? 0,
      isActive: json['isActive'] ?? false,
    );
  }

  /// Método para convertir el modelo a JSON.
  Map<String, dynamic> toJson() => {
        "moduleName": moduleName,
        "moduleCode": moduleCode,
        "isActive": isActive,
      };
}
