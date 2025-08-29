/// Modelo que representa los detalles de un viaje.
///
/// Este modelo incluye información sobre un viaje, como el identificador del viaje compartido,
/// el nombre del usuario, el vehículo utilizado, los puntos obtenidos y las ubicaciones asociadas.
///
/// ### Propiedades:
/// - **`tripDetailsSharedId`**: Identificador único del viaje compartido.
/// - **`userName`**: Nombre del usuario.
/// - **`phoneNumber`**: Número de teléfono del usuario.
/// - **`dateTimeStart`**: Fecha y hora de inicio del viaje.
/// - **`tripDetailsStarted`**: Indica si el viaje ha comenzado.
/// - **`points`**: Puntos obtenidos durante el viaje.
/// - **`vehicle`**: Detalles del vehículo.
/// - **`meetingPoint`**: Punto de encuentro.
/// - **`currentDetailsLocation`**: Ubicación actual del viaje.
/// - **`finalDetailsLocation`**: Ubicación final del viaje.
///
/// ### Métodos:
/// - **`fromJson`**: Crea una instancia de `TripDetails` a partir de un mapa JSON.
class TripDetails {
  final String tripDetailsSharedId;
  final String userName;
  final String phoneNumber;
  final String dateTimeStart;
  final bool tripDetailsStarted;
  final double points;
  final Vehicle vehicle;
  final MeetingPoint meetingPoint;
  final Location currentDetailsLocation;
  final Location finalDetailsLocation;

  /// Constructor de la clase `TripDetails`.
  TripDetails({
    required this.tripDetailsSharedId,
    required this.userName,
    required this.phoneNumber,
    required this.dateTimeStart,
    required this.tripDetailsStarted,
    required this.points,
    required this.vehicle,
    required this.meetingPoint,
    required this.currentDetailsLocation,
    required this.finalDetailsLocation,
  });

  /// Método para convertir JSON a modelo.
  factory TripDetails.fromJson(Map<String, dynamic> json) {
    return TripDetails(
      tripDetailsSharedId: json['tripSharedId'],
      userName: json['userName'],
      phoneNumber: json['phoneNumber'],
      dateTimeStart: json['dateTimeStart'],
      tripDetailsStarted: json['tripStarted'],
      points: json['points'],
      vehicle: Vehicle.fromJson(json['vehicle']),
      meetingPoint: MeetingPoint.fromJson(json['meetingPoint']),
      currentDetailsLocation: Location.fromJson(json['currentTripLocation']),
      finalDetailsLocation: Location.fromJson(json['finalTripLocation']),
    );
  }
}

/// Modelo que representa un vehículo.
///
/// ### Propiedades:
/// - **`vehicleTypeId`**: Identificador del tipo de vehículo.
/// - **`brand`**: Marca del vehículo.
/// - **`color`**: Color del vehículo.
/// - **`plate`**: Matrícula del vehículo.
/// - **`typeVehicle`**: Tipo de vehículo.
class Vehicle {
  final String vehicleTypeId;
  final String brand;
  final String color;
  final String plate;
  final String typeVehicle;

  /// Constructor de la clase `Vehicle`.
  Vehicle({
    required this.vehicleTypeId,
    required this.brand,
    required this.color,
    required this.plate,
    required this.typeVehicle,
  });

  /// Método para convertir JSON a modelo.
  factory Vehicle.fromJson(Map<String, dynamic> json) {
    return Vehicle(
      vehicleTypeId: json['vehicleTypeId'],
      brand: json['brand'],
      color: json['color'],
      plate: json['plate'],
      typeVehicle: json['typeVehicle'],
    );
  }
}

/// Modelo que representa un punto de encuentro.
///
/// ### Propiedades:
/// - **`latitude`**: Latitud del punto.
/// - **`longitude`**: Longitud del punto.
/// - **`address`**: Dirección del punto.
class MeetingPoint {
  final double latitude;
  final double longitude;
  final String address;

  /// Constructor de la clase `MeetingPoint`.
  MeetingPoint({
    required this.latitude,
    required this.longitude,
    required this.address,
  });

  /// Método para convertir JSON a modelo.
  factory MeetingPoint.fromJson(Map<String, dynamic> json) {
    return MeetingPoint(
      latitude: json['latitude'],
      longitude: json['longitude'],
      address: json['adress'],
    );
  }
}

/// Modelo que representa una ubicación.
///
/// ### Propiedades:
/// - **`latitude`**: Latitud de la ubicación.
/// - **`longitude`**: Longitud de la ubicación.
/// - **`address`**: Dirección de la ubicación.
class Location {
  final double latitude;
  final double longitude;
  final String address;

  /// Constructor de la clase `Location`.
  Location({
    required this.latitude,
    required this.longitude,
    required this.address,
  });

  /// Método para convertir JSON a modelo.
  factory Location.fromJson(Map<String, dynamic> json) {
    return Location(
      latitude: json['latitude'],
      longitude: json['longitude'],
      address: json['adress'],
    );
  }
}
