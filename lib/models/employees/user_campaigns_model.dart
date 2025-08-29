import 'dart:convert';

import 'awards_model.dart';
import '../manegement/headquarter_model.dart';

/// Convierte una cadena JSON en un objeto `CampaignData`.
CampaignData campaignDataFromJson(String str) =>
    CampaignData.fromJson(json.decode(str));

/// Convierte un objeto `CampaignData` en una cadena JSON.
String campaignDataToJson(CampaignData data) => json.encode(data.toJson());

/// Modelo que representa los datos de campañas de un usuario.
class CampaignData {
  /// Lista de campañas del usuario.
  List<UserCampaign> campaigns;

  /// Detalles de excepciones relacionadas con las campañas.
  ExceptionDetails exceptionDetails;

  /// Constructor de la clase `CampaignData`.
  CampaignData({required this.campaigns, required this.exceptionDetails});

  /// Crea una instancia de `CampaignData` a partir de un mapa JSON.
  factory CampaignData.fromJson(Map<String, dynamic> json) => CampaignData(
        campaigns: List<UserCampaign>.from(
            json["data"].map((x) => UserCampaign.fromJson(x))),
        exceptionDetails: ExceptionDetails.fromJson(json["exceptionDetails"]),
      );

  /// Convierte un objeto `CampaignData` en un mapa JSON.
  Map<String, dynamic> toJson() => {
        "campaigns": List<dynamic>.from(campaigns.map((x) => x.toJson())),
        "exceptionDetails": exceptionDetails.toJson(),
      };
}

/// Modelo que representa una campaña asociada a un usuario.
class UserCampaign {
  String id;
  User user;
  Campaign campaign;
  double accumulatedPoints;
  double accumulatedPointsRedemption;
  double? pointsAvailable;
  bool canRedeemAward;
  bool? isCampaignRedemption;
  bool? isCampaignRegular;
  bool? isCampaignDefault;

  /// Constructor de la clase `UserCampaign`.
  UserCampaign({
    required this.id,
    required this.user,
    required this.campaign,
    required this.accumulatedPoints,
    required this.accumulatedPointsRedemption,
    required this.canRedeemAward,
    this.pointsAvailable,
    this.isCampaignRedemption,
    this.isCampaignRegular,
    this.isCampaignDefault,
  });

  /// Crea una instancia de `UserCampaign` a partir de un mapa JSON.
  factory UserCampaign.fromJson(Map<String, dynamic> json) => UserCampaign(
        id: json["id"],
        user: User.fromJson(json["user"]),
        campaign: Campaign.fromJson(json["campaign"]),
        accumulatedPoints: json["accumulatedPoints"],
        accumulatedPointsRedemption: json["accumulatedPointsRedemption"],
        canRedeemAward: json['canRedeemAward'],
        pointsAvailable: json["pointsAvailable"],
        isCampaignRedemption: json["isCampaignRedemption"],
        isCampaignRegular: json["isCampaignRegular"],
        isCampaignDefault: json["isCampaignDefault"],
      );

  /// Convierte un objeto `UserCampaign` en un mapa JSON.
  Map<String, dynamic> toJson() => {
        "id": id,
        "user": user.toJson(),
        "campaign": campaign.toJson(),
        "accumulatedPoints": accumulatedPoints,
        "canRedeemAward": canRedeemAward,
      };
}

/// Modelo que representa una campaña.
class Campaign {
  String campaignId;
  ClientInfo clientInfo;
  String campaignName;
  HeadquarterZoneModel campaignZone;
  String dateStartRedemption;
  String dateEndRedemption;
  String dateStartCampaign;
  String dateEndCampaign;
  String dateStartPoints;
  String dateEndPoints;
  List<Award> awards;
  bool isActive;
  int redemptionLimit;
  bool redemption;

  /// Constructor de la clase `Campaign`.
  Campaign({
    required this.campaignId,
    required this.clientInfo,
    required this.campaignName,
    required this.campaignZone,
    required this.dateStartRedemption,
    required this.dateEndRedemption,
    required this.dateStartCampaign,
    required this.dateEndCampaign,
    required this.dateStartPoints,
    required this.dateEndPoints,
    required this.awards,
    required this.isActive,
    required this.redemptionLimit,
    required this.redemption,
  });

  /// Crea una instancia de `Campaign` a partir de un mapa JSON.
  factory Campaign.fromJson(Map<String, dynamic> json) => Campaign(
        campaignId: json["campaignId"],
        clientInfo: ClientInfo.fromJson(json["clientInfo"]),
        campaignName: json["campaignName"],
        campaignZone: HeadquarterZoneModel.fromJson(json["campaignZone"]),
        dateStartRedemption: json["dateStartRedemption"],
        dateEndRedemption: json["dateEndRedemption"],
        dateStartCampaign: json["dateStartCampaign"],
        dateEndCampaign: json["dateEndCampaign"],
        dateStartPoints: json["dateStartPoints"],
        dateEndPoints: json["dateEndPoints"],
        awards: List<Award>.from(json["awards"].map((x) => Award.fromJson(x))),
        isActive: json['isActive'],
        redemptionLimit: json["redemptionLimit"],
        redemption: json["redemption"],
      );

  /// Convierte un objeto `Campaign` en un mapa JSON.
  Map<String, dynamic> toJson() => {
        "campaignId": campaignId,
        "clientInfo": clientInfo.toJson(),
        "campaignName": campaignName,
        "campaignZone": campaignZone.toJson(),
        "dateStartRedemption": dateStartRedemption,
        "dateEndRedemption": dateEndRedemption,
        "dateStartCampaign": dateStartCampaign,
        "dateEndCampaign": dateEndCampaign,
        "dateStartPoints": dateStartPoints,
        "dateEndPoints": dateEndPoints,
      };
}

/// Modelo que representa la información del cliente.
class ClientInfo {
  String clientId;
  String email;

  /// Constructor de la clase `ClientInfo`.
  ClientInfo({
    required this.clientId,
    required this.email,
  });

  /// Crea una instancia de `ClientInfo` a partir de un mapa JSON.
  factory ClientInfo.fromJson(Map<String, dynamic> json) => ClientInfo(
        clientId: json["clientId"],
        email: json["email"],
      );

  /// Convierte un objeto `ClientInfo` en un mapa JSON.
  Map<String, dynamic> toJson() => {
        "clientId": clientId,
        "email": email,
      };
}

/// Modelo que representa un usuario.
class User {
  String userId;
  String email;
  String name;

  /// Constructor de la clase `User`.
  User({
    required this.userId,
    required this.email,
    required this.name,
  });

  /// Crea una instancia de `User` a partir de un mapa JSON.
  factory User.fromJson(Map<String, dynamic> json) => User(
        userId: json["userId"],
        email: json["email"],
        name: json["name"],
      );

  /// Convierte un objeto `User` en un mapa JSON.
  Map<String, dynamic> toJson() => {
        "userId": userId,
        "email": email,
        "name": name,
      };
}

/// Modelo que representa los detalles de excepciones.
class ExceptionDetails {
  String pointsNotAvailable;
  String maxRedemptionsReached;

  /// Constructor de la clase `ExceptionDetails`.
  ExceptionDetails({
    required this.pointsNotAvailable,
    required this.maxRedemptionsReached,
  });

  /// Crea una instancia de `ExceptionDetails` a partir de un mapa JSON.
  factory ExceptionDetails.fromJson(Map<String, dynamic> json) =>
      ExceptionDetails(
        pointsNotAvailable: json["pointsNotAvailable"],
        maxRedemptionsReached: json["maxRedemptionsReached"],
      );

  /// Convierte un objeto `ExceptionDetails` en un mapa JSON.
  Map<String, dynamic> toJson() => {
        "pointsNotAvailable": pointsNotAvailable,
        "maxRedemptionsReached": maxRedemptionsReached,
      };
}
