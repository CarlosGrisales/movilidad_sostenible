/// Modelo que representa una sede.
///
/// Este modelo incluye información sobre la sede, como su identificador, nombre,
/// áreas asociadas y la zona de la sede.
class HeadquartersModel {
  /// Identificador único de la sede.
  final String headquartersId;

  /// Nombre de la sede.
  final String headquartersName;

  /// Lista de áreas asociadas a la sede.
  final List<AreaModel> areas;

  /// Zona de la sede (opcional).
  final HeadquarterZoneModel? headquartersZone;

  /// Constructor de la clase `HeadquartersModel`.
  HeadquartersModel({
    required this.headquartersId,
    required this.headquartersName,
    required this.areas,
    this.headquartersZone,
  });

  /// Método para convertir JSON a modelo.
  factory HeadquartersModel.fromJson(Map<String, dynamic> json) {
    return HeadquartersModel(
      headquartersId: json["headquartersId"],
      headquartersName: json["headquartersName"],
      areas: json["area"] is List
          ? List<AreaModel>.from(json["area"].map((x) => AreaModel.fromJson(x)))
          : [AreaModel.fromJson(json["area"])],
      headquartersZone: json["headquarterZone"] != null
          ? HeadquarterZoneModel.fromJson(json["headquarterZone"])
          : null,
    );
  }

  /// Constructor vacío para valores por defecto.
  factory HeadquartersModel.empty() {
    return HeadquartersModel(
      headquartersId: '',
      headquartersName: '',
      areas: [],
      headquartersZone: null,
    );
  }

  /// Método para convertir el modelo a JSON.
  Map<String, dynamic> toJson() => {
        "headquartersId": headquartersId,
        "headquartersName": headquartersName,
        "area": List<dynamic>.from(areas.map((x) => x.toJson())),
        "headquarterZone": headquartersZone?.toJson(),
      };
}

/// Modelo que representa un área asociada a una sede.
///
/// Este modelo incluye información sobre el área, como su identificador, nombre
/// y si está activa.
class AreaModel {
  /// Identificador único del área.
  String areaId;

  /// Nombre del área.
  String areaName;

  /// Indica si el área está activa (opcional).
  bool? isActive;

  /// Constructor de la clase `AreaModel`.
  AreaModel({
    required this.areaId,
    required this.areaName,
    this.isActive,
  });

  /// Método para convertir JSON a modelo.
  factory AreaModel.fromJson(Map<String, dynamic> json) => AreaModel(
        areaId: json["areaId"],
        areaName: json["areaName"],
        isActive: json.containsKey("isActive") ? json["isActive"] : null,
      );

  /// Constructor vacío para valores por defecto.
  factory AreaModel.empty() => AreaModel(
        areaId: '',
        areaName: '',
        isActive: null,
      );

  /// Método para convertir el modelo a JSON.
  Map<String, dynamic> toJson() => {
        "areaId": areaId,
        "areaName": areaName,
        "isActive": isActive,
      };
}

/// Modelo que representa la zona de una sede.
///
/// Este modelo incluye información sobre la zona, como su identificador, país
/// y estado asociado.
class HeadquarterZoneModel {
  /// Identificador único de la zona.
  String zoneId;

  /// Nombre del país asociado a la zona.
  String country;

  /// Estado asociado a la zona.
  CountryState countryState;

  /// Constructor de la clase `HeadquarterZoneModel`.
  HeadquarterZoneModel({
    required this.zoneId,
    required this.country,
    required this.countryState,
  });

  /// Método para convertir JSON a modelo.
  factory HeadquarterZoneModel.fromJson(Map<String, dynamic> json) =>
      HeadquarterZoneModel(
        zoneId: json["zoneId"],
        country: json["country"],
        countryState: CountryState.fromJson(json["countryState"]),
      );

  /// Constructor vacío para valores por defecto.
  factory HeadquarterZoneModel.empty() => HeadquarterZoneModel(
        zoneId: '',
        country: '',
        countryState: CountryState.empty(),
      );

  /// Método para convertir el modelo a JSON.
  Map<String, dynamic> toJson() => {
        "zoneId": zoneId,
        "country": country,
        "countryState": countryState.toJson(),
      };
}

/// Modelo que representa un estado asociado a una zona.
///
/// Este modelo incluye información sobre el estado, como su identificador, nombre
/// y las ciudades asociadas.
class CountryState {
  /// Identificador único del estado.
  String stateId;

  /// Nombre del estado.
  String state;

  /// Ciudades asociadas al estado.
  CityModel cities;

  /// Constructor de la clase `CountryState`.
  CountryState({
    required this.stateId,
    required this.state,
    required this.cities,
  });

  /// Método para convertir JSON a modelo.
  factory CountryState.fromJson(Map<String, dynamic> json) => CountryState(
        stateId: json["stateId"],
        state: json["state"],
        cities: json.containsKey("cities")
            ? CityModel.fromJson(json["cities"])
            : CityModel.fromJson(json["city"]),
      );

  /// Constructor vacío para valores por defecto.
  factory CountryState.empty() => CountryState(
        stateId: '',
        state: '',
        cities: CityModel.empty(),
      );

  /// Método para convertir el modelo a JSON.
  Map<String, dynamic> toJson() => {
        "stateId": stateId,
        "state": state,
        "cities": cities.toJson(),
      };
}

/// Modelo que representa una ciudad asociada a un estado.
///
/// Este modelo incluye información sobre la ciudad, como su identificador y nombre.
class CityModel {
  /// Identificador único de la ciudad.
  String cityId;

  /// Nombre de la ciudad.
  String cityName;

  /// Constructor de la clase `CityModel`.
  CityModel({
    required this.cityId,
    required this.cityName,
  });

  /// Método para convertir JSON a modelo.
  factory CityModel.fromJson(Map<String, dynamic> json) => CityModel(
        cityId: json["cityId"],
        cityName: json["cityName"],
      );

  /// Constructor vacío para valores por defecto.
  factory CityModel.empty() => CityModel(
        cityId: '',
        cityName: '',
      );

  /// Método para convertir el modelo a JSON.
  Map<String, dynamic> toJson() => {
        "cityId": cityId,
        "cityName": cityName,
      };
}
