/// Modelo que representa la creación de un viaje.
///
/// Este modelo incluye información sobre un viaje, como la duración, las ubicaciones asociadas,
/// el tipo de viaje, y otros detalles relacionados.
///
/// ### Propiedades:
/// - **`tripDuration`**: Duración del viaje en minutos.
/// - **`dateTimeStart`**: Fecha y hora de inicio del viaje.
/// - **`dateTimeEnd`**: Fecha y hora de finalización del viaje.
/// - **`tripType`**: Tipo de viaje.
/// - **`kilometer`**: Distancia recorrida en kilómetros (opcional).
/// - **`vehicleTypeId`**: Identificador del tipo de vehículo (opcional).
/// - **`currentTripLocation`**: Ubicación actual del viaje (opcional).
/// - **`finalTripLocation`**: Ubicación final del viaje (opcional).
/// - **`tripSharedId`**: Identificador del viaje compartido (opcional).
/// - **`reservationId`**: Identificador de la reserva (opcional).
/// - **`timeZone`**: Zona horaria del viaje.
///
/// ### Métodos:
/// - **`fromJson`**: Crea una instancia de `CreateTripModel` a partir de un mapa JSON.
/// - **`toJson`**: Convierte una instancia de `CreateTripModel` en un mapa JSON.
class CreateTripModel {
  final double tripDuration;
  final String dateTimeStart;
  final String dateTimeEnd;
  final int tripType;
  final double? kilometer;
  final String? vehicleTypeId;
  final TripLocationModel? currentTripLocation;
  final TripLocationModel? finalTripLocation;
  final String? tripSharedId;
  final String? reservationId;
  final String timeZone;

  /// Constructor de la clase `CreateTripModel`.
  CreateTripModel({
    required this.tripDuration,
    required this.dateTimeStart,
    required this.dateTimeEnd,
    required this.tripType,
    this.kilometer,
    this.vehicleTypeId,
    this.currentTripLocation,
    this.finalTripLocation,
    this.tripSharedId,
    this.reservationId,
    required this.timeZone,
  });

  /// Método para convertir JSON a modelo.
  factory CreateTripModel.fromJson(Map<String, dynamic> json) {
    return CreateTripModel(
      tripDuration: (json['TripDuration'] ?? 0).toDouble(),
      dateTimeStart: json['DateTimeStart'] ?? '',
      dateTimeEnd: json['DateTimeEnd'] ?? '',
      tripType: json['TripType'] ?? 0,
      kilometer: json['Kilometer']?.toDouble(),
      vehicleTypeId: json['VehicleTypeId'],
      currentTripLocation: json['CurrentTripLocation'] != null
          ? TripLocationModel.fromJson(json['CurrentTripLocation'])
          : null,
      finalTripLocation: json['FinalTripLocation'] != null
          ? TripLocationModel.fromJson(json['FinalTripLocation'])
          : null,
      tripSharedId: json['TripSharedId'],
      reservationId: json['ReservationId'],
      timeZone: json['TimeZone'] ?? '',
    );
  }

  /// Método para convertir el modelo a JSON.
  Map<String, dynamic> toJson() {
    return {
      'TripDuration': tripDuration,
      'DateTimeStart': dateTimeStart,
      'DateTimeEnd': dateTimeEnd,
      'TripType': tripType,
      'Kilometer': kilometer,
      'VehicleTypeId': vehicleTypeId,
      'CurrentTripLocation': currentTripLocation?.toJson(),
      'FinalTripLocation': finalTripLocation?.toJson(),
      'TripSharedId': tripSharedId,
      'ReservationId': reservationId,
      'TimeZone': timeZone,
    };
  }
}

/// Modelo que representa una ubicación asociada a un viaje.
///
/// ### Propiedades:
/// - **`adress`**: Dirección de la ubicación (opcional).
/// - **`latitude`**: Latitud de la ubicación (opcional).
/// - **`longitude`**: Longitud de la ubicación (opcional).
///
/// ### Métodos:
/// - **`fromJson`**: Crea una instancia de `TripLocationModel` a partir de un mapa JSON.
/// - **`toJson`**: Convierte una instancia de `TripLocationModel` en un mapa JSON.
class TripLocationModel {
  final String? adress;
  final double? latitude;
  final double? longitude;

  /// Constructor de la clase `TripLocationModel`.
  TripLocationModel({
    this.adress,
    this.latitude,
    this.longitude,
  });

  /// Método para convertir JSON a modelo.
  factory TripLocationModel.fromJson(Map<String, dynamic> json) {
    return TripLocationModel(
      adress: json['adress'],
      latitude: (json['latitude'] as num?)?.toDouble(),
      longitude: (json['longitude'] as num?)?.toDouble(),
    );
  }

  /// Método para convertir el modelo a JSON.
  Map<String, dynamic> toJson() => {
        'adress': adress,
        'latitude': latitude,
        'longitude': longitude,
      };
}
