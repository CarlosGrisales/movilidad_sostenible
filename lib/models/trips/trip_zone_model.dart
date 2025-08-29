import '../super_admin/zone_model.dart';

/// Modelo que representa una zona de un viaje.
///
/// Este modelo incluye información sobre una zona asociada a un viaje, como el identificador,
/// el país y el estado dentro del país.
///
/// ### Propiedades:
/// - **`zoneId`**: Identificador único de la zona.
/// - **`country`**: País asociado a la zona.
/// - **`countryState`**: Estado asociado a la zona.
///
/// ### Métodos:
/// - **`fromJson`**: Crea una instancia de `TripZone` a partir de un mapa JSON.
/// - **`toJson`**: Convierte una instancia de `TripZone` en un mapa JSON.
class TripZone {
  /// Identificador único de la zona.
  String zoneId;

  /// País asociado a la zona.
  String country;

  /// Estado asociado a la zona.
  CountryState countryState;

  /// Constructor de la clase `TripZone`.
  TripZone({
    required this.zoneId,
    required this.country,
    required this.countryState,
  });

  /// Método para convertir JSON a modelo.
  factory TripZone.fromJson(Map<String, dynamic> json) => TripZone(
        zoneId: json["ZoneId"],
        country: json["Country"],
        countryState: CountryState.fromJson(json["CountryState"]),
      );

  /// Método para convertir el modelo a JSON.
  Map<String, dynamic> toJson() => {
        "ZoneId": zoneId,
        "Country": country,
        "CountryState": countryState.toJson(),
      };
}
