/// Modelo que representa el historial de viajes.
///
/// Este modelo incluye información sobre los viajes realizados, como la duración,
/// puntos obtenidos, emisiones generadas, costos y ubicaciones asociadas.
///
/// ### Propiedades:
/// - **`id`**: Identificador único del viaje.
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
/// - **`currentTripLocation`**: Ubicación actual del viaje.
/// - **`finalTripLocation`**: Ubicación final del viaje.
/// - **`tripType`**: Tipo de viaje.
/// - **`transportationName`**: Nombre del transporte utilizado.
///
/// ### Métodos:
/// - **`fromJson`**: Crea una instancia de `TravelHistoryModel` a partir de un mapa JSON.
/// - **`toJson`**: Convierte una instancia de `TravelHistoryModel` en un mapa JSON.
class TravelHistoryModel {
  /// Identificador único del viaje.
  String? id;

  /// Fecha y hora de inicio del viaje.
  String? dateTimeStart;

  /// Fecha y hora de finalización del viaje.
  String? dateTimeEnd;

  /// Duración del viaje en segundos.
  int? tripDuration;

  /// Puntos obtenidos durante el viaje.
  double? points;

  /// Distancia recorrida en kilómetros.
  double? kilometres;

  /// Emisiones de CO2 generadas.
  double? co2;

  /// Costo estimado del viaje.
  double? cost;

  /// Combustible consumido.
  double? fuel;

  /// Emisiones de partículas PM2.5.
  double? pm25;

  /// Emisiones de óxidos de nitrógeno.
  double? nox;

  /// Indica si el viaje fue validado.
  bool? tripValidated;

  /// Ubicación actual del viaje.
  TripLocationH? currentTripLocation;

  /// Ubicación final del viaje.
  TripLocationH? finalTripLocation;

  /// Tipo de viaje.
  String? tripType;

  /// Nombre del transporte utilizado.
  String? transportationName;

  /// Constructor de la clase `TravelHistoryModel`.
  TravelHistoryModel({
    this.id,
    this.dateTimeStart,
    this.dateTimeEnd,
    this.tripDuration,
    this.points,
    this.kilometres,
    this.co2,
    this.cost,
    this.fuel,
    this.pm25,
    this.nox,
    this.tripValidated,
    this.currentTripLocation,
    this.finalTripLocation,
    this.tripType,
    this.transportationName,
  });

  /// Método para convertir JSON a modelo.
  factory TravelHistoryModel.fromJson(Map<String, dynamic> json) {
    return TravelHistoryModel(
      id: json['id'],
      dateTimeStart: json['dateTimeStart'],
      dateTimeEnd: json['dateTimeEnd'],
      tripDuration: json['tripDuration'],
      points: json['points'],
      kilometres: json['kilometres'],
      co2: json['co2'],
      cost: json['cost'],
      fuel: json['fuel'],
      pm25: json['pm25'],
      nox: json['nox'],
      tripValidated: json['tripValidated'],
      currentTripLocation: json['currentTripLocation'] != null
          ? TripLocationH.fromJson(json['currentTripLocation'])
          : null,
      finalTripLocation: json['finalTripLocation'] != null
          ? TripLocationH.fromJson(json['finalTripLocation'])
          : null,
      tripType: json['tripType'],
      transportationName: json['transportationName'],
    );
  }

  /// Método para convertir el modelo a JSON.
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'dateTimeStart': dateTimeStart,
      'dateTimeEnd': dateTimeEnd,
      'tripDuration': tripDuration,
      'points': points,
      'kilometres': kilometres,
      'co2': co2,
      'cost': cost,
      'fuel': fuel,
      'pm25': pm25,
      'nox': nox,
      'tripValidated': tripValidated,
      'currentTripLocation': currentTripLocation?.toJson(),
      'finalTripLocation': finalTripLocation?.toJson(),
      'tripType': tripType,
      'transportationName': transportationName,
    };
  }
}

/// Modelo que representa una ubicación en el historial de viajes.
///
/// ### Propiedades:
/// - **`latitude`**: Latitud de la ubicación.
/// - **`longitude`**: Longitud de la ubicación.
/// - **`adress`**: Dirección de la ubicación.
///
/// ### Métodos:
/// - **`fromJson`**: Crea una instancia de `TripLocationH` a partir de un mapa JSON.
/// - **`toJson`**: Convierte una instancia de `TripLocationH` en un mapa JSON.
class TripLocationH {
  /// Latitud de la ubicación.
  final double latitude;

  /// Longitud de la ubicación.
  final double longitude;

  /// Dirección de la ubicación.
  final String adress;

  /// Constructor de la clase `TripLocationH`.
  TripLocationH({
    required this.latitude,
    required this.longitude,
    required this.adress,
  });

  /// Método para convertir JSON a modelo.
  factory TripLocationH.fromJson(Map<String, dynamic> json) {
    return TripLocationH(
      latitude: json['latitude'] ?? 0.0,
      longitude: json['longitude'] ?? 0.0,
      adress: json['adress'] ?? '',
    );
  }

  /// Método para convertir el modelo a JSON.
  Map<String, dynamic> toJson() {
    return {
      'latitude': latitude,
      'longitude': longitude,
      'adress': adress,
    };
  }
}
