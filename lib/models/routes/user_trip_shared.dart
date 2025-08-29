/// Modelo que representa los detalles de un usuario en un viaje compartido.
///
/// Este modelo incluye información sobre el usuario, como su identificación,
/// nombre, correo electrónico, estado y el punto de encuentro asociado.
///
/// ### Propiedades:
/// - **`userId`**: Identificador único del usuario.
/// - **`telephone`**: Teléfono del usuario.
/// - **`userName`**: Nombre del usuario.
/// - **`email`**: Correo electrónico del usuario.
/// - **`state`**: Estado del usuario en el viaje.
/// - **`meetingPoint`**: Punto de encuentro del usuario.
///
/// ### Métodos:
/// - **`fromJson`**: Crea una instancia de `UserDetails` a partir de un mapa JSON.
class UserDetails {
  /// Identificador único del usuario.
  final String userId;

  /// Teléfono del usuario.
  final String telephone;

  /// Nombre del usuario.
  final String userName;

  /// Correo electrónico del usuario.
  final String email;

  /// Estado del usuario en el viaje.
  final String state;

  /// Punto de encuentro del usuario.
  final MeetingPoint meetingPoint;

  /// Constructor de la clase `UserDetails`.
  UserDetails({
    required this.userId,
    required this.telephone,
    required this.userName,
    required this.email,
    required this.state,
    required this.meetingPoint,
  });

  /// Método para convertir JSON a modelo.
  factory UserDetails.fromJson(Map<String, dynamic> json) {
    return UserDetails(
      userId: json['userId'] ?? '',
      telephone: json['telephone'] ?? '',
      userName: json['userName'] ?? '',
      email: json['email'] ?? '',
      state: json['state'] ?? '',
      meetingPoint: MeetingPoint.fromJson(json['meetingPoint'] ?? {}),
    );
  }
}

/// Modelo que representa un punto de encuentro.
///
/// Este modelo incluye información sobre la ubicación del punto de encuentro,
/// como su latitud, longitud y dirección.
///
/// ### Propiedades:
/// - **`latitude`**: Latitud del punto de encuentro.
/// - **`longitude`**: Longitud del punto de encuentro.
/// - **`adress`**: Dirección del punto de encuentro.
///
/// ### Métodos:
/// - **`fromJson`**: Crea una instancia de `MeetingPoint` a partir de un mapa JSON.
class MeetingPoint {
  /// Latitud del punto de encuentro.
  final double latitude;

  /// Longitud del punto de encuentro.
  final double longitude;

  /// Dirección del punto de encuentro.
  final String adress;

  /// Constructor de la clase `MeetingPoint`.
  MeetingPoint({
    required this.latitude,
    required this.longitude,
    required this.adress,
  });

  /// Método para convertir JSON a modelo.
  factory MeetingPoint.fromJson(Map<String, dynamic> json) {
    return MeetingPoint(
      latitude: json['latitude']?.toDouble() ?? 0.0,
      longitude: json['longitude']?.toDouble() ?? 0.0,
      adress: json['adress'] ?? '',
    );
  }
}
