import 'dart:convert';

/// Convierte una cadena JSON en un objeto `PlaceDetails`.
PlaceDetails placeDetailsFromJson(String str) =>
    PlaceDetails.fromJson(json.decode(str));

/// Convierte un objeto `PlaceDetails` en una cadena JSON.
String placeDetailsToJson(PlaceDetails data) => json.encode(data.toJson());

/// Modelo que representa los detalles de un lugar obtenido de la API de Google Places.
///
/// Este modelo incluye información sobre la dirección, geometría, nombre y otros
/// detalles relevantes del lugar.
///
/// ### Propiedades:
/// - **`result`**: Detalles del lugar.
/// - **`status`**: Estado de la respuesta.
///
/// ### Métodos:
/// - **`fromJson`**: Crea una instancia de `PlaceDetails` a partir de un mapa JSON.
/// - **`toJson`**: Convierte una instancia de `PlaceDetails` en un mapa JSON.
///
/// ### Uso:
/// Este modelo se utiliza para manejar y representar los detalles de un lugar
/// obtenido de la API de Google Places.
class PlaceDetails {
  /// Detalles del lugar.
  Result result;

  /// Estado de la respuesta.
  String status;

  /// Constructor de la clase `PlaceDetails`.
  PlaceDetails({
    required this.result,
    required this.status,
  });

  /// Método para convertir JSON a modelo.
  factory PlaceDetails.fromJson(Map<String, dynamic> json) => PlaceDetails(
        result: Result.fromJson(json["result"]),
        status: json["status"],
      );

  /// Método para convertir el modelo a JSON.
  Map<String, dynamic> toJson() => {
        "result": result.toJson(),
        "status": status,
      };
}

/// Modelo que representa los detalles de un lugar.
///
/// ### Propiedades:
/// - **`formattedAddress`**: Dirección formateada del lugar.
/// - **`geometry`**: Geometría del lugar.
/// - **`name`**: Nombre del lugar.
/// - **`placeId`**: Identificador único del lugar.
///
/// ### Métodos:
/// - **`fromJson`**: Crea una instancia de `Result` a partir de un mapa JSON.
/// - **`toJson`**: Convierte una instancia de `Result` en un mapa JSON.
class Result {
  /// Dirección formateada del lugar.
  String formattedAddress;

  /// Geometría del lugar.
  Geometry geometry;

  /// Nombre del lugar.
  String name;

  /// Identificador único del lugar.
  String placeId;

  /// Constructor de la clase `Result`.
  Result({
    required this.formattedAddress,
    required this.geometry,
    required this.name,
    required this.placeId,
  });

  /// Método para convertir JSON a modelo.
  factory Result.fromJson(Map<String, dynamic> json) => Result(
        formattedAddress: json["formatted_address"],
        geometry: Geometry.fromJson(json["geometry"]),
        name: json["name"],
        placeId: json["place_id"],
      );

  /// Método para convertir el modelo a JSON.
  Map<String, dynamic> toJson() => {
        "formatted_address": formattedAddress,
        "geometry": geometry.toJson(),
        "name": name,
        "place_id": placeId,
      };
}

/// Modelo que representa la geometría de un lugar.
///
/// ### Propiedades:
/// - **`location`**: Ubicación del lugar.
///
/// ### Métodos:
/// - **`fromJson`**: Crea una instancia de `Geometry` a partir de un mapa JSON.
/// - **`toJson`**: Convierte una instancia de `Geometry` en un mapa JSON.
class Geometry {
  /// Ubicación del lugar.
  Location location;

  /// Constructor de la clase `Geometry`.
  Geometry({
    required this.location,
  });

  /// Método para convertir JSON a modelo.
  factory Geometry.fromJson(Map<String, dynamic> json) => Geometry(
        location: Location.fromJson(json["location"]),
      );

  /// Método para convertir el modelo a JSON.
  Map<String, dynamic> toJson() => {
        "location": location.toJson(),
      };
}

/// Modelo que representa la ubicación de un lugar.
///
/// ### Propiedades:
/// - **`lat`**: Latitud de la ubicación.
/// - **`lng`**: Longitud de la ubicación.
///
/// ### Métodos:
/// - **`fromJson`**: Crea una instancia de `Location` a partir de un mapa JSON.
/// - **`toJson`**: Convierte una instancia de `Location` en un mapa JSON.
class Location {
  /// Latitud de la ubicación.
  double lat;

  /// Longitud de la ubicación.
  double lng;

  /// Constructor de la clase `Location`.
  Location({
    required this.lat,
    required this.lng,
  });

  /// Método para convertir JSON a modelo.
  factory Location.fromJson(Map<String, dynamic> json) => Location(
        lat: json["lat"]?.toDouble(),
        lng: json["lng"]?.toDouble(),
      );

  /// Método para convertir el modelo a JSON.
  Map<String, dynamic> toJson() => {
        "lat": lat,
        "lng": lng,
      };
}

/// Modelo que representa el viewport de un lugar.
///
/// ### Propiedades:
/// - **`northeast`**: Coordenadas del extremo noreste.
/// - **`southwest`**: Coordenadas del extremo suroeste.
///
/// ### Métodos:
/// - **`fromJson`**: Crea una instancia de `Viewport` a partir de un mapa JSON.
/// - **`toJson`**: Convierte una instancia de `Viewport` en un mapa JSON.
class Viewport {
  /// Coordenadas del extremo noreste.
  Location northeast;

  /// Coordenadas del extremo suroeste.
  Location southwest;

  /// Constructor de la clase `Viewport`.
  Viewport({
    required this.northeast,
    required this.southwest,
  });

  /// Método para convertir JSON a modelo.
  factory Viewport.fromJson(Map<String, dynamic> json) => Viewport(
        northeast: Location.fromJson(json["northeast"]),
        southwest: Location.fromJson(json["southwest"]),
      );

  /// Método para convertir el modelo a JSON.
  Map<String, dynamic> toJson() => {
        "northeast": northeast.toJson(),
        "southwest": southwest.toJson(),
      };
}
