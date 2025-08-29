import 'dart:convert';

/// Convierte un JSON en un objeto `Awards`.
///
/// [str]: Cadena JSON que representa los datos de premios.
///
/// Retorna:
/// - Un objeto `Awards` con los datos parseados.
Awards awardsFromJson(String str) => Awards.fromJson(json.decode(str));

/// Convierte un objeto `Awards` en una cadena JSON.
///
/// [data]: Objeto `Awards` que se desea convertir.
///
/// Retorna:
/// - Una cadena JSON que representa los datos de premios.
String awardsToJson(Awards data) => json.encode(data.toJson());

/// Modelo que representa una lista de premios.
class Awards {
  /// Lista de premios.
  List<Award> awards;

  /// Constructor de la clase `Awards`.
  ///
  /// [awards]: Lista de objetos `Award`.
  Awards({
    required this.awards,
  });

  /// Crea una instancia de `Awards` a partir de un mapa JSON.
  factory Awards.fromJson(Map<String, dynamic> json) => Awards(
        awards: List<Award>.from(json["awards"].map((x) => Award.fromJson(x))),
      );

  /// Convierte un objeto `Awards` en un mapa JSON.
  Map<String, dynamic> toJson() => {
        "awards": List<dynamic>.from(awards.map((x) => x.toJson())),
      };
}

/// Modelo que representa un premio individual.
class Award {
  /// Identificador único del premio.
  String id;

  /// Descripción del premio.
  String description;

  /// Puntos requeridos para obtener el premio.
  double pointsRequired;

  /// Estado del premio (activo o inactivo).
  bool state;

  /// Constructor de la clase `Award`.
  ///
  /// [id]: Identificador único del premio.
  /// [description]: Descripción del premio.
  /// [pointsRequired]: Puntos requeridos para obtener el premio.
  /// [state]: Estado del premio (activo o inactivo).
  Award({
    required this.id,
    required this.description,
    required this.pointsRequired,
    required this.state,
  });

  /// Crea una instancia de `Award` a partir de un mapa JSON.
  factory Award.fromJson(Map<String, dynamic> json) => Award(
        id: json["id"],
        description: json["description"],
        pointsRequired: json["pointsRequired"].toDouble(),
        state: json["state"],
      );

  /// Convierte un objeto `Award` en un mapa JSON.
  Map<String, dynamic> toJson() => {
        "id": id,
        "description": description,
        "pointsRequired": pointsRequired,
        "state": state,
      };
}
