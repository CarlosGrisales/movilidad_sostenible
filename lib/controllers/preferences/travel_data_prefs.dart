// ignore_for_file: constant_identifier_names, depend_on_referenced_packages

import 'dart:async';
import 'package:shared_preferences/shared_preferences.dart';

/// Clase `TravelDataPrefs` para manejar las preferencias de datos de viaje.
///
/// Esta clase utiliza `SharedPreferences` para almacenar y recuperar datos relacionados
/// con los viajes, como coordenadas de origen y destino, identificadores de viaje,
/// tipo de transporte, entre otros.
class TravelDataPrefs {
  /// Nombre del archivo de preferencias.
  static const String TRAVEL_PREFERENCES_FILE_NAME = "travelDatav3";

  /// Claves utilizadas para almacenar y recuperar datos en `SharedPreferences`.
  static const String PREFERENCES_KEY_TRIP_SHARED_ID = "tripSharedId";
  static const String PREFERENCES_KEY_ORIGIN_LONGITUDE = "originLongitude";
  static const String PREFERENCES_KEY_ORIGIN_LATITUDE = "originLatitude";
  static const String PREFERENCES_KEY_ORIGIN_ADDRESS = "originAddress";
  static const String PREFERENCES_KEY_DESTINATION_LONGITUDE =
      "destinationLongitude";
  static const String PREFERENCES_KEY_DESTINATION_LATITUDE =
      "destinationLatitude";
  static const String PREFERENCES_KEY_DESTINATION_ADDRESS =
      "destinationAddress";
  static const String PREFERENCES_KEY_WAY_POINT_LONGITUDE = "wayPointLongitude";
  static const String PREFERENCES_KEY_WAY_POINT_LATITUDE = "wayPointLatitude";
  static const String PREFERENCES_KEY_WAY_POINT_ADDRESS = "wayPointAddress";
  static const String PREFERENCES_KEY_TRANSPORT_TYPE = "transportType";
  static const String PREFERENCES_KEY_TRAVEL_STATE = "travelState";
  static const String PREFERENCES_KEY_TRAVEL_TYPE = "travelType";
  static const String PREFERENCES_KEY_START_TIME = "startTime";
  static const String PREFERENCES_KEY_ROUTE_ID = "routeId";
  static const String PREFERENCES_KEY_VALIDATE_TRIP_ID = "validateTripId";
  static const String PREFERENCES_KEY_PATH_LIST = "pathList";
  static const String PREFERENCES_KEY_DRIVER = "driverName";
  static const String PREFERENCES_KEY_CELL_PHONE = "cellPhone";
  static const String PREFERENCES_KEY_GOOGLE_DISTANCE = "googleDistance";
  static const String PREFERENCES_KEY_GOOGLE_TIME = "googleTime";
  static const String PREFERENCES_KEY_GOOGLE_DESTINATION = "googleDestination";

  /// Instancia de `SharedPreferences` para manejar el almacenamiento de datos.
  final Future<SharedPreferences> _prefs = SharedPreferences.getInstance();

  /// Método para guardar el ID del viaje.
  ///
  /// [tripId]: ID del viaje a guardar.
  Future<void> setTripId(String tripId) async {
    final SharedPreferences prefs = await _prefs;
    await prefs.setString(PREFERENCES_KEY_VALIDATE_TRIP_ID, tripId);
  }

  /// Método para obtener el ID del viaje.
  ///
  /// Retorna el ID del viaje como un `String` o una cadena vacía si no existe.
  Future<String?> getTripId() async {
    final SharedPreferences prefs = await _prefs;
    return prefs.getString(PREFERENCES_KEY_VALIDATE_TRIP_ID) ?? "";
  }

  /// Método para guardar la latitud de la ubicación actual.
  ///
  /// [currentLat]: Latitud de la ubicación actual.
  Future<void> setCurrentLocationLat(double currentLat) async {
    final SharedPreferences prefs = await _prefs;
    await prefs.setDouble(PREFERENCES_KEY_ORIGIN_LONGITUDE, currentLat);
  }

  /// Método para obtener la latitud de la ubicación actual.
  ///
  /// Retorna la latitud como un `double` o `0.0` si no existe.
  Future<double?> getCurrentLocationLat() async {
    final SharedPreferences prefs = await _prefs;
    return prefs.getDouble(PREFERENCES_KEY_ORIGIN_LONGITUDE) ?? 0.0;
  }

  /// Método para guardar la longitud de la ubicación actual.
  ///
  /// [currentLong]: Longitud de la ubicación actual.
  Future<void> setCurrentLocationLong(double currentLong) async {
    final SharedPreferences prefs = await _prefs;
    await prefs.setDouble(PREFERENCES_KEY_ORIGIN_LATITUDE, currentLong);
  }

  /// Método para obtener la longitud de la ubicación actual.
  ///
  /// Retorna la longitud como un `double` o `0.0` si no existe.
  Future<double?> getCurrentLocationLong() async {
    final SharedPreferences prefs = await _prefs;
    return prefs.getDouble(PREFERENCES_KEY_ORIGIN_LATITUDE) ?? 0.0;
  }

  /// Método para guardar el ID del viaje compartido.
  ///
  /// [tripSharedId]: ID del viaje compartido a guardar.
  Future<void> setTripSharedId(String tripSharedId) async {
    final SharedPreferences prefs = await _prefs;
    await prefs.setString(PREFERENCES_KEY_TRIP_SHARED_ID, tripSharedId);
  }

  /// Método para obtener el ID del viaje compartido.
  ///
  /// Retorna el ID del viaje compartido como un `String` o una cadena vacía si no existe.
  Future<String?> getTripSharedId() async {
    final SharedPreferences prefs = await _prefs;
    return prefs.getString(PREFERENCES_KEY_TRIP_SHARED_ID) ?? "";
  }

  /// Método para limpiar los datos de viaje almacenados.
  ///
  /// Este método elimina las claves relacionadas con los datos de viaje en `SharedPreferences`.
  Future<void> clearTravelData() async {
    final SharedPreferences prefs = await _prefs;
    await prefs.remove(PREFERENCES_KEY_VALIDATE_TRIP_ID);
    await prefs.remove(PREFERENCES_KEY_ORIGIN_LATITUDE);
    await prefs.remove(PREFERENCES_KEY_ORIGIN_LONGITUDE);
    await prefs.remove(PREFERENCES_KEY_TRIP_SHARED_ID);
  }
}
