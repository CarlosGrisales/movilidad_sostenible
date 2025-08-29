/// Modelo que representa una notificación en el sistema.
///
/// Este modelo incluye información sobre el estado de la respuesta y los datos
/// de las notificaciones asociadas.
///
/// ### Propiedades:
/// - **`statusCode`**: Código de estado de la respuesta.
/// - **`isSuccess`**: Indica si la respuesta fue exitosa.
/// - **`data`**: Lista de datos de las notificaciones.
///
/// ### Métodos:
/// - **`fromJson`**: Crea una instancia de `NotificationModel` a partir de un mapa JSON.
/// - **`toJson`**: Convierte una instancia de `NotificationModel` en un mapa JSON.
class NotificationModel {
  /// Código de estado de la respuesta.
  int? statusCode;

  /// Indica si la respuesta fue exitosa.
  bool? isSuccess;

  /// Lista de datos de las notificaciones.
  List<NotificationData>? data;

  /// Constructor de la clase `NotificationModel`.
  NotificationModel({
    this.statusCode,
    this.isSuccess,
    this.data,
  });

  /// Método para convertir JSON a modelo.
  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    return NotificationModel(
      statusCode: json['statusCode'],
      isSuccess: json['isSuccess'],
      data: (json['data'] as List)
          .map((item) => NotificationData.fromJson(item))
          .toList(),
    );
  }

  /// Método para convertir el modelo a JSON.
  Map<String, dynamic> toJson() {
    return {'statusCode': statusCode, 'isSuccess': isSuccess, 'date': data};
  }
}

/// Modelo que representa los datos de una notificación.
///
/// ### Propiedades:
/// - **`id`**: Identificador único de la notificación.
/// - **`detail`**: Detalles de la notificación.
/// - **`header`**: Encabezado de la notificación.
/// - **`body`**: Cuerpo de la notificación.
/// - **`recipients`**: Información de los destinatarios.
/// - **`statusNotification`**: Estado de la notificación.
/// - **`additionalData`**: Datos adicionales asociados.
/// - **`sendDate`**: Fecha de envío de la notificación.
///
/// ### Métodos:
/// - **`fromJson`**: Crea una instancia de `NotificationData` a partir de un mapa JSON.
/// - **`toJson`**: Convierte una instancia de `NotificationData` en un mapa JSON.
class NotificationData {
  /// Identificador único de la notificación.
  String? id;

  /// Detalles de la notificación.
  Detail? detail;

  /// Encabezado de la notificación.
  Header? header;

  /// Cuerpo de la notificación.
  Body? body;

  /// Información de los destinatarios.
  Recipients? recipients;

  /// Estado de la notificación.
  String? statusNotification;

  /// Datos adicionales asociados.
  Map<String, dynamic>? additionalData;

  /// Fecha de envío de la notificación.
  String? sendDate;

  /// Constructor de la clase `NotificationData`.
  NotificationData({
    this.id,
    this.detail,
    this.header,
    this.body,
    this.recipients,
    this.statusNotification,
    this.additionalData,
    this.sendDate,
  });

  /// Método para convertir JSON a modelo.
  factory NotificationData.fromJson(Map<String, dynamic> json) {
    return NotificationData(
      id: json['id'],
      detail: Detail.fromJson(json['detail']),
      header: Header.fromJson(json['header']),
      body: Body.fromJson(json['body']),
      recipients: Recipients.fromJson(json['recipients']),
      statusNotification: json['statusNotification'],
      additionalData: json['data'],
      sendDate: json['additionalData'],
    );
  }

  /// Método para convertir el modelo a JSON.
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'detail': detail,
      'header': header,
      'body': body,
      'recipients': recipients,
      'statusNotification': statusNotification,
      'data': additionalData,
      'additionalData': additionalData
    };
  }
}

/// Modelo que representa los detalles de una notificación.
///
/// ### Propiedades:
/// - **`type`**: Tipo de la notificación.
/// - **`typeNotification`**: Descripción del tipo de notificación.
///
/// ### Métodos:
/// - **`fromJson`**: Crea una instancia de `Detail` a partir de un mapa JSON.
/// - **`toJson`**: Convierte una instancia de `Detail` en un mapa JSON.
class Detail {
  /// Tipo de la notificación.
  int? type;

  /// Descripción del tipo de notificación.
  String? typeNotification;

  /// Constructor de la clase `Detail`.
  Detail({this.type, this.typeNotification});

  /// Método para convertir JSON a modelo.
  factory Detail.fromJson(Map<String, dynamic> json) => Detail(
        type: json["type"],
        typeNotification: json["typeNotification"],
      );

  /// Método para convertir el modelo a JSON.
  Map<String, dynamic> toJson() => {
        "type": type,
        "typeNotification": typeNotification,
      };
}

/// Modelo que representa el encabezado de una notificación.
///
/// ### Propiedades:
/// - **`title`**: Título de la notificación.
/// - **`subtitle`**: Subtítulo de la notificación.
///
/// ### Métodos:
/// - **`fromJson`**: Crea una instancia de `Header` a partir de un mapa JSON.
/// - **`toJson`**: Convierte una instancia de `Header` en un mapa JSON.
class Header {
  /// Título de la notificación.
  String? title;

  /// Subtítulo de la notificación.
  String? subtitle;

  /// Constructor de la clase `Header`.
  Header({this.title, this.subtitle});

  /// Método para convertir JSON a modelo.
  factory Header.fromJson(Map<String, dynamic> json) {
    return Header(
      title: json['title'],
      subtitle: json['subtitle'],
    );
  }

  /// Método para convertir el modelo a JSON.
  Map<String, dynamic> toJson() {
    return {'title': title, 'subtitle': subtitle};
  }
}

/// Modelo que representa el cuerpo de una notificación.
///
/// ### Propiedades:
/// - **`content`**: Contenido del cuerpo de la notificación.
///
/// ### Métodos:
/// - **`fromJson`**: Crea una instancia de `Body` a partir de un mapa JSON.
/// - **`toJson`**: Convierte una instancia de `Body` en un mapa JSON.
class Body {
  /// Contenido del cuerpo de la notificación.
  String? content;

  /// Constructor de la clase `Body`.
  Body({this.content});

  /// Método para convertir JSON a modelo.
  factory Body.fromJson(Map<String, dynamic> json) {
    return Body(
      content: json['content'],
    );
  }

  /// Método para convertir el modelo a JSON.
  Map<String, dynamic> toJson() {
    return {'content': content};
  }
}

/// Modelo que representa los destinatarios de una notificación.
///
/// ### Propiedades:
/// - **`userId`**: Identificador del usuario.
/// - **`email`**: Correo electrónico del destinatario.
/// - **`readStatus`**: Estado de lectura de la notificación.
///
/// ### Métodos:
/// - **`fromJson`**: Crea una instancia de `Recipients` a partir de un mapa JSON.
/// - **`toJson`**: Convierte una instancia de `Recipients` en un mapa JSON.
class Recipients {
  /// Identificador del usuario.
  String? userId;

  /// Correo electrónico del destinatario.
  String? email;

  /// Estado de lectura de la notificación.
  String? readStatus;

  /// Constructor de la clase `Recipients`.
  Recipients({this.userId, this.email, this.readStatus});

  /// Método para convertir JSON a modelo.
  factory Recipients.fromJson(Map<String, dynamic> json) {
    return Recipients(
      userId: json['userId'],
      email: json['email'],
      readStatus: json['readStatus'],
    );
  }

  /// Método para convertir el modelo a JSON.
  Map<String, dynamic> toJson() {
    return {'userId': userId, 'email': email, 'readStatus': readStatus};
  }
}
