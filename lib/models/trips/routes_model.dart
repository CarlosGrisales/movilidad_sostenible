import 'dart:convert';

/// Modelo que representa las rutas.
///
/// Este modelo incluye información sobre las rutas, como duración, distancia,
/// consumo de combustible, emisiones y trazado de la ruta.
///
/// ### Métodos:
/// - **`routesFromJson`**: Convierte una cadena JSON en un objeto `Routes`.
/// - **`routesToJson`**: Convierte un objeto `Routes` en una cadena JSON.
Routes routesFromJson(String str) => Routes.fromJson(json.decode(str));

String routesToJson(Routes data) => json.encode(data.toJson());

/// Modelo que representa una ruta.
///
/// ### Propiedades:
/// - **`statusCode`**: Código de estado de la respuesta.
/// - **`isSuccess`**: Indica si la respuesta fue exitosa.
/// - **`data`**: Detalles de la ruta.
class Routes {
  /// Código de estado de la respuesta.
  int statusCode;

  /// Indica si la respuesta fue exitosa.
  bool isSuccess;

  /// Detalles de la ruta.
  Data data;

  /// Constructor de la clase `Routes`.
  Routes({
    required this.statusCode,
    required this.isSuccess,
    required this.data,
  });

  /// Método para crear una copia de la instancia con valores actualizados.
  Routes copyWith({
    int? statusCode,
    bool? isSuccess,
    Data? data,
  }) =>
      Routes(
        statusCode: statusCode ?? this.statusCode,
        isSuccess: isSuccess ?? this.isSuccess,
        data: data ?? this.data,
      );

  /// Método para convertir JSON a modelo.
  factory Routes.fromJson(Map<String, dynamic> json) => Routes(
        statusCode: json["statusCode"],
        isSuccess: json["isSuccess"],
        data: Data.fromJson(json["data"]),
      );

  /// Método para convertir el modelo a JSON.
  Map<String, dynamic> toJson() => {
        "statusCode": statusCode,
        "isSuccess": isSuccess,
        "data": data.toJson(),
      };
}

/// Modelo que representa los detalles de una ruta.
///
/// ### Propiedades:
/// - **`durationMinutes`**: Duración de la ruta en minutos.
/// - **`distanceKilometers`**: Distancia de la ruta en kilómetros.
/// - **`startTime`**: Hora de inicio de la ruta.
/// - **`endTime`**: Hora de finalización de la ruta.
/// - **`fuel`**: Consumo de combustible.
/// - **`nox`**: Emisiones de óxidos de nitrógeno.
/// - **`pM25`**: Emisiones de partículas PM2.5.
/// - **`c02`**: Emisiones de CO2.
/// - **`polyline`**: Trazado de la ruta en formato codificado.
class Data {
  int durationMinutes;
  double distanceKilometers;
  String startTime;
  String endTime;
  double fuel;
  int nox;
  int pM25;
  int c02;
  String durationMinutesStr;
  String distanceKilometersStr;
  String startTimeStr;
  String endTimeStr;
  String fuelStr;
  String noxStr;
  String pM25Str;
  String c02Str;
  String polyline;

  /// Constructor de la clase `Data`.
  Data({
    required this.durationMinutes,
    required this.distanceKilometers,
    required this.startTime,
    required this.endTime,
    required this.fuel,
    required this.nox,
    required this.pM25,
    required this.c02,
    required this.durationMinutesStr,
    required this.distanceKilometersStr,
    required this.startTimeStr,
    required this.endTimeStr,
    required this.fuelStr,
    required this.noxStr,
    required this.pM25Str,
    required this.c02Str,
    required this.polyline,
  });

  /// Método para crear una copia de la instancia con valores actualizados.
  Data copyWith({
    int? durationMinutes,
    double? distanceKilometers,
    String? startTime,
    String? endTime,
    double? fuel,
    int? nox,
    int? pM25,
    int? c02,
    String? durationMinutesStr,
    String? distanceKilometersStr,
    String? startTimeStr,
    String? endTimeStr,
    String? fuelStr,
    String? noxStr,
    String? pM25Str,
    String? c02Str,
    String? polyline,
  }) =>
      Data(
        durationMinutes: durationMinutes ?? this.durationMinutes,
        distanceKilometers: distanceKilometers ?? this.distanceKilometers,
        startTime: startTime ?? this.startTime,
        endTime: endTime ?? this.endTime,
        fuel: fuel ?? this.fuel,
        nox: nox ?? this.nox,
        pM25: pM25 ?? this.pM25,
        c02: c02 ?? this.c02,
        durationMinutesStr: durationMinutesStr ?? this.durationMinutesStr,
        distanceKilometersStr:
            distanceKilometersStr ?? this.distanceKilometersStr,
        startTimeStr: startTimeStr ?? this.startTimeStr,
        endTimeStr: endTimeStr ?? this.endTimeStr,
        fuelStr: fuelStr ?? this.fuelStr,
        noxStr: noxStr ?? this.noxStr,
        pM25Str: pM25Str ?? this.pM25Str,
        c02Str: c02Str ?? this.c02Str,
        polyline: polyline ?? this.polyline,
      );

  /// Método para convertir JSON a modelo.
  factory Data.fromJson(Map<String, dynamic> json) => Data(
        durationMinutes: json["durationMinutes"],
        distanceKilometers: json["distanceKilometers"]?.toDouble(),
        startTime: json["startTime"],
        endTime: json["endTime"],
        fuel: json["fuel"]?.toDouble(),
        nox: json["nox"],
        pM25: json["pM25"],
        c02: json["c02"],
        durationMinutesStr: json["durationMinutesStr"],
        distanceKilometersStr: json["distanceKilometersStr"],
        startTimeStr: json["startTimeStr"],
        endTimeStr: json["endTimeStr"],
        fuelStr: json["fuelStr"],
        noxStr: json["noxStr"],
        pM25Str: json["pM25Str"],
        c02Str: json["c02Str"],
        polyline: json["polyline"],
      );

  /// Método para convertir el modelo a JSON.
  Map<String, dynamic> toJson() => {
        "durationMinutes": durationMinutes,
        "distanceKilometers": distanceKilometers,
        "startTime": startTime,
        "endTime": endTime,
        "fuel": fuel,
        "nox": nox,
        "pM25": pM25,
        "c02": c02,
        "durationMinutesStr": durationMinutesStr,
        "distanceKilometersStr": distanceKilometersStr,
        "startTimeStr": startTimeStr,
        "endTimeStr": endTimeStr,
        "fuelStr": fuelStr,
        "noxStr": noxStr,
        "pM25Str": pM25Str,
        "c02Str": c02Str,
        "polyline": polyline,
      };
}

/// Modelo que representa una coordenada geográfica.
///
/// ### Propiedades:
/// - **`latitude`**: Latitud de la coordenada.
/// - **`longitude`**: Longitud de la coordenada.
class GeoCoord {
  /// Latitud de la coordenada.
  final double latitude;

  /// Longitud de la coordenada.
  final double longitude;

  /// Constructor de la clase `GeoCoord`.
  const GeoCoord(double latitude, double longitude)
      : latitude =
            (latitude < -90.0 ? -90.0 : (90.0 < latitude ? 90.0 : latitude)),
        longitude = (longitude + 180.0) % 360.0 - 180.0;

  /// Método para crear una instancia de `GeoCoord` a partir de una lista.
  static GeoCoord fromList(List<num> list) => GeoCoord(
        list[0] as double,
        list[1] as double,
      );

  @override
  String toString() => '$runtimeType($latitude, $longitude)';

  @override
  bool operator ==(Object other) {
    return other is GeoCoord &&
        other.latitude == latitude &&
        other.longitude == longitude;
  }

  @override
  int get hashCode => latitude.hashCode + longitude.hashCode;
}
