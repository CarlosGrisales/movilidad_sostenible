import 'dart:convert';

import '../manegement/headquarter_model.dart';

/// Convierte una cadena JSON en un objeto `UserProfile`.
///
/// [str]: Cadena JSON que representa los datos del perfil del usuario.
///
/// Retorna:
/// - Una instancia de `UserProfile` con los datos parseados.
UserProfile userProfileFromJson(String str) =>
    UserProfile.fromJson(json.decode(str));

/// Convierte un objeto `UserProfile` en una cadena JSON.
///
/// [data]: Objeto `UserProfile` que se desea convertir.
///
/// Retorna:
/// - Una cadena JSON que representa los datos del perfil del usuario.
String userProfileToJson(UserProfile data) => json.encode(data.toJson());

/// Modelo que representa el perfil de un usuario.
class UserProfile {
  /// Identificador único del usuario.
  String id;

  /// Indica si el usuario es administrador.
  bool? isAdministrator;

  /// Indica si el usuario es un usuario regular.
  bool? isUser;

  /// Fecha de creación del perfil.
  String? creationDate;

  /// Información del cliente asociado al usuario.
  Client client;

  /// Lista de vehículos asociados al usuario.
  List<dynamic>? vehicles;

  /// Transporte usual del usuario.
  UsualTransportation? usualTransportation;

  /// Sede del cliente asociada al usuario.
  HeadquartersModel clientHeadquarters;

  /// Zona geográfica del usuario.
  HeadquarterZoneModel userZone;

  /// Género del usuario.
  GenderUser genderUser;

  /// Correo electrónico del usuario.
  String email;

  /// Nombre del usuario.
  String userName;

  /// Apellido del usuario.
  String userLastname;

  /// Indica si el usuario es operador.
  bool? isOperator;

  /// Días laborales del usuario.
  List<String> daysWorkWeek;

  /// Dirección del usuario.
  String address;

  /// Fecha de nacimiento del usuario.
  String birthDate;

  /// Número de teléfono del usuario.
  String telephoneNumber;

  /// Idioma preferido del usuario.
  String language;

  /// Prefijo telefónico del usuario.
  String telephonePrefix;

  /// Constructor de la clase `UserProfile`.
  UserProfile({
    required this.id,
    this.isAdministrator,
    this.isUser,
    this.creationDate,
    required this.client,
    this.vehicles,
    required this.usualTransportation,
    required this.clientHeadquarters,
    required this.userZone,
    required this.genderUser,
    required this.email,
    required this.userName,
    required this.userLastname,
    this.isOperator,
    required this.daysWorkWeek,
    required this.address,
    required this.birthDate,
    required this.telephoneNumber,
    required this.language,
    required this.telephonePrefix,
  });

  /// Crea una instancia de `UserProfile` a partir de un mapa JSON.
  factory UserProfile.fromJson(Map<String, dynamic> json) => UserProfile(
        id: json["id"],
        isAdministrator: json["isAdministrator"] ?? false,
        isUser: json["isUser"] ?? false,
        creationDate: json["creationDate"] ?? "",
        client: Client.fromJson(json["client"]),
        vehicles: json["vehicles"] != null
            ? List<dynamic>.from(json["vehicles"].map((x) => x))
            : [],
        usualTransportation: json["usualTransportation"] != null
            ? UsualTransportation.fromJson(json["usualTransportation"])
            : null,
        clientHeadquarters:
            HeadquartersModel.fromJson(json["clientHeadquarters"]),
        userZone: HeadquarterZoneModel.fromJson(json["userZone"]),
        genderUser: GenderUser.fromJson(json["genderUser"]),
        email: json["email"],
        userName: json["userName"],
        userLastname: json["userLastname"],
        isOperator: json["isOperator"] ?? false,
        daysWorkWeek: List<String>.from(json["daysWorkWeek"].map((x) => x)),
        address: json["address"],
        birthDate: json["birthDate"],
        telephoneNumber: json["telephoneNumber"],
        language: json["language"],
        telephonePrefix: json["telephonePrefix"],
      );

  /// Convierte un objeto `UserProfile` en un mapa JSON.
  Map<String, dynamic> toJson() => {
        "id": id,
        "isAdministrator": isAdministrator,
        "isUser": isUser,
        "creationDate": creationDate,
        "client": client.toJson(),
        "vehicles": List<dynamic>.from(vehicles?.map((x) => x) ?? []),
        "usualTransportation": usualTransportation?.toJson(),
        "clientHeadquarters": clientHeadquarters.toJson(),
        "userZone": userZone.toJson(),
        "genderUser": genderUser.toJson(),
        "email": email,
        "userName": userName,
        "userLastname": userLastname,
        "isOperator": isOperator,
        "daysWorkWeek": List<dynamic>.from(daysWorkWeek.map((x) => x)),
        "address": address,
        "birthDate": birthDate,
        "telephoneNumber": telephoneNumber,
        "language": language,
        "telephonePrefix": telephonePrefix,
      };
}

/// Modelo que representa la información del cliente.
class Client {
  /// Identificador único del cliente.
  String clientId;

  /// Razón social del cliente.
  String socialReason;

  /// Constructor de la clase `Client`.
  Client({
    required this.clientId,
    required this.socialReason,
  });

  /// Crea una instancia de `Client` a partir de un mapa JSON.
  factory Client.fromJson(Map<String, dynamic> json) => Client(
        clientId: json["clientId"],
        socialReason: json["socialReason"],
      );

  /// Convierte un objeto `Client` en un mapa JSON.
  Map<String, dynamic> toJson() => {
        "clientId": clientId,
        "socialReason": socialReason,
      };
}

/// Modelo que representa el género del usuario.
class GenderUser {
  /// Identificador único del género.
  String genderUserId;

  /// Nombre del género.
  String name;

  /// URL del icono asociado al género.
  String urlIcon;

  /// Constructor de la clase `GenderUser`.
  GenderUser({
    required this.genderUserId,
    required this.name,
    required this.urlIcon,
  });

  /// Crea una instancia de `GenderUser` a partir de un mapa JSON.
  factory GenderUser.fromJson(Map<String, dynamic> json) => GenderUser(
        genderUserId: json["genderUserId"],
        name: json["name"],
        urlIcon: json["urlIcon"],
      );

  /// Convierte un objeto `GenderUser` en un mapa JSON.
  Map<String, dynamic> toJson() => {
        "genderUserId": genderUserId,
        "name": name,
        "urlIcon": urlIcon,
      };
}

/// Modelo que representa el transporte usual del usuario.
class UsualTransportation {
  /// Identificador único del transporte.
  String transportationId;

  /// Nombre del transporte.
  String transportationName;

  /// Constructor de la clase `UsualTransportation`.
  UsualTransportation({
    required this.transportationId,
    required this.transportationName,
  });

  /// Crea una instancia de `UsualTransportation` a partir de un mapa JSON.
  factory UsualTransportation.fromJson(Map<String, dynamic> json) =>
      UsualTransportation(
        transportationId: json["transportationId"] ?? "defaultId",
        transportationName: json["transportationName"] ?? "defaultName",
      );

  /// Convierte un objeto `UsualTransportation` en un mapa JSON.
  Map<String, dynamic> toJson() => {
        "transportationId": transportationId,
        "transportationName": transportationName,
      };
}
