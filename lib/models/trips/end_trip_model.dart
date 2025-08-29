import 'dart:convert';

EndTrip endTripFromJson(String str) => EndTrip.fromJson(json.decode(str));
String endTripToJson(EndTrip data) => json.encode(data.toJson());

/// Modelo que representa el final de un viaje.
///
/// Este modelo incluye información sobre el viaje finalizado, como el identificador del viaje,
/// puntos obtenidos, kilómetros recorridos, datos de seguimiento y zona horaria.
///
/// ### Propiedades:
/// - **`tripId`**: Identificador único del viaje.
/// - **`tripSharedId`**: Identificador del viaje compartido (opcional).
/// - **`type`**: Tipo de viaje.
/// - **`points`**: Puntos obtenidos durante el viaje.
/// - **`kilometres`**: Distancia recorrida en kilómetros.
/// - **`dataTracking`**: Lista de datos de seguimiento del viaje.
/// - **`timeZone`**: Zona horaria del viaje (opcional).
///
/// ### Métodos:
/// - **`fromJson`**: Crea una instancia de `EndTrip` a partir de un mapa JSON.
/// - **`toJson`**: Convierte una instancia de `EndTrip` en un mapa JSON.
class EndTrip {
  /// Identificador único del viaje.
  String tripId;

  /// Identificador del viaje compartido (opcional).
  String? tripSharedId;

  /// Tipo de viaje.
  int type;

  /// Puntos obtenidos durante el viaje.
  double points;

  /// Distancia recorrida en kilómetros.
  double kilometres;

  /// Lista de datos de seguimiento del viaje.
  List<DataTracking> dataTracking;

  /// Zona horaria del viaje (opcional).
  String? timeZone;

  /// Constructor de la clase `EndTrip`.
  EndTrip({
    required this.tripId,
    this.tripSharedId,
    required this.type,
    required this.points,
    required this.kilometres,
    required this.dataTracking,
    this.timeZone,
  });

  /// Método para convertir JSON a modelo.
  factory EndTrip.fromJson(Map<String, dynamic> json) => EndTrip(
        tripId: json["tripId"],
        type: json["type"],
        points: json["points"],
        kilometres: json["kilometres"],
        dataTracking: List<DataTracking>.from(
            json["dataTracking"].map((x) => DataTracking.fromJson(x))),
      );

  /// Método para convertir el modelo a JSON.
  Map<String, dynamic> toJson() => {
        "tripId": tripId,
        "tripSharedId": tripSharedId,
        "type": type,
        "points": points,
        "kilometres": kilometres,
        "dataTracking": List<dynamic>.from(dataTracking.map((x) => x.toJson())),
        "timeZone": timeZone,
      };
}

/// Modelo que representa los datos de seguimiento de un viaje.
///
/// ### Propiedades:
/// - **`latitude`**: Latitud de la ubicación.
/// - **`longitude`**: Longitud de la ubicación.
/// - **`adress`**: Dirección de la ubicación.
/// - **`speed`**: Velocidad registrada en el punto.
///
/// ### Métodos:
/// - **`fromJson`**: Crea una instancia de `DataTracking` a partir de un mapa JSON.
/// - **`toJson`**: Convierte una instancia de `DataTracking` en un mapa JSON.
class DataTracking {
  /// Latitud de la ubicación.
  double latitude;

  /// Longitud de la ubicación.
  double longitude;

  /// Dirección de la ubicación.
  String adress;

  /// Velocidad registrada en el punto.
  int speed;

  /// Constructor de la clase `DataTracking`.
  DataTracking({
    required this.latitude,
    required this.longitude,
    required this.adress,
    required this.speed,
  });

  /// Método para convertir JSON a modelo.
  factory DataTracking.fromJson(Map<String, dynamic> json) => DataTracking(
        latitude: json["latitude"],
        longitude: json["longitude"],
        adress: json["adress"],
        speed: json["speed"],
      );

  /// Método para convertir el modelo a JSON.
  Map<String, dynamic> toJson() => {
        "latitude": latitude,
        "longitude": longitude,
        "adress": adress,
        "speed": speed,
      };
}
