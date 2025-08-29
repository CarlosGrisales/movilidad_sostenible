/// Modelo que representa una categoría de reclamos.
///
/// Este modelo incluye información sobre la categoría de un vehículo, los tipos de vehículos
/// asociados, un ícono representativo, si es compartido y el modo de viaje.
///
/// ### Propiedades:
/// - **`categoryId`**: Identificador único de la categoría.
/// - **`vehicleCategory`**: Nombre de la categoría del vehículo.
/// - **`vehicleTypes`**: Lista de tipos de vehículos asociados a la categoría.
/// - **`urlIcon`**: URL del ícono representativo de la categoría.
/// - **`isShared`**: Indica si la categoría es compartida.
/// - **`travelMode`**: Modo de viaje asociado a la categoría.
///
/// ### Métodos:
/// - **`fromJson`**: Crea una instancia de `CategoryClaimsModel` a partir de un mapa JSON.
///
/// ### Uso:
/// Este modelo se utiliza para manejar datos relacionados con las categorías de vehículos
/// en el sistema, como la visualización o la selección de categorías.
class CategoryClaimsModel {
  final String categoryId;
  final String vehicleCategory;
  final List<VehicleTypeModel> vehicleTypes;
  final String urlIcon;
  final bool isShared;
  final String travelMode;

  CategoryClaimsModel({
    required this.categoryId,
    required this.vehicleCategory,
    required this.vehicleTypes,
    required this.urlIcon,
    required this.isShared,
    required this.travelMode,
  });

  /// Método para convertir JSON a modelo.
  factory CategoryClaimsModel.fromJson(Map<String, dynamic> json) {
    return CategoryClaimsModel(
      categoryId: json['categoryId'] ?? '',
      vehicleCategory: json['vehicleCategory'] ?? '',
      vehicleTypes: (json['vehiculeTypes'] as List<dynamic>?)
              ?.map((e) => VehicleTypeModel.fromJson(e))
              .toList() ??
          [],
      urlIcon: json['urlIcon'] ?? '',
      isShared: (json['isShared'] as bool?) ?? false,
      travelMode: json['travelMode'] ?? '',
    );
  }
}

/// Modelo que representa un tipo de vehículo asociado a una categoría.
///
/// Este modelo incluye información sobre el tipo de vehículo, como su identificador,
/// nombre, puntos de transporte y número de pasajeros.
///
/// ### Propiedades:
/// - **`vehicleTypeId`**: Identificador único del tipo de vehículo.
/// - **`transportationName`**: Nombre del tipo de transporte.
/// - **`transportationPoints`**: Puntos asociados al tipo de transporte.
/// - **`numberPassengers`**: Número de pasajeros que puede transportar.
///
/// ### Métodos:
/// - **`fromJson`**: Crea una instancia de `VehicleTypeModel` a partir de un mapa JSON.
///
/// ### Uso:
/// Este modelo se utiliza para manejar datos relacionados con los tipos de vehículos
/// en el sistema.
class VehicleTypeModel {
  final String vehicleTypeId;
  final String transportationName;
  final double transportationPoints;
  final int numberPassengers;

  VehicleTypeModel({
    required this.vehicleTypeId,
    required this.transportationName,
    required this.transportationPoints,
    required this.numberPassengers,
  });

  /// Método para convertir JSON a modelo.
  factory VehicleTypeModel.fromJson(Map<String, dynamic> json) {
    return VehicleTypeModel(
      vehicleTypeId: json['vehicleTypeId'] ?? 'sin dato',
      transportationName: json['transportationName'] ?? 'sin dato',
      transportationPoints:
          (json['transportationPoints'] as num?)?.toDouble() ?? 0.0,
      numberPassengers: json['numberPassengers'] ?? 0,
    );
  }
}

/// Modelo que representa un vehículo sugerido asociado a una categoría.
///
/// Este modelo incluye información básica sobre el vehículo sugerido, como su categoría
/// y el identificador de la categoría.
///
/// ### Propiedades:
/// - **`categoryId`**: Identificador único de la categoría.
/// - **`vehicleCategory`**: Nombre de la categoría del vehículo.
///
/// ### Métodos:
/// - **`fromJson`**: Crea una instancia de `VehicleSuggestedModel` a partir de un mapa JSON.
///
/// ### Uso:
/// Este modelo se utiliza para manejar datos relacionados con los vehículos sugeridos
/// en el sistema.
class VehicleSuggestedModel {
  final String categoryId;
  final String vehicleCategory;

  VehicleSuggestedModel({
    required this.categoryId,
    required this.vehicleCategory,
  });

  /// Método para convertir JSON a modelo.
  factory VehicleSuggestedModel.fromJson(Map<String, dynamic> json) {
    return VehicleSuggestedModel(
      categoryId: json['categoryId'] ?? "Desconocido",
      vehicleCategory: json['vehicleCategory'] ?? "Sin categoría",
    );
  }
}
