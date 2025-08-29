/// Modelo que representa los detalles de un lugar de Google.
///
/// Este modelo incluye información sobre un lugar, como su identificador, dirección
/// formateada, ubicación geográfica y nombre mostrado.
///
/// ### Propiedades:
/// - **`id`**: Identificador único del lugar.
/// - **`formattedAddress`**: Dirección formateada del lugar.
/// - **`location`**: Ubicación geográfica del lugar.
/// - **`displayName`**: Nombre mostrado del lugar.
///
/// ### Métodos:
/// - **`fromJson`**: Crea una instancia de `GooglePlaceDetails` a partir de un mapa JSON.
/// - **`toJson`**: Convierte una instancia de `GooglePlaceDetails` en un mapa JSON.
class GooglePlaceDetails {
  /// Identificador único del lugar.
  final String id;

  /// Dirección formateada del lugar.
  final String formattedAddress;

  /// Ubicación geográfica del lugar.
  final GoogleLocation location;

  /// Nombre mostrado del lugar.
  final GoogleDisplayName displayName;

  /// Constructor de la clase `GooglePlaceDetails`.
  GooglePlaceDetails({
    required this.id,
    required this.formattedAddress,
    required this.location,
    required this.displayName,
  });

  /// Método para convertir JSON a modelo.
  factory GooglePlaceDetails.fromJson(Map<String, dynamic> json) {
    return GooglePlaceDetails(
      id: json["id"] ?? "",
      formattedAddress: json["formattedAddress"] ?? "",
      location: GoogleLocation.fromJson(json["location"] ?? {}),
      displayName: GoogleDisplayName.fromJson(json["displayName"] ?? {}),
    );
  }

  /// Método para convertir el modelo a JSON.
  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "formattedAddress": formattedAddress,
      "location": location.toJson(),
      "displayName": displayName.toJson(),
    };
  }
}

/// Modelo que representa la ubicación geográfica de un lugar.
///
/// ### Propiedades:
/// - **`latitude`**: Latitud de la ubicación.
/// - **`longitude`**: Longitud de la ubicación.
///
/// ### Métodos:
/// - **`fromJson`**: Crea una instancia de `GoogleLocation` a partir de un mapa JSON.
/// - **`toJson`**: Convierte una instancia de `GoogleLocation` en un mapa JSON.
class GoogleLocation {
  /// Latitud de la ubicación.
  final double latitude;

  /// Longitud de la ubicación.
  final double longitude;

  /// Constructor de la clase `GoogleLocation`.
  GoogleLocation({
    required this.latitude,
    required this.longitude,
  });

  /// Método para convertir JSON a modelo.
  factory GoogleLocation.fromJson(Map<String, dynamic> json) {
    return GoogleLocation(
      latitude: json["latitude"]?.toDouble() ?? 0.0,
      longitude: json["longitude"]?.toDouble() ?? 0.0,
    );
  }

  /// Método para convertir el modelo a JSON.
  Map<String, dynamic> toJson() {
    return {
      "latitude": latitude,
      "longitude": longitude,
    };
  }
}

/// Modelo que representa el nombre mostrado de un lugar.
///
/// ### Propiedades:
/// - **`text`**: Texto del nombre mostrado.
/// - **`languageCode`**: Código de idioma del nombre mostrado.
///
/// ### Métodos:
/// - **`fromJson`**: Crea una instancia de `GoogleDisplayName` a partir de un mapa JSON.
/// - **`toJson`**: Convierte una instancia de `GoogleDisplayName` en un mapa JSON.
class GoogleDisplayName {
  /// Texto del nombre mostrado.
  final String text;

  /// Código de idioma del nombre mostrado.
  final String languageCode;

  /// Constructor de la clase `GoogleDisplayName`.
  GoogleDisplayName({
    required this.text,
    required this.languageCode,
  });

  /// Método para convertir JSON a modelo.
  factory GoogleDisplayName.fromJson(Map<String, dynamic> json) {
    return GoogleDisplayName(
      text: json["text"] ?? "",
      languageCode: json["languageCode"] ?? "",
    );
  }

  /// Método para convertir el modelo a JSON.
  Map<String, dynamic> toJson() {
    return {
      "text": text,
      "languageCode": languageCode,
    };
  }
}
