/// Modelo que representa una ruta empresarial.
///
/// Este modelo incluye información sobre las rutas empresariales, como su capacidad,
/// puntos de parada, trazado de la ruta y otros detalles relevantes.
///
/// ### Propiedades:
/// - **`id`**: Identificador único de la ruta.
/// - **`businessRouteId`**: Identificador empresarial de la ruta.
/// - **`capacityBusinessRoute`**: Capacidad total de la ruta.
/// - **`name`**: Nombre de la ruta.
/// - **`businessPoint`**: Punto empresarial asociado.
/// - **`spaceAvailable`**: Espacios disponibles en la ruta.
/// - **`durationMinutes`**: Duración estimada de la ruta en minutos.
/// - **`code`**: Código único de la ruta.
/// - **`locationsPointsStopsRoutes`**: Lista de puntos de parada.
/// - **`startTime`**: Hora de inicio de la ruta.
/// - **`endTime`**: Hora de finalización de la ruta.
/// - **`tracedRoute`**: Lista de puntos trazados de la ruta.
/// - **`locationOrigin`**: Ubicación de origen de la ruta.
/// - **`locationDestination`**: Ubicación de destino de la ruta.
/// - **`canStart`**: Indica si la ruta puede comenzar.
///
/// ### Métodos:
/// - **`fromJson`**: Crea una instancia de `BusinessRoute` a partir de un mapa JSON.
/// - **`toJson`**: Convierte una instancia de `BusinessRoute` en un mapa JSON.
class BusinessRoute {
  /// Identificador único de la ruta.
  String id;

  /// Identificador empresarial de la ruta.
  String businessRouteId;

  /// Capacidad total de la ruta.
  int capacityBusinessRoute;

  /// Nombre de la ruta.
  String name;

  /// Punto empresarial asociado.
  int businessPoint;

  /// Espacios disponibles en la ruta.
  int spaceAvailable;

  /// Duración estimada de la ruta en minutos.
  String durationMinutes;

  /// Código único de la ruta.
  String code;

  /// Lista de puntos de parada.
  final List<LocationsPointsStopsRoute> locationsPointsStopsRoutes;

  /// Hora de inicio de la ruta.
  final String startTime;

  /// Hora de finalización de la ruta.
  final String endTime;

  /// Lista de puntos trazados de la ruta.
  List<TracedRoute> tracedRoute;

  /// Ubicación de origen de la ruta.
  dynamic locationOrigin;

  /// Ubicación de destino de la ruta.
  dynamic locationDestination;

  /// Indica si la ruta puede comenzar.
  bool canStart = false;

  /// Constructor de la clase `BusinessRoute`.
  BusinessRoute({
    required this.id,
    required this.businessRouteId,
    required this.capacityBusinessRoute,
    required this.name,
    required this.businessPoint,
    required this.spaceAvailable,
    required this.durationMinutes,
    required this.code,
    required this.locationsPointsStopsRoutes,
    required this.startTime,
    required this.endTime,
    required this.tracedRoute,
    required this.canStart,
    this.locationOrigin,
    this.locationDestination,
  });

  /// Método para convertir JSON a modelo.
  factory BusinessRoute.fromJson(Map<String, dynamic> json) {
    return BusinessRoute(
      id: json["id"],
      businessRouteId: json["businessRouteId"],
      capacityBusinessRoute: json["capacityBusinessRoute"],
      name: json["name"],
      businessPoint: json["businessPoint"],
      spaceAvailable: json["spaceAvailable"],
      durationMinutes: json["durationMinutes"],
      code: json['code'],
      locationsPointsStopsRoutes: [],
      tracedRoute: List<TracedRoute>.from(
          json["tracedRoute"].map((x) => TracedRoute.fromJson(x))),
      canStart: json['canStart'] ?? false,
      startTime: json['startTime'],
      endTime: json['endTime'],
      locationOrigin: null,
      locationDestination: null,
    );
  }

  /// Método para convertir el modelo a JSON.
  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "businessRouteId": businessRouteId,
      "capacityBusinessRoute": capacityBusinessRoute,
      "name": name,
      "businessPoint": businessPoint,
      "spaceAvailable": spaceAvailable,
      "durationMinutes": durationMinutes,
      'locationsPointsStopsRoutes': locationsPointsStopsRoutes,
      "tracedRoute": List<dynamic>.from(tracedRoute.map((x) => x.toJson())),
      "canStart": canStart,
      'endTime': endTime
    };
  }
}

/// Modelo que representa un punto de parada en una ruta.
///
/// ### Propiedades:
/// - **`pointName`**: Nombre del punto.
/// - **`address`**: Dirección del punto.
/// - **`latitude`**: Latitud del punto.
/// - **`longitude`**: Longitud del punto.
/// - **`timePassageBus`**: Hora de paso del autobús.
/// - **`timeUntilNextStop`**: Tiempo hasta la siguiente parada.
///
/// ### Métodos:
/// - **`fromJson`**: Crea una instancia de `LocationsPointsStopsRoute` a partir de un mapa JSON.
/// - **`toJson`**: Convierte una instancia de `LocationsPointsStopsRoute` en un mapa JSON.
class LocationsPointsStopsRoute {
  /// Nombre del punto.
  final String pointName;

  /// Dirección del punto.
  final String address;

  /// Latitud del punto.
  final double latitude;

  /// Longitud del punto.
  final double longitude;

  /// Hora de paso del autobús.
  final String timePassageBus;

  /// Tiempo hasta la siguiente parada.
  final int timeUntilNextStop;

  /// Constructor de la clase `LocationsPointsStopsRoute`.
  LocationsPointsStopsRoute({
    required this.pointName,
    required this.address,
    required this.latitude,
    required this.longitude,
    required this.timePassageBus,
    required this.timeUntilNextStop,
  });

  /// Método para convertir JSON a modelo.
  factory LocationsPointsStopsRoute.fromJson(Map<String, dynamic> json) {
    return LocationsPointsStopsRoute(
      pointName: json['pointName'],
      address: json['address'],
      latitude: double.parse(json['latitude'].toString()),
      longitude: double.parse(json['longitude'].toString()),
      timePassageBus: json['timePassageBus'],
      timeUntilNextStop: int.parse(json['timeUntilNextStop'].toString()),
    );
  }

  /// Método para convertir el modelo a JSON.
  Map<String, dynamic> toJson() {
    return {
      'pointName': pointName,
      'address': address,
      'latitude': latitude,
      'longitude': longitude,
      'timePassageBus': timePassageBus,
      'timeUntilNextStop': timeUntilNextStop,
    };
  }
}

/// Modelo que representa una ubicación relevante.
///
/// ### Propiedades:
/// - **`address`**: Dirección de la ubicación.
/// - **`latitude`**: Latitud de la ubicación.
/// - **`longitude`**: Longitud de la ubicación.
///
/// ### Métodos:
/// - **`fromJson`**: Crea una instancia de `RelevantLocation` a partir de un mapa JSON.
/// - **`toJson`**: Convierte una instancia de `RelevantLocation` en un mapa JSON.
class RelevantLocation {
  /// Dirección de la ubicación.
  final String address;

  /// Latitud de la ubicación.
  final double latitude;

  /// Longitud de la ubicación.
  final double longitude;

  /// Constructor de la clase `RelevantLocation`.
  RelevantLocation({
    required this.address,
    required this.latitude,
    required this.longitude,
  });

  /// Método para convertir JSON a modelo.
  factory RelevantLocation.fromJson(Map<String, dynamic> json) {
    return RelevantLocation(
      address: json['address'],
      latitude: double.parse(json['latitude'].toString()),
      longitude: double.parse(json['longitude'].toString()),
    );
  }

  /// Método para convertir el modelo a JSON.
  Map<String, dynamic> toJson() {
    return {'address': address, 'latitude': latitude, 'longitude': longitude};
  }
}

/// Modelo que representa un punto trazado de una ruta.
///
/// ### Propiedades:
/// - **`latitude`**: Latitud del punto.
/// - **`longitude`**: Longitud del punto.
///
/// ### Métodos:
/// - **`fromJson`**: Crea una instancia de `TracedRoute` a partir de un mapa JSON.
/// - **`toJson`**: Convierte una instancia de `TracedRoute` en un mapa JSON.
class TracedRoute {
  /// Latitud del punto.
  double latitude;

  /// Longitud del punto.
  double longitude;

  /// Constructor de la clase `TracedRoute`.
  TracedRoute({
    required this.latitude,
    required this.longitude,
  });

  /// Método para convertir JSON a modelo.
  factory TracedRoute.fromJson(Map<String, dynamic> json) => TracedRoute(
        latitude: json["latitude"]?.toDouble(),
        longitude: json["longitude"]?.toDouble(),
      );

  /// Método para convertir el modelo a JSON.
  Map<String, dynamic> toJson() => {
        "latitude": latitude,
        "longitude": longitude,
      };
}
