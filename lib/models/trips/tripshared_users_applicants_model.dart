/// Modelo que representa los usuarios solicitantes de un viaje compartido.
///
/// Este modelo incluye información sobre los usuarios que han solicitado unirse a un viaje compartido,
/// como sus datos personales, direcciones y punto de encuentro.
///
/// ### Propiedades:
/// - **`tripSharedId`**: Identificador único del viaje compartido.
/// - **`userId`**: Identificador único del usuario.
/// - **`currentAddress`**: Dirección actual del usuario.
/// - **`finalAddress`**: Dirección final del usuario.
/// - **`telephone`**: Teléfono del usuario.
/// - **`userName`**: Nombre del usuario.
/// - **`email`**: Correo electrónico del usuario.
/// - **`state`**: Estado del usuario en el viaje.
/// - **`meetingPoint`**: Punto de encuentro del usuario.
class TripsharedUsersApplicants {
  /// Identificador único del viaje compartido.
  String tripSharedId;

  /// Identificador único del usuario.
  String userId;

  /// Dirección actual del usuario.
  String currentAddress;

  /// Dirección final del usuario.
  String finalAddress;

  /// Teléfono del usuario.
  String telephone;

  /// Nombre del usuario.
  String userName;

  /// Correo electrónico del usuario.
  String email;

  /// Estado del usuario en el viaje.
  String state;

  /// Punto de encuentro del usuario.
  MeetingPoints meetingPoint;

  /// Constructor de la clase `TripsharedUsersApplicants`.
  TripsharedUsersApplicants({
    required this.tripSharedId,
    required this.userId,
    required this.currentAddress,
    required this.finalAddress,
    required this.telephone,
    required this.userName,
    required this.email,
    required this.state,
    required this.meetingPoint,
  });
}

/// Modelo que representa un punto de encuentro.
///
/// ### Propiedades:
/// - **`latitude`**: Latitud del punto de encuentro.
/// - **`longitude`**: Longitud del punto de encuentro.
/// - **`adress`**: Dirección del punto de encuentro.
class MeetingPoints {
  /// Latitud del punto de encuentro.
  double latitude;

  /// Longitud del punto de encuentro.
  double longitude;

  /// Dirección del punto de encuentro.
  String adress;

  /// Constructor de la clase `MeetingPoints`.
  MeetingPoints({
    required this.latitude,
    required this.longitude,
    required this.adress,
  });
}
