import 'dart:convert';

/// Modelo que representa las zonas.
///
/// Este modelo incluye información sobre las zonas, como el país, estado y ciudad
/// asociados a cada zona.
///
/// ### Métodos:
/// - **`zonesFromJson`**: Convierte una cadena JSON en un objeto `Zones`.
/// - **`zonesToJson`**: Convierte un objeto `Zones` en una cadena JSON.
Zones zonesFromJson(String str) => Zones.fromJson(json.decode(str));

String zonesToJson(Zones data) => json.encode(data.toJson());

/// Modelo que representa una colección de zonas.
///
/// ### Propiedades:
/// - **`zone`**: Detalles de la zona.
class Zones {
  /// Detalles de la zona.
  Zone zone;

  /// Constructor de la clase `Zones`.
  Zones({
    required this.zone,
  });

  /// Método para convertir JSON a modelo.
  factory Zones.fromJson(Map<String, dynamic> json) => Zones(
        zone: Zone.fromJson(json["data"]),
      );

  /// Método para convertir el modelo a JSON.
  Map<String, dynamic> toJson() => {
        "data": zone.toJson(),
      };
}

/// Modelo que representa una zona.
///
/// ### Propiedades:
/// - **`zoneId`**: Identificador único de la zona.
/// - **`country`**: País asociado a la zona.
/// - **`countryState`**: Estado asociado a la zona.
class Zone {
  /// Identificador único de la zona.
  String zoneId;

  /// País asociado a la zona.
  String country;

  /// Estado asociado a la zona.
  CountryState countryState;

  /// Constructor de la clase `Zone`.
  Zone({
    required this.zoneId,
    required this.country,
    required this.countryState,
  });

  /// Método para convertir JSON a modelo.
  factory Zone.fromJson(Map<String, dynamic> json) => Zone(
        zoneId: json["zoneId"],
        country: json["country"],
        countryState: CountryState.fromJson(json["countryState"]),
      );

  /// Método para convertir el modelo a JSON.
  Map<String, dynamic> toJson() => {
        "zoneId": zoneId,
        "country": country,
        "countryState": countryState.toJson(),
      };
}

/// Modelo que representa un estado dentro de un país.
///
/// ### Propiedades:
/// - **`stateId`**: Identificador único del estado.
/// - **`state`**: Nombre del estado.
/// - **`city`**: Ciudad asociada al estado.
class CountryState {
  /// Identificador único del estado.
  String stateId;

  /// Nombre del estado.
  String state;

  /// Ciudad asociada al estado.
  City city;

  /// Constructor de la clase `CountryState`.
  CountryState({
    required this.stateId,
    required this.state,
    required this.city,
  });

  /// Método para convertir JSON a modelo.
  factory CountryState.fromJson(Map<String, dynamic> json) => CountryState(
        stateId: json["stateId"],
        state: json["state"],
        city: City.fromJson(json["city"]),
      );

  /// Método para convertir el modelo a JSON.
  Map<String, dynamic> toJson() => {
        "stateId": stateId,
        "state": state,
        "city": city.toJson(),
      };
}

/// Modelo que representa una ciudad.
///
/// ### Propiedades:
/// - **`cityId`**: Identificador único de la ciudad.
/// - **`cityName`**: Nombre de la ciudad.
class City {
  /// Identificador único de la ciudad.
  String cityId;

  /// Nombre de la ciudad.
  String cityName;

  /// Constructor de la clase `City`.
  City({
    required this.cityId,
    required this.cityName,
  });

  /// Método para convertir JSON a modelo.
  factory City.fromJson(Map<String, dynamic> json) => City(
        cityId: json["cityId"],
        cityName: json["cityName"],
      );

  /// Método para convertir el modelo a JSON.
  Map<String, dynamic> toJson() => {
        "cityId": cityId,
        "cityName": cityName,
      };
}
