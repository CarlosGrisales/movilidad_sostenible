/// Modelo que representa una predicción de lugar de Google.
///
/// Este modelo incluye información sobre un lugar sugerido por la API de Google Places,
/// como el identificador del lugar, el texto completo, el texto principal y el texto secundario.
///
/// ### Propiedades:
/// - **`placeId`**: Identificador único del lugar.
/// - **`fullText`**: Texto completo de la predicción.
/// - **`mainText`**: Texto principal de la predicción.
/// - **`secondaryText`**: Texto secundario de la predicción.
///
/// ### Métodos:
/// - **`fromJson`**: Crea una instancia de `GooglePrediction` a partir de un mapa JSON.
/// - **`toJson`**: Convierte una instancia de `GooglePrediction` en un mapa JSON.
class GooglePrediction {
  /// Identificador único del lugar.
  final String placeId;

  /// Texto completo de la predicción.
  final String fullText;

  /// Texto principal de la predicción.
  final String mainText;

  /// Texto secundario de la predicción.
  final String secondaryText;

  /// Constructor de la clase `GooglePrediction`.
  GooglePrediction({
    required this.placeId,
    required this.fullText,
    required this.mainText,
    required this.secondaryText,
  });

  /// Método para convertir JSON a modelo.
  factory GooglePrediction.fromJson(Map<String, dynamic> json) {
    return GooglePrediction(
      placeId: json['placeId'] ?? '',
      fullText: json['text']?['text'] ?? '',
      mainText: json['structuredFormat']?['mainText']?['text'] ?? '',
      secondaryText: json['structuredFormat']?['secondaryText']?['text'] ?? '',
    );
  }

  /// Método para convertir el modelo a JSON.
  Map<String, dynamic> toJson() => {
        'placeId': placeId,
        'text': {'text': fullText},
        'structuredFormat': {
          'mainText': {'text': mainText},
          'secondaryText': {'text': secondaryText},
        },
      };
}
