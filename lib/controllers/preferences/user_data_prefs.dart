// ignore_for_file: constant_identifier_names, depend_on_referenced_packages

import 'dart:async';
import 'package:appimotion_plus/models/identity/user.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Proveedor de `UserDataPrefs` utilizando Riverpod.
/// Este proveedor inyecta una instancia de `UserDataPrefs` para manejar las preferencias de usuario.
final userDataPrefsProvider = Provider<UserDataPrefs>((ref) {
  return UserDataPrefs();
});

/// Clase `UserDataPrefs` para manejar las preferencias de datos del usuario.
///
/// Esta clase utiliza `SharedPreferences` para almacenar y recuperar datos relacionados
/// con el usuario, como tokens, información personal, configuración de idioma, entre otros.
class UserDataPrefs {
  /// Nombre del archivo de preferencias.
  static const String userPreferencesFileName = "userDatav3";

  /// Claves utilizadas para almacenar y recuperar datos en `SharedPreferences`.
  static const String PREFERENCES_KEY_USER_CODE = "codigo";
  static const String PREFERENCES_KEY_USER_FULLNAME = "userFullName";
  static const String PREFERENCES_KEY_USER_DEPENDENCY = "userDependency";
  static const String PREFERENCES_KEY_USER_EMAIL = "userEmail";
  static const String PREFERENCES_KEY_FIREBASE_TOKEN = "firebaseToken";
  static const String PREFERENCES_KEY_USER_GENDER = "userGender";
  static const String PREFERENCES_KEY_CLIENT_ID = "clientId";
  static const String PREFERENCES_KEY_TOKEN = "token";
  static const String PREFERENCES_KEY_TOKEN_EPM = "tokenEpm";
  static const String PREFERENCES_KEY_COUNTRY_CODE = "countryCode";
  static const String PREFERENCES_KEY_FIXED_COST = "fixedCost";
  static const String PREFERENCES_KEY_SHOW_DIALOG = 'showDialog';
  static const String PREFERENCES_KEY_LAST_LOCATION = 'lastLocation';
  static const String PREFERENCES_KEY_LAST_TIME_LOCATION = "lastTimeLocation";
  static const String PREFERENCES_KEY_ZONE_ID = 'zoneId';
  static const String PREFERENCES_KEY_ZONE_NAME = 'zoneName';
  static const String PREFERENCES_KEY_USER_IN_ZONE = 'userInZone';
  static const String PREFERENCES_KEY_LANGUAGE = 'language';

  /// Instancia de `SharedPreferences` para manejar el almacenamiento de datos.
  final Future<SharedPreferences> _prefs = SharedPreferences.getInstance();

  /// Método para guardar los datos del usuario.
  ///
  /// [userInformation]: Objeto `UserAppimotion` que contiene la información del usuario.
  Future<void> setUserData(UserAppimotion userInformation) async {
    final SharedPreferences prefs = await _prefs;
    await prefs.setString(PREFERENCES_KEY_TOKEN, userInformation.token!);
  }

  /// Método para guardar el nombre completo del usuario.
  ///
  /// [userFullName]: Nombre completo del usuario.
  Future<void> setUserFullName(String userFullName) async {
    final SharedPreferences prefs = await _prefs;
    await prefs.setString(PREFERENCES_KEY_USER_FULLNAME, userFullName);
  }

  /// Método para guardar el código del usuario.
  ///
  /// [userInformation]: Objeto `UserAppimotion` que contiene el código del usuario.
  Future<void> setCodeData(UserAppimotion userInformation) async {
    final SharedPreferences prefs = await _prefs;
    await prefs.setString(PREFERENCES_KEY_USER_CODE, userInformation.codigo!);
  }

  /// Método para guardar el token de Firebase.
  ///
  /// [userId]: Token de Firebase del usuario.
  Future<void> setFirebaseToken(String userId) async {
    final SharedPreferences prefs = await _prefs;
    await prefs.setString(PREFERENCES_KEY_FIREBASE_TOKEN, userId);
  }

  /// Método para guardar la dependencia del usuario.
  ///
  /// [userDependency]: Dependencia del usuario.
  Future<void> setUserDependency(String userDependency) async {
    final SharedPreferences prefs = await _prefs;
    await prefs.setString(PREFERENCES_KEY_USER_DEPENDENCY, userDependency);
  }

  /// Método para guardar la preferencia de mostrar diálogos.
  ///
  /// [userDialog]: Valor booleano que indica si se deben mostrar diálogos.
  Future<void> setUserShowDialog(bool userDialog) async {
    final SharedPreferences prefs = await _prefs;
    await prefs.setBool(PREFERENCES_KEY_SHOW_DIALOG, userDialog);
  }

  /// Método para guardar el idioma del usuario.
  ///
  /// [language]: Código del idioma seleccionado.
  Future<void> setLanguage(String language) async {
    final SharedPreferences prefs = await _prefs;
    await prefs.setString(PREFERENCES_KEY_LANGUAGE, language);
  }

  /// Método para guardar el ID del cliente.
  ///
  /// [clientId]: ID del cliente.
  Future<void> setClientId(String clientId) async {
    final SharedPreferences prefs = await _prefs;
    await prefs.setString(PREFERENCES_KEY_CLIENT_ID, clientId);
  }

  /// Método para guardar la última ubicación del usuario.
  ///
  /// [location]: Última ubicación del usuario.
  Future<void> setLastLocation(String location) async {
    final SharedPreferences prefs = await _prefs;
    await prefs.setString(PREFERENCES_KEY_LAST_LOCATION, location);
  }

  /// Método para guardar la última hora de ubicación del usuario.
  ///
  /// [time]: Última hora de ubicación del usuario.
  Future<void> setLastTimeLocation(String time) async {
    final SharedPreferences prefs = await _prefs;
    await prefs.setString(PREFERENCES_KEY_LAST_TIME_LOCATION, time);
  }

  /// Método para guardar los IDs de las zonas.
  ///
  /// [zoneId]: Lista de IDs de las zonas.
  Future<void> setZoneId(List<String> zoneId) async {
    final SharedPreferences prefs = await _prefs;
    await prefs.setStringList(PREFERENCES_KEY_ZONE_ID, zoneId);
  }

  /// Método para guardar los nombres de las zonas.
  ///
  /// [zoneName]: Lista de nombres de las zonas.
  Future<void> setZoneName(List<String> zoneName) async {
    final SharedPreferences prefs = await _prefs;
    await prefs.setStringList(PREFERENCES_KEY_ZONE_NAME, zoneName);
  }

  /// Método para verificar si el usuario está en una zona.
  ///
  /// [isInZone]: Valor booleano que indica si el usuario está en una zona.
  Future<void> isUserInZone(bool isInZone) async {
    final SharedPreferences prefs = await _prefs;
    await prefs.setBool(PREFERENCES_KEY_USER_IN_ZONE, isInZone);
  }

  /// Método para obtener el token del usuario.
  ///
  /// Retorna el token como un `String` o "NO HAY TOKEN" si no existe.
  Future<String?> getUserToken() async {
    final SharedPreferences prefs = await _prefs;
    return prefs.getString(PREFERENCES_KEY_TOKEN) ?? "NO HAY TOKEN";
  }

  /// Método para obtener el token de EPM.
  ///
  /// Retorna el token de EPM como un `String` o "NO HAY TOKEN DE EPM" si no existe.
  Future<String?> getEpmToken() async {
    final SharedPreferences prefs = await _prefs;
    return prefs.getString(PREFERENCES_KEY_TOKEN_EPM) ?? "NO HAY TOKEN DE EPM";
  }

  /// Método para obtener el nombre completo del usuario.
  ///
  /// Retorna el nombre completo del usuario como un `String` o una cadena vacía si no existe.
  Future<String> getUserFullName() async {
    final SharedPreferences prefs = await _prefs;
    final String token = (prefs.getString(PREFERENCES_KEY_USER_FULLNAME) ?? "");
    return token;
  }

  /// Método para obtener el token de Firebase.
  ///
  /// Retorna el token de Firebase como un `String` o una cadena vacía si no existe.
  Future<String> getFirebaseToken() async {
    final SharedPreferences prefs = await _prefs;
    final String token =
        (prefs.getString(PREFERENCES_KEY_FIREBASE_TOKEN) ?? "");
    return token;
  }

  /// Método para obtener la dependencia del usuario.
  ///
  /// Retorna la dependencia del usuario como un `String` o una cadena vacía si no existe.
  Future<String> getUserDependency() async {
    final SharedPreferences prefs = await _prefs;
    final String token =
        (prefs.getString(PREFERENCES_KEY_USER_DEPENDENCY) ?? "");
    return token;
  }

  /// Método para verificar si se deben mostrar diálogos al usuario.
  ///
  /// Retorna un valor booleano (`true` o `false`) indicando si se deben mostrar diálogos.
  /// Por defecto, retorna `true` si no existe un valor almacenado.
  Future<bool> getUserShowDialog() async {
    final SharedPreferences prefs = await _prefs;
    final bool showDialog =
        (prefs.getBool(PREFERENCES_KEY_SHOW_DIALOG) ?? true);
    return showDialog;
  }

  /// Método para obtener el ID del cliente.
  ///
  /// Retorna el ID del cliente como un `String` o una cadena vacía si no existe.
  Future<String?> getClientId() async {
    final SharedPreferences prefs = await _prefs;
    final String token = (prefs.getString(PREFERENCES_KEY_CLIENT_ID) ?? "");
    return token;
  }

  /// Método para obtener el código del usuario.
  ///
  /// Retorna el código del usuario como un `String` o "NO HAY CODIGO" si no existe.
  Future<String?> getUserCode() async {
    final SharedPreferences prefs = await _prefs;
    final String code =
        (prefs.getString(PREFERENCES_KEY_USER_CODE) ?? "NO HAY CODIGO");
    return code;
  }

  /// Método para obtener la última ubicación del usuario.
  ///
  /// Retorna la última ubicación como un `String` o una cadena vacía si no existe.
  Future<String?> getLastLocation() async {
    final SharedPreferences prefs = await _prefs;
    final String location =
        (prefs.getString(PREFERENCES_KEY_LAST_LOCATION) ?? " ");
    return location;
  }

  /// Método para obtener la última hora de ubicación del usuario.
  ///
  /// Retorna la última hora de ubicación como un `String` o una cadena vacía si no existe.
  Future<String?> getLastTimeLocation() async {
    final SharedPreferences prefs = await _prefs;
    final String time =
        (prefs.getString(PREFERENCES_KEY_LAST_TIME_LOCATION) ?? " ");
    return time;
  }

  /// Método para obtener los IDs de las zonas.
  ///
  /// Retorna una lista de IDs de las zonas como `List<String>` o una lista vacía si no existen.
  Future<List<String?>> getZoneId() async {
    final SharedPreferences prefs = await _prefs;
    final List<String> zone =
        (prefs.getStringList(PREFERENCES_KEY_ZONE_ID) ?? []);
    return zone;
  }

  /// Método para obtener los nombres de las zonas.
  ///
  /// Retorna una lista de nombres de las zonas como `List<String>` o una lista vacía si no existen.
  Future<List<String?>> getZoneName() async {
    final SharedPreferences prefs = await _prefs;
    final List<String> zone =
        (prefs.getStringList(PREFERENCES_KEY_ZONE_NAME) ?? []);
    return zone;
  }

  /// Método para verificar si el usuario está en una zona.
  ///
  /// Retorna un valor booleano (`true` o `false`) indicando si el usuario está en una zona.
  /// Por defecto, retorna `false` si no existe un valor almacenado.
  Future<bool> getIsUserInZone() async {
    final SharedPreferences prefs = await _prefs;
    final bool isInZone =
        (prefs.getBool(PREFERENCES_KEY_USER_IN_ZONE) ?? false);
    return isInZone;
  }

  /// Método para obtener el idioma seleccionado por el usuario.
  ///
  /// Retorna el idioma como un `String` o una cadena vacía si no existe.
  Future<String?> getLanguage() async {
    final SharedPreferences prefs = await _prefs;
    final String language = (prefs.getString(PREFERENCES_KEY_LANGUAGE) ?? "");
    return language;
  }

  /// Método para eliminar los IDs de las zonas almacenados.
  ///
  /// Este método elimina la clave `PREFERENCES_KEY_ZONE_ID` de `SharedPreferences`.
  Future<void> deleteZoneId() async {
    final SharedPreferences prefs = await _prefs;
    await prefs.remove(PREFERENCES_KEY_ZONE_ID);
  }

  /// Método para eliminar el token del usuario.
  ///
  /// Este método elimina la clave `PREFERENCES_KEY_TOKEN` de `SharedPreferences`.
  Future<void> deleteUserToken() async {
    final SharedPreferences prefs = await _prefs;
    await prefs.remove(PREFERENCES_KEY_TOKEN);
  }

  /// Método para eliminar el token de EPM.
  ///
  /// Este método elimina la clave `PREFERENCES_KEY_TOKEN_EPM` de `SharedPreferences`.
  Future<void> deleteEpmToken() async {
    final SharedPreferences prefs = await _prefs;
    await prefs.remove(PREFERENCES_KEY_TOKEN_EPM);
  }

  /// Método para eliminar los nombres de las zonas almacenados.
  ///
  /// Este método elimina la clave `PREFERENCES_KEY_ZONE_NAME` de `SharedPreferences`.
  Future<void> deleteZoneName() async {
    final SharedPreferences prefs = await _prefs;
    await prefs.remove(PREFERENCES_KEY_ZONE_NAME);
  }

  /// Método para eliminar el token de Firebase.
  ///
  /// Este método elimina la clave `PREFERENCES_KEY_FIREBASE_TOKEN` de `SharedPreferences`.
  Future<void> deleteFirebaseToken() async {
    final SharedPreferences prefs = await _prefs;
    await prefs.remove(PREFERENCES_KEY_FIREBASE_TOKEN);
  }
}
