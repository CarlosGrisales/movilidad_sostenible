/// Modelo que representa el ranking de un usuario en la campaña actual.
class Topincurrentcampaign {
  /// Nombre del usuario.
  String? name;

  /// Puntos acumulados por el usuario en la campaña actual.
  double? accumulatedPoints;

  /// Constructor de la clase `Topincurrentcampaign`.
  ///
  /// [name]: Nombre del usuario.
  /// [accumulatedPoints]: Puntos acumulados por el usuario.
  Topincurrentcampaign({
    this.name,
    this.accumulatedPoints,
  });

  /// Crea una instancia de `Topincurrentcampaign` a partir de un mapa JSON.
  ///
  /// [json]: Mapa JSON que contiene los datos del usuario.
  ///
  /// Retorna:
  /// - Una instancia de `Topincurrentcampaign` con los datos parseados.
  factory Topincurrentcampaign.fromJson(Map<String, dynamic> json) {
    return Topincurrentcampaign(
      name: json['name'],
      accumulatedPoints:
          double.tryParse(json['accumulatedPoints']?.toString() ?? ''),
    );
  }

  /// Convierte una instancia de `Topincurrentcampaign` en un mapa JSON.
  ///
  /// Retorna:
  /// - Un mapa JSON que representa los datos del usuario.
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'accumulatedPoints': accumulatedPoints,
    };
  }
}
