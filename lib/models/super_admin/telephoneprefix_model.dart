/// Modelo que representa un prefijo telefónico.
///
/// Este modelo incluye información sobre el prefijo telefónico, como el país asociado
/// y el identificador único.
///
/// ### Propiedades:
/// - **`id`**: Identificador único del prefijo.
/// - **`country`**: Nombre del país asociado al prefijo.
/// - **`prefix`**: Código de prefijo telefónico.
///
/// ### Constructor:
/// - **`PrefixModel`**: Inicializa una instancia de la clase con las propiedades `id`, `country` y `prefix`.
class PrefixModel {
  /// Identificador único del prefijo.
  final String? id;

  /// Nombre del país asociado al prefijo.
  final String? country;

  /// Código de prefijo telefónico.
  final String? prefix;

  /// Constructor de la clase `PrefixModel`.
  const PrefixModel({
    this.id,
    this.country,
    this.prefix,
  });

  /// Crea una instancia de `PrefixModel` a partir de un mapa JSON.
  factory PrefixModel.fromJson(Map<String, dynamic> json) {
    return PrefixModel(
      id: json['id'] as String?,
      country: json['country'] as String?,
      prefix: json['prefix'] as String?,
    );
  }

  /// Convierte un objeto `PrefixModel` en un mapa JSON.
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'country': country,
      'prefix': prefix,
    };
  }

  /// Crea una copia del objeto con valores modificados.
  PrefixModel copyWith({
    String? id,
    String? country,
    String? prefix,
  }) {
    return PrefixModel(
      id: id ?? this.id,
      country: country ?? this.country,
      prefix: prefix ?? this.prefix,
    );
  }
}
