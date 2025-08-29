/// Modelo que representa la información personal inicial del usuario.
///
/// Este modelo incluye datos básicos como el nombre, apellido, fecha de nacimiento,
/// prefijo telefónico, número de teléfono y género del usuario.
class FirstInformationModel {
  /// Identificador único del usuario.
  String userId;

  /// Nombre del usuario.
  String name;

  /// Apellido del usuario.
  String lastName;

  /// Fecha de nacimiento del usuario.
  String birthDate;

  /// Prefijo telefónico del usuario.
  String prefix;

  /// Número de teléfono del usuario.
  String phone;

  /// Identificador del género del usuario.
  String genderId;

  /// Constructor de la clase `FirstInformationModel`.
  FirstInformationModel({
    required this.userId,
    required this.name,
    required this.lastName,
    required this.birthDate,
    required this.prefix,
    required this.phone,
    required this.genderId,
  });
}

/// Modelo que representa la información laboral del usuario.
///
/// Este modelo incluye datos relacionados con la dirección, sede, zona,
/// dependencia, estado, ciudad, días laborales y aceptación de términos.
class WorkInformationModel {
  /// Dirección del usuario.
  String direccion;

  /// Identificador de la sede asociada al usuario.
  String sedeId;

  /// Identificador de la zona asociada al usuario.
  String zoneId;

  /// Identificador de la dependencia asociada al usuario.
  String dependenciaId;

  /// Identificador del estado asociado al usuario.
  String estadoId;

  /// Identificador de la ciudad asociada al usuario.
  String ciudadId;

  /// Lista de días laborales del usuario.
  List<String> worksDays;

  /// Indica si el usuario aceptó los términos.
  bool terminos;

  /// Indica si el usuario aceptó el tratamiento de datos personales.
  bool datosPersonles;

  /// Constructor de la clase `WorkInformationModel`.
  WorkInformationModel({
    required this.direccion,
    required this.sedeId,
    required this.zoneId,
    required this.dependenciaId,
    required this.worksDays,
    required this.estadoId,
    required this.ciudadId,
    required this.terminos,
    required this.datosPersonles,
  });
}

/// Modelo que representa la información del transporte usual del usuario.
///
/// Este modelo incluye el identificador del transporte usual del usuario.
class VehicleInformationModel {
  /// Identificador del transporte usual del usuario.
  String usualTranportationId;

  /// Constructor de la clase `VehicleInformationModel`.
  VehicleInformationModel({
    required this.usualTranportationId,
  });
}
