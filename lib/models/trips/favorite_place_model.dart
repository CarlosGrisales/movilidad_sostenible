/// Modelo que representa un lugar favorito.
///
/// Este modelo incluye información sobre un lugar favorito, como su identificador,
/// coordenadas geográficas, dirección y nombre del lugar.
///
/// ### Propiedades:
/// - **`id`**: Identificador único del lugar (opcional).
/// - **`latitude`**: Latitud del lugar.
/// - **`longitude`**: Longitud del lugar.
/// - **`addressDestination`**: Dirección del lugar.
/// - **`namePlace`**: Nombre del lugar.
///
/// ### Métodos:
/// - **`fromJson`**: Crea una instancia de `FavoritePlaceModel` a partir de un mapa JSON.
/// - **`toJson`**: Convierte una instancia de `FavoritePlaceModel` en un mapa JSON.
/// - **`copyWith`**: Crea una copia de la instancia con valores actualizados.
class FavoritePlaceModel {
  /// Identificador único del lugar (opcional).
  final String? id;

  /// Latitud del lugar.
  final double latitude;

  /// Longitud del lugar.
  final double longitude;

  /// Dirección del lugar.
  final String addressDestination;

  /// Nombre del lugar.
  final String namePlace;

  /// Constructor de la clase `FavoritePlaceModel`.
  FavoritePlaceModel({
    this.id,
    required this.latitude,
    required this.longitude,
    required this.addressDestination,
    required this.namePlace,
  });

  /// Método para convertir JSON a modelo.
  factory FavoritePlaceModel.fromJson(Map<String, dynamic> json) {
    return FavoritePlaceModel(
      id: json["id"] ?? json["headquartersId"],
      latitude: (json["latitude"] as num).toDouble(),
      longitude: (json["longitude"] as num).toDouble(),
      addressDestination: json["addressDestination"] ?? json["address"],
      namePlace: json["namePlace"] ?? json["headquartersName"],
    );
  }

  /// Método para convertir el modelo a JSON.
  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "latitude": latitude,
      "longitude": longitude,
      "addressDestination": addressDestination,
      "namePlace": namePlace,
    };
  }

  /// Método para crear una copia de la instancia con valores actualizados.
  FavoritePlaceModel copyWith({
    String? id,
    double? latitude,
    double? longitude,
    String? addressDestination,
    String? namePlace,
  }) {
    return FavoritePlaceModel(
      id: id ?? this.id,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      addressDestination: addressDestination ?? this.addressDestination,
      namePlace: namePlace ?? this.namePlace,
    );
  }
}
