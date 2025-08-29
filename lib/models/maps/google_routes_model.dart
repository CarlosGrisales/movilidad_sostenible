// To parse this JSON data, do
//
//     final googleRoutes = googleRoutesFromJson(jsonString);

import 'dart:convert';
import 'package:google_maps_flutter/google_maps_flutter.dart';

GoogleRoutes googleRoutesFromJson(String str) =>
    GoogleRoutes.fromJson(json.decode(str));

/// Modelo que representa las rutas obtenidas de Google Maps.
///
/// Este modelo incluye información sobre las rutas, sus detalles, las distancias,
/// duraciones y ubicaciones asociadas.
///
/// ### Propiedades:
/// - **`routes`**: Lista de rutas obtenidas.
///
/// ### Métodos:
/// - **`fromJson`**: Crea una instancia de `GoogleRoutes` a partir de un mapa JSON.
/// - **`toJson`**: Convierte una instancia de `GoogleRoutes` en un mapa JSON.
///
/// ### Uso:
/// Este modelo se utiliza para manejar y representar las rutas obtenidas
/// desde la API de Google Maps.
class GoogleRoutes {
  /// Lista de rutas obtenidas.
  List<Route> routes;

  /// Constructor de la clase `GoogleRoutes`.
  GoogleRoutes({
    required this.routes,
  });

  /// Método para convertir JSON a modelo.
  factory GoogleRoutes.fromJson(Map<String, dynamic> json) => GoogleRoutes(
        routes: (json["routes"] as List?)
                ?.map((x) => Route.fromJson(x ?? {}))
                .toList() ??
            [],
      );

  /// Método para convertir el modelo a JSON.
  Map<String, dynamic> toJson() => {
        "routes": routes.map((x) => x.toJson()).toList(),
      };
}

/// Modelo que representa una ruta específica.
///
/// Este modelo incluye información sobre las piernas de la ruta, la distancia
/// total y la duración total.
///
/// ### Propiedades:
/// - **`legs`**: Lista de piernas de la ruta.
/// - **`distanceMeters`**: Distancia total de la ruta en metros.
/// - **`duration`**: Duración total de la ruta.
///
/// ### Métodos:
/// - **`fromJson`**: Crea una instancia de `Route` a partir de un mapa JSON.
/// - **`toJson`**: Convierte una instancia de `Route` en un mapa JSON.
///
/// ### Uso:
/// Este modelo se utiliza para manejar y representar los detalles de una ruta.
class Route {
  /// Lista de piernas de la ruta.
  List<Leg> legs;

  /// Distancia total de la ruta en metros.
  int distanceMeters;

  /// Duración total de la ruta.
  String duration;

  /// Constructor de la clase `Route`.
  Route({
    required this.legs,
    required this.distanceMeters,
    required this.duration,
  });

  /// Método para convertir JSON a modelo.
  factory Route.fromJson(Map<String, dynamic> json) => Route(
        legs: (json["legs"] as List?)
                ?.map((x) => Leg.fromJson(x ?? {}))
                .toList() ??
            [],
        distanceMeters: json["distanceMeters"] ?? 0,
        duration: json["duration"] ?? "0s",
      );

  /// Método para convertir el modelo a JSON.
  Map<String, dynamic> toJson() => {
        "legs": legs.map((x) => x.toJson()).toList(),
        "distanceMeters": distanceMeters,
        "duration": duration,
      };
}

/// Modelo que representa una pierna de una ruta.
///
/// Este modelo incluye información sobre la distancia, duración, ubicaciones
/// de inicio y fin, y los pasos de la pierna.
///
/// ### Propiedades:
/// - **`distanceMeters`**: Distancia de la pierna en metros.
/// - **`duration`**: Duración de la pierna.
/// - **`staticDuration`**: Duración estática de la pierna.
/// - **`polyline`**: Polilínea codificada de la pierna.
/// - **`startLocation`**: Ubicación de inicio.
/// - **`endLocation`**: Ubicación de fin.
/// - **`steps`**: Lista de pasos de la pierna.
/// - **`localizedValues`**: Valores localizados de la pierna.
///
/// ### Métodos:
/// - **`fromJson`**: Crea una instancia de `Leg` a partir de un mapa JSON.
/// - **`toJson`**: Convierte una instancia de `Leg` en un mapa JSON.
///
/// ### Uso:
/// Este modelo se utiliza para manejar y representar los detalles de una pierna de una ruta.
class Leg {
  /// Distancia de la pierna en metros.
  int distanceMeters;

  /// Duración de la pierna.
  String duration;

  /// Duración estática de la pierna.
  String staticDuration;

  /// Polilínea codificada de la pierna.
  PolylineRoute polyline;

  /// Ubicación de inicio.
  LocationRoutes startLocation;

  /// Ubicación de fin.
  LocationRoutes endLocation;

  /// Lista de pasos de la pierna.
  List<Steps> steps;

  /// Valores localizados de la pierna.
  LegLocalizedValues localizedValues;

  /// Constructor de la clase `Leg`.
  Leg({
    required this.distanceMeters,
    required this.duration,
    required this.staticDuration,
    required this.polyline,
    required this.startLocation,
    required this.endLocation,
    required this.steps,
    required this.localizedValues,
  });

  /// Método para convertir JSON a modelo.
  factory Leg.fromJson(Map<String, dynamic> json) => Leg(
        distanceMeters: json["distanceMeters"] ?? 0,
        duration: json["duration"] ?? "0s",
        staticDuration: json["staticDuration"] ?? "0s",
        polyline: PolylineRoute.fromJson(json["polyline"] ?? {}),
        startLocation: LocationRoutes.fromJson(json["startLocation"] ?? {}),
        endLocation: LocationRoutes.fromJson(json["endLocation"] ?? {}),
        steps: (json["steps"] as List?)
                ?.map((x) => Steps.fromJson(x ?? {}))
                .toList() ??
            [],
        localizedValues:
            LegLocalizedValues.fromJson(json["localizedValues"] ?? {}),
      );

  /// Método para convertir el modelo a JSON.
  Map<String, dynamic> toJson() => {
        "distanceMeters": distanceMeters,
        "duration": duration,
        "staticDuration": staticDuration,
        "polyline": polyline.toJson(),
        "startLocation": startLocation.toJson(),
        "endLocation": endLocation.toJson(),
        "steps": steps.map((x) => x.toJson()).toList(),
        "localizedValues": localizedValues.toJson(),
      };
}

/// Modelo que representa una polilínea codificada de una ruta.
///
/// ### Propiedades:
/// - **`encodedPolyline`**: Polilínea codificada de la ruta.
///
/// ### Métodos:
/// - **`fromJson`**: Crea una instancia de `PolylineRoute` a partir de un mapa JSON.
/// - **`toJson`**: Convierte una instancia de `PolylineRoute` en un mapa JSON.
class PolylineRoute {
  /// Polilínea codificada de la ruta.
  String encodedPolyline;

  /// Constructor de la clase `PolylineRoute`.
  PolylineRoute({
    required this.encodedPolyline,
  });

  /// Método para convertir JSON a modelo.
  factory PolylineRoute.fromJson(Map<String, dynamic> json) => PolylineRoute(
        encodedPolyline: json["encodedPolyline"] ?? "",
      );

  /// Método para convertir el modelo a JSON.
  Map<String, dynamic> toJson() => {
        "encodedPolyline": encodedPolyline,
      };
}

/// Modelo que representa una ubicación con coordenadas.
///
/// ### Propiedades:
/// - **`latLng`**: Coordenadas de la ubicación.
///
/// ### Métodos:
/// - **`fromJson`**: Crea una instancia de `LocationRoutes` a partir de un mapa JSON.
/// - **`toJson`**: Convierte una instancia de `LocationRoutes` en un mapa JSON.
class LocationRoutes {
  /// Coordenadas de la ubicación.
  Coordinates latLng;

  /// Constructor de la clase `LocationRoutes`.
  LocationRoutes({
    required this.latLng,
  });

  /// Método para convertir JSON a modelo.
  factory LocationRoutes.fromJson(Map<String, dynamic> json) => LocationRoutes(
        latLng: Coordinates.fromJson(json["latLng"] ?? {}),
      );

  /// Método para convertir el modelo a JSON.
  Map<String, dynamic> toJson() => {
        "latLng": latLng.toJson(),
      };
}

/// Modelo que representa coordenadas geográficas.
///
/// ### Propiedades:
/// - **`latitude`**: Latitud de la ubicación.
/// - **`longitude`**: Longitud de la ubicación.
///
/// ### Métodos:
/// - **`fromJson`**: Crea una instancia de `Coordinates` a partir de un mapa JSON.
/// - **`toJson`**: Convierte una instancia de `Coordinates` en un mapa JSON.
class Coordinates {
  /// Latitud de la ubicación.
  double latitude;

  /// Longitud de la ubicación.
  double longitude;

  /// Constructor de la clase `Coordinates`.
  Coordinates({
    required this.latitude,
    required this.longitude,
  });

  /// Método para convertir JSON a modelo.
  factory Coordinates.fromJson(Map<String, dynamic> json) => Coordinates(
        latitude: (json["latitude"] ?? 0).toDouble(),
        longitude: (json["longitude"] ?? 0).toDouble(),
      );

  /// Método para convertir el modelo a JSON.
  Map<String, dynamic> toJson() => {
        "latitude": latitude,
        "longitude": longitude,
      };
}

/// Modelo que representa valores localizados de una pierna de una ruta.
///
/// ### Propiedades:
/// - **`distance`**: Distancia de la pierna.
/// - **`duration`**: Duración de la pierna.
/// - **`staticDuration`**: Duración estática de la pierna.
///
/// ### Métodos:
/// - **`fromJson`**: Crea una instancia de `LegLocalizedValues` a partir de un mapa JSON.
/// - **`toJson`**: Convierte una instancia de `LegLocalizedValues` en un mapa JSON.
class LegLocalizedValues {
  /// Distancia de la pierna.
  Distance distance;

  /// Duración de la pierna.
  Distance duration;

  /// Duración estática de la pierna.
  Distance staticDuration;

  /// Constructor de la clase `LegLocalizedValues`.
  LegLocalizedValues({
    required this.distance,
    required this.duration,
    required this.staticDuration,
  });

  /// Método para convertir JSON a modelo.
  factory LegLocalizedValues.fromJson(Map<String, dynamic> json) =>
      LegLocalizedValues(
        distance: Distance.fromJson(json["distance"] ?? {}),
        duration: Distance.fromJson(json["duration"] ?? {}),
        staticDuration: Distance.fromJson(json["staticDuration"] ?? {}),
      );

  /// Método para convertir el modelo a JSON.
  Map<String, dynamic> toJson() => {
        "distance": distance.toJson(),
        "duration": duration.toJson(),
        "staticDuration": staticDuration.toJson(),
      };
}

/// Modelo que representa una distancia o duración en texto.
///
/// ### Propiedades:
/// - **`text`**: Texto que representa la distancia o duración.
///
/// ### Métodos:
/// - **`fromJson`**: Crea una instancia de `Distance` a partir de un mapa JSON.
/// - **`toJson`**: Convierte una instancia de `Distance` en un mapa JSON.
class Distance {
  /// Texto que representa la distancia o duración.
  String text;

  /// Constructor de la clase `Distance`.
  Distance({
    required this.text,
  });

  /// Método para convertir JSON a modelo.
  factory Distance.fromJson(Map<String, dynamic> json) => Distance(
        text: json["text"] ?? "0 km",
      );

  /// Método para convertir el modelo a JSON.
  Map<String, dynamic> toJson() => {
        "text": text,
      };
}

/// Modelo que representa un paso dentro de una pierna de una ruta.
///
/// ### Propiedades:
/// - **`distanceMeters`**: Distancia del paso en metros.
/// - **`staticDuration`**: Duración estática del paso.
/// - **`startLocation`**: Ubicación de inicio del paso.
/// - **`endLocation`**: Ubicación de fin del paso.
/// - **`navigationInstruction`**: Instrucciones de navegación (opcional).
/// - **`localizedValues`**: Valores localizados del paso.
/// - **`travelMode`**: Modo de transporte del paso.
///
/// ### Métodos:
/// - **`fromJson`**: Crea una instancia de `Steps` a partir de un mapa JSON.
/// - **`toJson`**: Convierte una instancia de `Steps` en un mapa JSON.
class Steps {
  /// Distancia del paso en metros.
  int distanceMeters;

  /// Duración estática del paso.
  String staticDuration;

  /// Ubicación de inicio del paso.
  LocationRoutes startLocation;

  /// Ubicación de fin del paso.
  LocationRoutes endLocation;

  /// Instrucciones de navegación (opcional).
  NavigationInstruction? navigationInstruction;

  /// Valores localizados del paso.
  StepLocalizedValues localizedValues;

  /// Modo de transporte del paso.
  TransportMode travelMode;

  /// Constructor de la clase `Steps`.
  Steps({
    required this.distanceMeters,
    required this.staticDuration,
    required this.startLocation,
    required this.endLocation,
    this.navigationInstruction,
    required this.localizedValues,
    required this.travelMode,
  });

  /// Método para convertir JSON a modelo.
  factory Steps.fromJson(Map<String, dynamic> json) => Steps(
        distanceMeters: json["distanceMeters"] ?? 0,
        staticDuration: json["staticDuration"] ?? "0s",
        startLocation: LocationRoutes.fromJson(json["startLocation"] ?? {}),
        endLocation: LocationRoutes.fromJson(json["endLocation"] ?? {}),
        navigationInstruction: json["navigationInstruction"] == null
            ? null
            : NavigationInstruction.fromJson(json["navigationInstruction"]),
        localizedValues:
            StepLocalizedValues.fromJson(json["localizedValues"] ?? {}),
        travelMode:
            travelModeValues.map[json["travelMode"]] ?? TransportMode.drive,
      );

  /// Método para convertir el modelo a JSON.
  Map<String, dynamic> toJson() => {
        "distanceMeters": distanceMeters,
        "staticDuration": staticDuration,
        "startLocation": startLocation.toJson(),
        "endLocation": endLocation.toJson(),
        "navigationInstruction": navigationInstruction?.toJson(),
        "localizedValues": localizedValues.toJson(),
        "travelMode": travelModeValues.reverse[travelMode],
      };
}

/// Modelo que representa valores localizados de un paso dentro de una pierna de una ruta.
///
/// ### Propiedades:
/// - **`distance`**: Distancia del paso.
/// - **`staticDuration`**: Duración estática del paso.
///
/// ### Métodos:
/// - **`fromJson`**: Crea una instancia de `StepLocalizedValues` a partir de un mapa JSON.
/// - **`toJson`**: Convierte una instancia de `StepLocalizedValues` en un mapa JSON.
class StepLocalizedValues {
  /// Distancia del paso.
  Distance distance;

  /// Duración estática del paso.
  Distance staticDuration;

  /// Constructor de la clase `StepLocalizedValues`.
  StepLocalizedValues({
    required this.distance,
    required this.staticDuration,
  });

  /// Método para convertir JSON a modelo.
  factory StepLocalizedValues.fromJson(Map<String, dynamic> json) =>
      StepLocalizedValues(
        distance: Distance.fromJson(json["distance"] ?? {}),
        staticDuration: Distance.fromJson(json["staticDuration"] ?? {}),
      );

  /// Método para convertir el modelo a JSON.
  Map<String, dynamic> toJson() => {
        "distance": distance.toJson(),
        "staticDuration": staticDuration.toJson(),
      };
}

/// Modelo que representa las instrucciones de navegación de un paso.
///
/// ### Propiedades:
/// - **`maneuver`**: Maniobra asociada al paso.
/// - **`instructions`**: Instrucciones de navegación.
///
/// ### Métodos:
/// - **`fromJson`**: Crea una instancia de `NavigationInstruction` a partir de un mapa JSON.
/// - **`toJson`**: Convierte una instancia de `NavigationInstruction` en un mapa JSON.
class NavigationInstruction {
  /// Maniobra asociada al paso.
  String maneuver;

  /// Instrucciones de navegación.
  String instructions;

  /// Constructor de la clase `NavigationInstruction`.
  NavigationInstruction({
    required this.maneuver,
    required this.instructions,
  });

  /// Método para convertir JSON a modelo.
  factory NavigationInstruction.fromJson(Map<String, dynamic> json) =>
      NavigationInstruction(
        maneuver: json["maneuver"] ?? "",
        instructions: json["instructions"] ?? "",
      );

  /// Método para convertir el modelo a JSON.
  Map<String, dynamic> toJson() => {
        "maneuver": maneuver,
        "instructions": instructions,
      };
}

/// Enum que representa los modos de transporte disponibles.
enum TransportMode { drive, walk, bicycle }

/// Valores de mapeo para los modos de transporte.
final travelModeValues = EnumValues({
  "DRIVE": TransportMode.drive,
  "WALK": TransportMode.walk,
  "BICYCLE": TransportMode.bicycle
});

/// Clase que permite mapear valores de un enum a cadenas y viceversa.
class EnumValues<T> {
  /// Mapa de cadenas a valores del enum.
  Map<String, T> map;

  /// Mapa inverso de valores del enum a cadenas.
  late Map<T, String> reverseMap;

  /// Constructor de la clase `EnumValues`.
  EnumValues(this.map);

  /// Obtiene el mapa inverso.
  Map<T, String> get reverse {
    reverseMap = map.map((k, v) => MapEntry(v, k));
    return reverseMap;
  }
}

/// Convierte un objeto `RouteJson` en una cadena JSON.
String googleRoutesToJson(RouteJson data) => json.encode(data.toJson());

/// Modelo que representa los datos necesarios para solicitar una ruta a la API de Google Maps.
///
/// ### Propiedades:
/// - **`origin`**: Coordenadas de origen.
/// - **`destination`**: Coordenadas de destino.
/// - **`travelMode`**: Modo de transporte.
/// - **`routingPreference`**: Preferencia de enrutamiento (opcional).
/// - **`departureTime`**: Hora de salida (opcional).
/// - **`languageCode`**: Código de idioma.
/// - **`units`**: Unidades de medida.
///
/// ### Métodos:
/// - **`toJson`**: Convierte una instancia de `RouteJson` en un mapa JSON.
class RouteJson {
  /// Coordenadas de origen.
  LatLng origin;

  /// Coordenadas de destino.
  LatLng destination;

  /// Modo de transporte.
  String travelMode;

  /// Preferencia de enrutamiento (opcional).
  String? routingPreference;

  /// Hora de salida (opcional).
  String? departureTime;

  /// Código de idioma.
  String languageCode;

  /// Unidades de medida.
  String units;

  /// Constructor de la clase `RouteJson`.
  RouteJson({
    required this.origin,
    required this.destination,
    required this.travelMode,
    this.routingPreference,
    this.departureTime,
    required this.languageCode,
    required this.units,
  });

  /// Método para convertir el modelo a JSON.
  Map<String, dynamic> toJson() => {
        "origin": {
          "location": {
            "latLng": {
              "latitude": origin.latitude,
              "longitude": origin.longitude,
            },
          },
        },
        "destination": {
          "location": {
            "latLng": {
              "latitude": destination.latitude,
              "longitude": destination.longitude
            },
          },
        },
        "travelMode": travelMode,
        "languageCode": languageCode,
        "units": units,
      };
}
