import 'package:appimotion_plus/models/trips/trip_zone_model.dart';

/// Modelo que representa un usuario en un viaje compartido.
///
/// ### Propiedades:
/// - **`userId`**: Identificador único del usuario.
/// - **`tripSharedId`**: Identificador del viaje compartido.
/// - **`userName`**: Nombre del usuario.
/// - **`currentTripLocation`**: Ubicación actual del viaje.
/// - **`finalTripLocation`**: Ubicación final del viaje.
/// - **`scheduledDate`**: Fecha programada del viaje.
/// - **`departureTime`**: Hora de salida del viaje.
/// - **`availableSpaces`**: Espacios disponibles.
/// - **`vehicleTypeId`**: Identificador del tipo de vehículo.
class TripSharedUser {
  String? userId;
  String? tripSharedId;
  String? userName;
  TripLocation? currentTripLocation;
  TripLocation? finalTripLocation;
  String? scheduledDate;
  String? departureTime;
  int? availableSpaces;
  String? vehicleTypeId;

  TripSharedUser({
    this.userId,
    this.tripSharedId,
    this.userName,
    this.currentTripLocation,
    this.finalTripLocation,
    this.scheduledDate,
    this.departureTime,
    this.availableSpaces,
    this.vehicleTypeId,
  });

  factory TripSharedUser.fromJson(Map<String, dynamic> json) {
    return TripSharedUser(
      userId: json['userId'],
      tripSharedId: json['tripSharedId'],
      userName: json['userName'],
      currentTripLocation: TripLocation.fromJson(json['currentTripLocation']),
      finalTripLocation: TripLocation.fromJson(json['finalTripLocation']),
      scheduledDate: json['scheduledDate'],
      departureTime: json['departureTime'],
      availableSpaces: json['availableSpaces'],
      vehicleTypeId: json['vehicleTypeId'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'tripSharedId': tripSharedId,
      'userName': userName,
      'currentTripLocation': currentTripLocation?.toJson(),
      'finalTripLocation': finalTripLocation?.toJson(),
      'scheduledDate': scheduledDate,
      'departureTime': departureTime,
      'availableSpaces': availableSpaces,
      'vehicleTypeId': vehicleTypeId,
    };
  }
}

/// Modelo que representa un conductor en un viaje compartido.
///
/// ### Propiedades:
/// - **`vehicleId`**: Identificador del vehículo.
/// - **`kilometres`**: Kilómetros recorridos.
/// - **`tripDuration`**: Duración del viaje.
/// - **`currentTripLocation`**: Ubicación actual del viaje.
/// - **`finalTripLocation`**: Ubicación final del viaje.
/// - **`initialZone`**: Zona inicial del viaje.
/// - **`finalZone`**: Zona final del viaje.
/// - **`spaceAvailable`**: Espacios disponibles.
/// - **`scheduledDates`**: Fechas programadas.
/// - **`timeZone`**: Zona horaria.
class TripSharedDriver {
  String vehicleId;
  double kilometres;
  int tripDuration;
  TripLocation currentTripLocation;
  TripLocation finalTripLocation;
  TripZone initialZone;
  TripZone finalZone;
  int spaceAvailable;
  List<DateTime> scheduledDates;
  String? timeZone;

  TripSharedDriver({
    required this.vehicleId,
    required this.kilometres,
    required this.tripDuration,
    required this.currentTripLocation,
    required this.finalTripLocation,
    required this.initialZone,
    required this.finalZone,
    required this.spaceAvailable,
    required this.scheduledDates,
    this.timeZone,
  });

  factory TripSharedDriver.fromJson(Map<String, dynamic> json) {
    return TripSharedDriver(
      vehicleId: json['vehicleId'],
      kilometres: json['kilometres'],
      tripDuration: json['tripDuration'],
      currentTripLocation: TripLocation.fromJson(json['currentTripLocation']),
      finalTripLocation: TripLocation.fromJson(json['finalTripLocation']),
      initialZone: TripZone.fromJson(json['initialZone']),
      finalZone: TripZone.fromJson(json['finalZone']),
      spaceAvailable: json['spaceAvailable'],
      scheduledDates: List<DateTime>.from(
          json["scheduledDates"].map((x) => DateTime.parse(x))),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'vehicleId': vehicleId,
      'kilometres': kilometres,
      'tripDuration': tripDuration,
      'currentTripLocation': currentTripLocation.toJson(),
      'finalTripLocation': finalTripLocation.toJson(),
      "initialZone": initialZone.toJson(),
      "finalZone": finalZone.toJson(),
      "spaceAvailable": spaceAvailable,
      "timeZone": timeZone,
      "scheduledDates": List<dynamic>.from(scheduledDates.map(
        (x) => x.toIso8601String(),
      )),
    };
  }
}

/// Modelo que representa los detalles de una simulación de emisiones.
///
/// ### Propiedades:
/// - **`id`**: Identificador único.
/// - **`dateTimeStart`**: Fecha y hora de inicio.
/// - **`dateTimeEnd`**: Fecha y hora de finalización.
/// - **`detail`**: Detalles de la simulación.
/// - **`tripDuration`**: Duración del viaje.
/// - **`points`**: Puntos obtenidos.
/// - **`kilometres`**: Kilómetros recorridos.
/// - **`co2`**: Emisiones de CO2.
/// - **`cost`**: Costo estimado.
/// - **`fuel`**: Combustible consumido.
/// - **`pm25`**: Emisiones de partículas PM2.5.
/// - **`nox`**: Emisiones de óxidos de nitrógeno.
/// - **`tripValidated`**: Indica si el viaje fue validado.
/// - **`currentTripLocation`**: Ubicación actual.
/// - **`finalTripLocation`**: Ubicación final.
/// - **`tripType`**: Tipo de viaje.
class EmissionSimulationDetails {
  final String id;
  final DateTime dateTimeStart;
  final DateTime dateTimeEnd;
  final String detail;
  final int tripDuration;
  final double points;
  final int kilometres;
  final double co2;
  final double cost;
  final double fuel;
  final double pm25;
  final double nox;
  final bool tripValidated;
  final TripLocation currentTripLocation;
  final TripLocation finalTripLocation;
  final int tripType;

  EmissionSimulationDetails({
    required this.id,
    required this.dateTimeStart,
    required this.dateTimeEnd,
    required this.detail,
    required this.tripDuration,
    required this.points,
    required this.kilometres,
    required this.co2,
    required this.cost,
    required this.fuel,
    required this.pm25,
    required this.nox,
    required this.tripValidated,
    required this.currentTripLocation,
    required this.finalTripLocation,
    required this.tripType,
  });

  factory EmissionSimulationDetails.fromJson(Map<String, dynamic> json) {
    return EmissionSimulationDetails(
      id: json['id'],
      dateTimeStart: DateTime.parse(json['dateTimeStart']),
      dateTimeEnd: DateTime.parse(json['dateTimeEnd']),
      detail: json['detail'],
      tripDuration: json['tripDuration'],
      points: json['points'],
      kilometres: json['kilometres'],
      co2: json['co2'].toDouble(),
      cost: json['cost'].toDouble(),
      fuel: json['fuel'].toDouble(),
      pm25: json['pm25'].toDouble(),
      nox: json['nox'].toDouble(),
      tripValidated: json['tripValidated'],
      currentTripLocation: TripLocation.fromJson(json['currentTripLocation']),
      finalTripLocation: TripLocation.fromJson(json['finalTripLocation']),
      tripType: json['tripType'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'dateTimeStart': dateTimeStart.toIso8601String(),
      'dateTimeEnd': dateTimeEnd.toIso8601String(),
      'detail': detail,
      'tripDuration': tripDuration,
      'points': points,
      'kilometres': kilometres,
      'co2': co2,
      'cost': cost,
      'fuel': fuel,
      'pm25': pm25,
      'nox': nox,
      'tripValidated': tripValidated,
      'currentTripLocation': currentTripLocation.toJson(),
      'finalTripLocation': finalTripLocation.toJson(),
      'tripType': tripType,
    };
  }
}

/// Modelo que representa una ubicación de un viaje.
///
/// ### Propiedades:
/// - **`latitude`**: Latitud de la ubicación.
/// - **`longitude`**: Longitud de la ubicación.
/// - **`adress`**: Dirección de la ubicación.
class TripLocation {
  double latitude;
  double longitude;
  String adress;

  TripLocation({
    required this.latitude,
    required this.longitude,
    required this.adress,
  });

  factory TripLocation.fromJson(Map<String, dynamic> json) {
    return TripLocation(
      latitude: json['latitude'].toDouble(),
      longitude: json['longitude'].toDouble(),
      adress: json['adress'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'latitude': latitude,
      'longitude': longitude,
      'adress': adress,
    };
  }
}
