import 'dart:convert';

/// Modelo que representa los indicadores de un viaje.
///
/// Este modelo incluye información sobre los indicadores de un viaje, como la duración,
/// puntos obtenidos, kilómetros recorridos, emisiones y costos asociados.
///
/// ### Métodos:
/// - **`tripIndicatorsFromJson`**: Convierte una cadena JSON en un objeto `TripIndicators`.
/// - **`tripIndicatorsToJson`**: Convierte un objeto `TripIndicators` en una cadena JSON.
TripIndicators tripIndicatorsFromJson(String str) =>
    TripIndicators.fromJson(json.decode(str));

String tripIndicatorsToJson(TripIndicators data) => json.encode(data.toJson());

/// Modelo que representa los indicadores de un viaje.
///
/// ### Propiedades:
/// - **`indicatorsResult`**: Resultados de los indicadores del viaje.
/// - **`message`**: Mensaje asociado a los indicadores.
class TripIndicators {
  /// Resultados de los indicadores del viaje.
  IndicatorsResult indicatorsResult;

  /// Mensaje asociado a los indicadores.
  String message;

  /// Constructor de la clase `TripIndicators`.
  TripIndicators({
    required this.indicatorsResult,
    required this.message,
  });

  /// Método para convertir JSON a modelo.
  factory TripIndicators.fromJson(Map<String, dynamic> json) => TripIndicators(
        indicatorsResult: IndicatorsResult.fromJson(json["data"]),
        message: json["message"],
      );

  /// Método para convertir el modelo a JSON.
  Map<String, dynamic> toJson() => {
        "data": indicatorsResult.toJson(),
        "message": message,
      };
}

/// Modelo que representa los resultados de los indicadores de un viaje.
///
/// ### Propiedades:
/// - **`tripDuration`**: Duración del viaje en segundos.
/// - **`points`**: Puntos obtenidos durante el viaje.
/// - **`kilometres`**: Distancia recorrida en kilómetros.
/// - **`co2`**: Emisiones de CO2 generadas.
/// - **`cost`**: Costo estimado del viaje.
/// - **`fuel`**: Combustible consumido.
/// - **`pm25`**: Emisiones de partículas PM2.5.
/// - **`nox`**: Emisiones de óxidos de nitrógeno.
/// - **`tripValidated`**: Indica si el viaje fue validado.
/// - **`tripType`**: Tipo de viaje.
class IndicatorsResult {
  /// Duración del viaje en segundos.
  int tripDuration;

  /// Puntos obtenidos durante el viaje.
  double points;

  /// Distancia recorrida en kilómetros.
  double kilometres;

  /// Emisiones de CO2 generadas.
  double co2;

  /// Costo estimado del viaje.
  double cost;

  /// Combustible consumido.
  double fuel;

  /// Emisiones de partículas PM2.5.
  double pm25;

  /// Emisiones de óxidos de nitrógeno.
  double nox;

  /// Indica si el viaje fue validado.
  bool tripValidated;

  /// Tipo de viaje.
  String tripType;

  /// Constructor de la clase `IndicatorsResult`.
  IndicatorsResult({
    required this.tripDuration,
    required this.points,
    required this.kilometres,
    required this.co2,
    required this.cost,
    required this.fuel,
    required this.pm25,
    required this.nox,
    required this.tripValidated,
    required this.tripType,
  });

  /// Método para convertir JSON a modelo.
  factory IndicatorsResult.fromJson(Map<String, dynamic> json) =>
      IndicatorsResult(
        tripDuration: json["tripDuration"],
        points: json["points"],
        kilometres: json["kilometres"],
        co2: json["co2"],
        cost: json["cost"],
        fuel: json["fuel"],
        pm25: json["pm25"],
        nox: json["nox"],
        tripValidated: json["tripValidated"],
        tripType: json["tripType"],
      );

  /// Método para convertir el modelo a JSON.
  Map<String, dynamic> toJson() => {
        "tripDuration": tripDuration,
        "points": points,
        "kilometres": kilometres,
        "co2": co2,
        "cost": cost,
        "fuel": fuel,
        "pm25": pm25,
        "nox": nox,
        "tripValidated": tripValidated,
        "tripType": tripType,
      };
}
