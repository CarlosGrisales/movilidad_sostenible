/// Modelo que representa un mensaje push recibido por el sistema.
///
/// Este modelo incluye información detallada sobre el mensaje push, como su
/// identificador, título, cuerpo, fecha de envío, datos adicionales y una URL de imagen opcional.
///
/// ### Propiedades:
/// - **`messageId`**: Identificador único del mensaje push.
/// - **`title`**: Título del mensaje push.
/// - **`body`**: Cuerpo del mensaje push.
/// - **`sentDate`**: Fecha y hora en que se envió el mensaje.
/// - **`data`**: Datos adicionales asociados al mensaje (opcional).
/// - **`imageUrl`**: URL de una imagen asociada al mensaje (opcional).
///
/// ### Métodos:
/// - **`toString`**: Devuelve una representación en cadena del mensaje push.
///
/// ### Uso:
/// Este modelo se utiliza para manejar y representar los mensajes push recibidos
/// en la aplicación, permitiendo su visualización o procesamiento.
class PushMessage {
  final String messageId;
  final String title;
  final String body;
  final DateTime sentDate;
  final Map<String, dynamic>? data;
  final String? imageUrl;

  /// Constructor de la clase `PushMessage`.
  ///
  /// [messageId]: Identificador único del mensaje push.
  /// [title]: Título del mensaje push.
  /// [body]: Cuerpo del mensaje push.
  /// [sentDate]: Fecha y hora en que se envió el mensaje.
  /// [data]: Datos adicionales asociados al mensaje (opcional).
  /// [imageUrl]: URL de una imagen asociada al mensaje (opcional).
  PushMessage({
    required this.messageId,
    required this.title,
    required this.body,
    required this.sentDate,
    this.data,
    this.imageUrl,
  });

  /// Devuelve una representación en cadena del mensaje push.
  @override
  String toString() {
    return '''
    PushMessage{
      messageId: $messageId,
      title: $title,
      body: $body,
      sentDate: $sentDate,
      data: $data,
      imageUrl: $imageUrl
    }''';
  }
}
