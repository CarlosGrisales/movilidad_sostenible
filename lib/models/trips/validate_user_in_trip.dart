import 'dart:convert';

/// Modelo que representa la validación de un usuario en un viaje.
///
/// Este modelo incluye información sobre el estado de la validación, los datos del viaje,
/// y otros detalles relacionados.
///
/// ### Métodos:
/// - **`validateTripFromJson`**: Convierte una cadena JSON en un objeto `ValidateTrip`.
/// - **`validateTripToJson`**: Convierte un objeto `ValidateTrip` en una cadena JSON.
ValidateTrip validateTripFromJson(String str) =>
    ValidateTrip.fromJson(json.decode(str));

String validateTripToJson(ValidateTrip data) => json.encode(data.toJson());

/// Modelo que representa la validación de un viaje.
///
/// ### Propiedades:
/// - **`statusCode`**: Código de estado de la respuesta.
/// - **`isSuccess`**: Indica si la validación fue exitosa.
/// - **`data`**: Datos del viaje.
/// - **`message`**: Mensaje asociado a la validación.
class ValidateTrip {
  final int statusCode;
  final bool isSuccess;
  final Data data;
  final String message;

  /// Constructor de la clase `ValidateTrip`.
  ValidateTrip({
    required this.statusCode,
    required this.isSuccess,
    required this.data,
    required this.message,
  });

  /// Método para convertir JSON a modelo.
  factory ValidateTrip.fromJson(Map<String, dynamic> json) => ValidateTrip(
        statusCode: json["statusCode"],
        isSuccess: json["isSuccess"],
        data: Data.fromJson(json["data"]),
        message: json["message"],
      );

  /// Método para convertir el modelo a JSON.
  Map<String, dynamic> toJson() => {
        "statusCode": statusCode,
        "isSuccess": isSuccess,
        "data": data.toJson(),
        "message": message,
      };
}

/// Modelo que representa los datos del viaje.
///
/// ### Propiedades:
/// - **`dataDto`**: Detalles del viaje (opcional).
/// - **`type`**: Tipo de datos (opcional).
class Data {
  DataDto? dataDto;
  int? type;

  /// Constructor de la clase `Data`.
  Data({
    this.dataDto,
    this.type,
  });

  /// Método para convertir JSON a modelo.
  factory Data.fromJson(Map<String, dynamic> json) {
    if (json.containsKey("dataDto")) {
      return Data(
        dataDto: DataDto.fromJson(json["dataDto"]),
      );
    } else {
      return Data(
        type: json["type"],
      );
    }
  }

  /// Método para convertir el modelo a JSON.
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = {};
    if (dataDto != null) {
      json["dataDto"] = dataDto!.toJson();
    }
    if (type != null) {
      json["type"] = type;
    }
    return json;
  }
}

/// Modelo que representa los detalles del viaje.
///
/// ### Propiedades:
/// - **`routeInformation`**: Información de la ruta.
/// - **`dateTimeStart`**: Fecha y hora de inicio del viaje.
/// - **`dateTimeEnd`**: Fecha y hora de finalización del viaje.
/// - **`tripValidated`**: Indica si el viaje fue validado.
/// - **`tripType`**: Tipo de viaje.
/// - **`carpooling`**: Detalles del viaje compartido.
/// - **`vehicleType`**: Tipo de vehículo.
/// - **`currentTripLocation`**: Ubicación actual del viaje.
/// - **`finalTripLocation`**: Ubicación final del viaje.
/// - **`id`**: Identificador del viaje.
class DataDto {
  RouteInformation? routeInformation;
  String? dateTimeStart;
  String? dateTimeEnd;
  bool? tripValidated;
  String? tripType;
  Carpooling? carpooling;
  VehicleType? vehicleType;
  TripLocationLatLong? currentTripLocation;
  TripLocationLatLong? finalTripLocation;
  String? id;

  /// Constructor de la clase `DataDto`.
  DataDto({
    this.routeInformation,
    this.dateTimeStart,
    this.dateTimeEnd,
    this.tripValidated,
    this.tripType,
    this.carpooling,
    this.vehicleType,
    this.currentTripLocation,
    this.finalTripLocation,
    this.id,
  });

  /// Método para convertir JSON a modelo.
  factory DataDto.fromJson(Map<String, dynamic> json) => DataDto(
        routeInformation: RouteInformation.fromJson(json["routeInformation"]),
        dateTimeStart: json["dateTimeStart"],
        dateTimeEnd: json["dateTimeEnd"],
        tripValidated: json["tripValidated"],
        tripType: json["tripType"],
        carpooling: Carpooling.fromJson(json["carpooling"]),
        vehicleType: VehicleType.fromJson(json["vehicleType"]),
        currentTripLocation:
            TripLocationLatLong.fromJson(json["currentTripLocation"]),
        finalTripLocation:
            TripLocationLatLong.fromJson(json["finalTripLocation"]),
        id: json["id"],
      );

  /// Método para convertir el modelo a JSON.
  Map<String, dynamic> toJson() => {
        "routeInformation": routeInformation?.toJson(),
        "dateTimeStart": dateTimeStart,
        "dateTimeEnd": dateTimeEnd,
        "tripValidated": tripValidated,
        "tripType": tripType,
        "carpooling": carpooling?.toJson(),
        "vehicleType": vehicleType?.toJson(),
        "currentTripLocation": currentTripLocation?.toJson(),
        "finalTripLocation": finalTripLocation?.toJson(),
        "id": id,
      };
}

/// Modelo que representa una ubicación con latitud y longitud.
///
/// ### Propiedades:
/// - **`latitude`**: Latitud de la ubicación.
/// - **`longitude`**: Longitud de la ubicación.
/// - **`adress`**: Dirección de la ubicación.
class TripLocationLatLong {
  double latitude;
  double longitude;
  String adress;

  /// Constructor de la clase `TripLocationLatLong`.
  TripLocationLatLong({
    required this.latitude,
    required this.longitude,
    required this.adress,
  });

  /// Método para convertir JSON a modelo.
  factory TripLocationLatLong.fromJson(Map<String, dynamic> json) =>
      TripLocationLatLong(
        latitude: json["latitude"]?.toDouble(),
        longitude: json["longitude"]?.toDouble(),
        adress: json["adress"],
      );

  /// Método para convertir el modelo a JSON.
  Map<String, dynamic> toJson() => {
        "latitude": latitude,
        "longitude": longitude,
        "adress": adress,
      };
}

/// Modelo que representa la información de la ruta.
///
/// ### Propiedades:
/// - **`userId`**: Identificador del usuario.
/// - **`email`**: Correo electrónico del usuario.
class RouteInformation {
  String userId;
  String email;

  /// Constructor de la clase `RouteInformation`.
  RouteInformation({
    required this.userId,
    required this.email,
  });

  /// Método para convertir JSON a modelo.
  factory RouteInformation.fromJson(Map<String, dynamic> json) =>
      RouteInformation(
        userId: json["userId"],
        email: json["email"],
      );

  /// Método para convertir el modelo a JSON.
  Map<String, dynamic> toJson() => {
        "userId": userId,
        "email": email,
      };
}

/// Modelo que representa los detalles del viaje compartido.
///
/// ### Propiedades:
/// - **`tripSharedId`**: Identificador del viaje compartido.
class Carpooling {
  String? tripSharedId;

  /// Constructor de la clase `Carpooling`.
  Carpooling({
    this.tripSharedId,
  });

  /// Método para convertir JSON a modelo.
  factory Carpooling.fromJson(Map<String, dynamic> json) => Carpooling(
        tripSharedId: json["tripSharedId"],
      );

  /// Método para convertir el modelo a JSON.
  Map<String, dynamic> toJson() => {
        "tripSharedId": tripSharedId,
      };
}

/// Modelo que representa el tipo de vehículo.
///
/// ### Propiedades:
/// - **`vehicleTypeId`**: Identificador del tipo de vehículo.
/// - **`transportationName`**: Nombre del transporte.
/// - **`transportationPoints`**: Puntos asociados al transporte.
class VehicleType {
  String vehicleTypeId;
  String transportationName;
  double transportationPoints;

  /// Constructor de la clase `VehicleType`.
  VehicleType({
    required this.vehicleTypeId,
    required this.transportationName,
    required this.transportationPoints,
  });

  /// Método para convertir JSON a modelo.
  factory VehicleType.fromJson(Map<String, dynamic> json) => VehicleType(
        vehicleTypeId: json["vehicleTypeId"],
        transportationName: json["transportationName"],
        transportationPoints: json["transportationPoints"],
      );

  /// Método para convertir el modelo a JSON.
  Map<String, dynamic> toJson() => {
        "vehicleTypeId": vehicleTypeId,
        "transportationName": transportationName,
        "transportationPoints": transportationPoints,
      };
}
