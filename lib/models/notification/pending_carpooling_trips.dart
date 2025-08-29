// To parse this JSON data, do
//
//     final pendingSharedTrips = pendingSharedTripsFromJson(jsonString);

import 'dart:convert';

import 'package:appimotion_plus/models/trips/trip_shared.dart';

PendingSharedTrips pendingSharedTripsFromJson(String str) =>
    PendingSharedTrips.fromJson(json.decode(str));

String pendingSharedTripsToJson(PendingSharedTrips data) =>
    json.encode(data.toJson());

/// Modelo que representa los viajes compartidos pendientes.
///
/// Este modelo incluye información sobre los viajes compartidos pendientes,
/// como los datos de cada viaje y sus detalles asociados.
///
/// ### Propiedades:
/// - **`data`**: Lista de datos de los viajes compartidos.
///
/// ### Métodos:
/// - **`fromJson`**: Crea una instancia de `PendingSharedTrips` a partir de un mapa JSON.
/// - **`toJson`**: Convierte una instancia de `PendingSharedTrips` en un mapa JSON.
///
/// ### Uso:
/// Este modelo se utiliza para manejar y representar los viajes compartidos
/// pendientes en el sistema.
class PendingSharedTrips {
  /// Lista de datos de los viajes compartidos.
  List<Datum> data;

  /// Constructor de la clase `PendingSharedTrips`.
  PendingSharedTrips({
    required this.data,
  });

  /// Método para convertir JSON a modelo.
  factory PendingSharedTrips.fromJson(Map<String, dynamic> json) =>
      PendingSharedTrips(
        data: List<Datum>.from(json["data"].map((x) => Datum.fromJson(x))),
      );

  /// Método para convertir el modelo a JSON.
  Map<String, dynamic> toJson() => {
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
      };
}

/// Modelo que representa los detalles de un viaje compartido.
///
/// ### Propiedades:
/// - **`tripSharedId`**: Identificador único del viaje compartido.
/// - **`userName`**: Nombre del usuario que comparte el viaje.
/// - **`currentTripLocation`**: Ubicación actual del viaje.
/// - **`finalTripLocation`**: Ubicación final del viaje.
/// - **`departureTime`**: Hora de salida del viaje.
/// - **`scheduledDate`**: Fecha programada del viaje.
/// - **`availableSpaces`**: Espacios disponibles en el viaje.
/// - **`vehicleTypeId`**: Identificador del tipo de vehículo.
/// - **`transportationName`**: Nombre del transporte.
/// - **`canStart`**: Indica si el viaje puede comenzar.
/// - **`usersApplicants`**: Lista de usuarios que han solicitado el viaje.
///
/// ### Métodos:
/// - **`fromJson`**: Crea una instancia de `Datum` a partir de un mapa JSON.
/// - **`toJson`**: Convierte una instancia de `Datum` en un mapa JSON.
///
/// ### Uso:
/// Este modelo se utiliza para manejar y representar los detalles de un viaje
/// compartido pendiente.
class Datum {
  /// Identificador único del viaje compartido.
  String tripSharedId;

  /// Nombre del usuario que comparte el viaje.
  String userName;

  /// Ubicación actual del viaje.
  TripLocation currentTripLocation;

  /// Ubicación final del viaje.
  TripLocation finalTripLocation;

  /// Hora de salida del viaje.
  String departureTime;

  /// Fecha programada del viaje.
  String scheduledDate;

  /// Espacios disponibles en el viaje.
  int availableSpaces;

  /// Identificador del tipo de vehículo.
  String vehicleTypeId;

  /// Nombre del transporte.
  String transportationName;

  /// Indica si el viaje puede comenzar.
  bool canStart;

  /// Lista de usuarios que han solicitado el viaje.
  List<dynamic> usersApplicants;

  /// Constructor de la clase `Datum`.
  Datum({
    required this.tripSharedId,
    required this.userName,
    required this.currentTripLocation,
    required this.finalTripLocation,
    required this.departureTime,
    required this.scheduledDate,
    required this.availableSpaces,
    required this.vehicleTypeId,
    required this.transportationName,
    required this.canStart,
    required this.usersApplicants,
  });

  /// Método para convertir JSON a modelo.
  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        tripSharedId: json["tripSharedId"],
        userName: json["userName"],
        currentTripLocation: TripLocation.fromJson(json["currentTripLocation"]),
        finalTripLocation: TripLocation.fromJson(json["finalTripLocation"]),
        departureTime: json["departureTime"],
        scheduledDate: json["scheduledDate"],
        availableSpaces: json["availableSpaces"],
        vehicleTypeId: json["vehicleTypeId"],
        transportationName: json["transportationName"],
        canStart: json["canStart"],
        usersApplicants:
            List<dynamic>.from(json["usersApplicants"].map((x) => x)),
      );

  /// Método para convertir el modelo a JSON.
  Map<String, dynamic> toJson() => {
        "tripSharedId": tripSharedId,
        "userName": userName,
        "currentTripLocation": currentTripLocation.toJson(),
        "finalTripLocation": finalTripLocation.toJson(),
        "departureTime": departureTime,
        "scheduledDate": scheduledDate,
        "availableSpaces": availableSpaces,
        "vehicleTypeId": vehicleTypeId,
        "transportationName": transportationName,
        "canStart": canStart,
        "usersApplicants": List<dynamic>.from(usersApplicants.map((x) => x)),
      };
}
