/// Modelo que representa un viaje de teletrabajo.
///
/// Este modelo incluye información sobre un viaje de teletrabajo, como el identificador del viaje,
/// los puntos obtenidos y el tipo de viaje.
///
/// ### Propiedades:
/// - **`tripId`**: Identificador único del viaje.
/// - **`points`**: Puntos obtenidos durante el viaje.
/// - **`type`**: Tipo de viaje.
///
/// ### Métodos:
/// - **`fromJson`**: Crea una instancia de `TripTeletrabajoModel` a partir de un mapa JSON.
/// - **`toJson`**: Convierte una instancia de `TripTeletrabajoModel` en un mapa JSON.
class TripTeletrabajoModel {
  /// Identificador único del viaje.
  final String tripId;

  /// Puntos obtenidos durante el viaje.
  final double points;

  /// Tipo de viaje.
  final int type;

  /// Constructor de la clase `TripTeletrabajoModel`.
  TripTeletrabajoModel({
    required this.tripId,
    required this.points,
    required this.type,
  });

  /// Método para convertir JSON a modelo.
  factory TripTeletrabajoModel.fromJson(Map<String, dynamic> json) {
    return TripTeletrabajoModel(
      tripId: json['tripId'],
      type: json['type'] ?? 0,
      points: json['points'] ?? 0,
    );
  }

  /// Método para convertir el modelo a JSON.
  Map<String, dynamic> toJson() {
    return {
      'tripId': tripId,
      'type': type,
      'points': points,
    };
  }
}
