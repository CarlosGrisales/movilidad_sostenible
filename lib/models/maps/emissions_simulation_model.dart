// To parse this JSON data, do
//
//     final emissionsSimulation = emissionsSimulationFromJson(jsonString);

import 'dart:convert';

EmissionsSimulation emissionsSimulationFromJson(String str) =>
    EmissionsSimulation.fromJson(json.decode(str));

String emissionsSimulationToJson(EmissionsSimulation data) =>
    json.encode(data.toJson());

/// Modelo que representa una simulación de emisiones.
///
/// Este modelo incluye información sobre el estado de la simulación, los datos
/// del viaje y las emisiones calculadas.
///
/// ### Propiedades:
/// - **`statusCode`**: Código de estado de la respuesta.
/// - **`isSuccess`**: Indica si la simulación fue exitosa.
/// - **`data`**: Datos detallados del viaje y las emisiones.
///
/// ### Métodos:
/// - **`fromJson`**: Crea una instancia de `EmissionsSimulation` a partir de un mapa JSON.
/// - **`toJson`**: Convierte una instancia de `EmissionsSimulation` en un mapa JSON.
///
/// ### Uso:
/// Este modelo se utiliza para manejar y representar los resultados de simulaciones
/// de emisiones en el sistema.
class EmissionsSimulation {
  /// Código de estado de la respuesta.
  int statusCode;

  /// Indica si la simulación fue exitosa.
  bool isSuccess;

  /// Datos detallados del viaje y las emisiones.
  Data data;

  /// Constructor de la clase `EmissionsSimulation`.
  EmissionsSimulation({
    required this.statusCode,
    required this.isSuccess,
    required this.data,
  });

  /// Método para convertir JSON a modelo.
  factory EmissionsSimulation.fromJson(Map<String, dynamic> json) =>
      EmissionsSimulation(
        statusCode: json["statusCode"],
        isSuccess: json["isSuccess"],
        data: Data.fromJson(json["data"]),
      );

  /// Método para convertir el modelo a JSON.
  Map<String, dynamic> toJson() => {
        "statusCode": statusCode,
        "isSuccess": isSuccess,
        "data": data.toJson(),
      };
}

/// Modelo que representa los datos detallados de un viaje.
///
/// Este modelo incluye información sobre la duración del viaje, las emisiones,
/// el costo, el combustible y otros detalles relevantes.
///
/// ### Propiedades:
/// - **`dateTimeStart`**: Fecha y hora de inicio del viaje.
/// - **`dateTimeEnd`**: Fecha y hora de finalización del viaje.
/// - **`tripDuration`**: Duración del viaje en segundos.
/// - **`points`**: Puntos obtenidos durante el viaje.
/// - **`kilometres`**: Distancia recorrida en kilómetros.
/// - **`co2`**: Emisiones de CO2 generadas.
/// - **`cost`**: Costo estimado del viaje.
/// - **`fuel`**: Combustible consumido.
/// - **`pm25`**: Emisiones de partículas PM2.5.
/// - **`nox`**: Emisiones de óxidos de nitrógeno.
/// - **`tripValidated`**: Indica si el viaje fue validado.
///
/// ### Métodos:
/// - **`fromJson`**: Crea una instancia de `Data` a partir de un mapa JSON.
/// - **`toJson`**: Convierte una instancia de `Data` en un mapa JSON.
///
/// ### Uso:
/// Este modelo se utiliza para manejar y representar los datos detallados
/// de un viaje en el sistema.
class Data {
  /// Fecha y hora de inicio del viaje.
  String dateTimeStart;

  /// Fecha y hora de finalización del viaje.
  String dateTimeEnd;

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

  /// Constructor de la clase `Data`.
  Data({
    required this.dateTimeStart,
    required this.dateTimeEnd,
    required this.tripDuration,
    required this.points,
    required this.kilometres,
    required this.co2,
    required this.cost,
    required this.fuel,
    required this.pm25,
    required this.nox,
    required this.tripValidated,
  });

  /// Método para convertir JSON a modelo.
  factory Data.fromJson(Map<String, dynamic> json) => Data(
        dateTimeStart: json["dateTimeStart"],
        dateTimeEnd: json["dateTimeEnd"],
        tripDuration: json["tripDuration"],
        points: json["points"],
        kilometres: json["kilometres"],
        co2: json["co2"],
        cost: json["cost"],
        fuel: json["fuel"],
        pm25: json["pm25"],
        nox: json["nox"],
        tripValidated: json["tripValidated"],
      );

  /// Método para convertir el modelo a JSON.
  Map<String, dynamic> toJson() => {
        "dateTimeStart": dateTimeStart,
        "dateTimeEnd": dateTimeEnd,
        "tripDuration": tripDuration,
        "points": points,
        "kilometres": kilometres,
        "co2": co2,
        "cost": cost,
        "fuel": fuel,
        "pm25": pm25,
        "nox": nox,
        "tripValidated": tripValidated,
      };
}
