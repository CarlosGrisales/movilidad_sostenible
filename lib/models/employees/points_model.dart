/// Modelo que representa los puntos de un usuario.
class PointUser {
  /// Lista de puntajes acumulados por el usuario en diferentes campañas.
  List<UserScore>? userScores;

  /// Total de puntos acumulados por el usuario.
  double? totalPoints;

  /// Constructor de la clase `PointUser`.
  ///
  /// [userScores]: Lista de puntajes acumulados por el usuario.
  /// [totalPoints]: Total de puntos acumulados.
  PointUser({
    this.userScores,
    this.totalPoints,
  });
}

/// Modelo que representa el puntaje de un usuario en una campaña específica.
class UserScore {
  /// Identificador único de la campaña.
  String? campaignId;

  /// Nombre de la campaña.
  String? campaignName;

  /// Fecha de inicio de la campaña.
  String? dateStartCampaign;

  /// Fecha de finalización de la campaña.
  String? dateEndCampaign;

  /// Fecha límite para redimir puntos de la campaña.
  String? dateEndRedemption;

  /// Nombre del país asociado a la campaña.
  String? countryName;

  /// Nombre del estado asociado a la campaña.
  String? stateName;

  /// Nombre de la ciudad asociada a la campaña.
  String? cityName;

  /// Puntos acumulados por el usuario en la campaña.
  double? accumulatedPoints;

  /// Constructor de la clase `UserScore`.
  ///
  /// [campaignId]: Identificador único de la campaña.
  /// [campaignName]: Nombre de la campaña.
  /// [dateStartCampaign]: Fecha de inicio de la campaña.
  /// [dateEndCampaign]: Fecha de finalización de la campaña.
  /// [dateEndRedemption]: Fecha límite para redimir puntos.
  /// [countryName]: Nombre del país asociado.
  /// [stateName]: Nombre del estado asociado.
  /// [cityName]: Nombre de la ciudad asociada.
  /// [accumulatedPoints]: Puntos acumulados en la campaña.
  UserScore({
    this.campaignId,
    this.campaignName,
    this.dateStartCampaign,
    this.dateEndCampaign,
    this.dateEndRedemption,
    this.countryName,
    this.stateName,
    this.cityName,
    this.accumulatedPoints,
  });
}
