import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'package:appimotion_plus/controllers/preferences/user_data_prefs.dart';
import 'package:appimotion_plus/utils/endpoint.dart';
import 'package:appimotion_plus/utils/globals.dart';
import 'package:http/http.dart' as http;

/// Servicio para manejar las operaciones relacionadas con los usuarios.
///
/// La clase `RegisterUserServices` proporciona métodos para interactuar con el backend
/// y realizar operaciones como crear, eliminar, actualizar y obtener información de usuarios.
class RegisterUserServices {
  /// Cliente HTTP utilizado para realizar solicitudes al backend.
  final http.Client httpClient;

  /// Constructor de `RegisterUserServices`.
  ///
  /// [httpClient]: Cliente HTTP opcional. Si no se proporciona, se utiliza un cliente por defecto.
  RegisterUserServices({http.Client? httpClient})
      : httpClient = httpClient ?? http.Client();

  /// Método para crear un usuario.
  ///
  /// Este método realiza una solicitud POST al endpoint correspondiente para crear un usuario.
  ///
  /// [email]: Correo electrónico del usuario.
  ///
  /// Retorna:
  /// - Un objeto `http.Response` con la respuesta del backend.
  ///
  /// Lanza:
  /// - Una excepción si ocurre un error durante la solicitud.
  Future<http.Response> createUserService({
    required String email,
  }) async {
    try {
      var datos = {'email': email, 'password': 'kjhahsdgqj123n*'};
      var jsonDatos = jsonEncode(datos);

      final response = await httpClient.post(
        Uri.parse(createUser),
        headers: <String, String>{
          'Content-Type': 'application/json',
        },
        body: jsonDatos,
      );
      return response;
    } catch (e) {
      log("Error en el servicio [${e.toString()}]");
      throw Exception('Error en el servicio: $e');
    }
  }

  /// Método para eliminar un usuario.
  ///
  /// Este método realiza una solicitud DELETE al endpoint correspondiente para eliminar un usuario.
  ///
  /// [id]: ID del usuario a eliminar.
  ///
  /// Retorna:
  /// - Un objeto `http.Response` con la respuesta del backend.
  ///
  /// Lanza:
  /// - Una excepción si ocurre un error durante la solicitud.
  Future<http.Response> deleteUserService({required String id}) async {
    String? token = await UserDataPrefs().getUserToken();
    try {
      var datos = {'id': id};
      var jsonDatos = jsonEncode(datos);

      final response = await httpClient.delete(
        Uri.parse('$deleteUser/$id'),
        headers: <String, String>{
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonDatos,
      );
      return response;
    } catch (e) {
      log("Error en el servicio [${e.toString()}]");
      throw Exception('Error en el servicio: $e');
    }
  }

  /// Método para obtener un usuario por correo electrónico.
  ///
  /// Este método realiza una solicitud GET al endpoint correspondiente para obtener
  /// información de un usuario utilizando su correo electrónico.
  ///
  /// [email]: Correo electrónico del usuario.
  ///
  /// Retorna:
  /// - Un objeto `http.Response` con la respuesta del backend.
  ///
  /// Lanza:
  /// - Una excepción si ocurre un error durante la solicitud.
  Future<http.Response> getUserByEmailService({
    required String email,
  }) async {
    try {
      final response = await httpClient.get(
        Uri.parse("$userByEmail/$email"),
        headers: <String, String>{
          'Content-Type': 'application/json',
        },
      );
      return response;
    } catch (e) {
      log("Error en el servicio [${e.toString()}]");
      throw Exception('Error en el servicio: $e');
    }
  }

  /// Método para obtener un usuario por token.
  ///
  /// Este método realiza una solicitud GET al endpoint correspondiente para obtener
  /// información del usuario autenticado utilizando su token.
  ///
  /// Retorna:
  /// - Un objeto `http.Response` con la respuesta del backend.
  ///
  /// Lanza:
  /// - Una excepción si ocurre un error durante la solicitud.
  Future<http.Response> getUserByTokenService() async {
    String? token = await UserDataPrefs().getUserToken();
    try {
      final response = await httpClient.get(
        Uri.parse(userByToken),
        headers: <String, String>{
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
      return response;
    } catch (e) {
      log("Error en el servicio [${e.toString()}]");
      throw Exception('Error en el servicio: $e');
    }
  }

  /// Método para registrar un usuario final.
  ///
  /// Este método realiza una solicitud PUT al endpoint correspondiente para registrar
  /// un usuario final con los datos proporcionados.
  ///
  /// [userId]: ID del usuario.
  /// [clientId]: ID del cliente.
  /// [name]: Nombre del usuario.
  /// [lastName]: Apellido del usuario.
  /// [birthDate]: Fecha de nacimiento del usuario.
  /// [prefix]: Prefijo telefónico del usuario.
  /// [phone]: Número de teléfono del usuario.
  /// [genderId]: ID del género del usuario.
  /// [direccion]: Dirección del usuario.
  /// [sedeId]: ID de la sede del usuario.
  /// [dependenciaId]: ID de la dependencia del usuario.
  /// [worksDays]: Lista de días laborales del usuario.
  /// [terminos]: Indicador de aceptación de términos y condiciones.
  /// [datosPersonles]: Indicador de aceptación de tratamiento de datos personales.
  /// [usualTranportationId]: ID del medio de transporte usual del usuario.
  /// [codigo]: Código de verificación.
  ///
  /// Retorna:
  /// - Un objeto `http.Response` con la respuesta del backend.
  ///
  /// Lanza:
  /// - Una excepción si ocurre un error durante la solicitud.
  Future<http.Response> registerFinalUserService({
    required String userId,
    required String clientId,
    required String name,
    required String lastName,
    required String birthDate,
    required String prefix,
    required String phone,
    required String genderId,
    required String direccion,
    required String sedeId,
    required String dependenciaId,
    required List<String> worksDays,
    required bool terminos,
    required bool datosPersonles,
    required String usualTranportationId,
    required String codigo,
  }) async {
    try {
      var datos = {
        "userId": userId,
        "clientId": clientId,
        "name": name,
        "lastName": lastName,
        "birthdate": birthDate,
        "telephonePrefix": prefix,
        "telephoneNumber": phone,
        "genderId": genderId,
        "headquartersId": sedeId,
        "areaId": dependenciaId,
        "address": direccion,
        "daysWorkWeek": worksDays,
        "habeasData": terminos,
        "termsAndConditions": datosPersonles,
        "usualTransportationId": usualTranportationId,
        "token": codigo
      };
      var jsonDatos = jsonEncode(datos);
      final response = await httpClient.put(
        Uri.parse(createUser),
        headers: <String, String>{
          'Content-Type': 'application/json',
        },
        body: jsonDatos,
      );
      return response;
    } catch (e) {
      log("Error en el servicio [${e.toString()}]");
      throw Exception('Error al registrar el usuario: $e');
    }
  }

  /// Método para actualizar el perfil de un usuario.
  ///
  /// Este método realiza una solicitud PUT al endpoint correspondiente para actualizar
  /// los datos del perfil de un usuario.
  ///
  /// [userId]: ID del usuario.
  /// [name]: Nombre del usuario.
  /// [lastName]: Apellido del usuario.
  /// [birthDate]: Fecha de nacimiento del usuario.
  /// [prefix]: Prefijo telefónico del usuario.
  /// [phone]: Número de teléfono del usuario.
  /// [genderId]: ID del género del usuario.
  /// [address]: Dirección del usuario.
  /// [sedeId]: ID de la sede del usuario.
  /// [dependenciaId]: ID de la dependencia del usuario.
  /// [worksDays]: Lista de días laborales del usuario.
  ///
  /// Retorna:
  /// - Un objeto `http.Response` con la respuesta del backend.
  ///
  /// Lanza:
  /// - Una excepción si ocurre un error durante la solicitud.
  Future<http.Response> updateUserProfileService({
    required String userId,
    required String name,
    required String lastName,
    required String birthDate,
    required String prefix,
    required String phone,
    required String genderId,
    required String address,
    required String sedeId,
    required String dependenciaId,
    required List<String> worksDays,
  }) async {
    String? token = await UserDataPrefs().getUserToken();
    try {
      var datos = {
        "name": name,
        "lastName": lastName,
        "birthdate": birthDate,
        "telephonePrefix": prefix,
        "telephoneNumber": phone,
        "genderId": genderId,
        "headquartersId": sedeId,
        "areaId": dependenciaId,
        "address": address,
        "daysWorkWeek": worksDays,
        "language": deviceLanguage
      };
      var jsonData = jsonEncode(datos);

      final response = await httpClient.put(
        Uri.parse(userProfileMobile),
        headers: <String, String>{
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonData,
      );
      return response;
    } catch (e) {
      log("Error en el servicio [${e.toString()}]");
      throw Exception(
          'Error en updateUserProfile al actualizar el usuario: $e');
    }
  }

  /// Método para actualizar el token de Firebase.
  ///
  /// Este método realiza una solicitud PUT al endpoint correspondiente para actualizar
  /// el token de Firebase del dispositivo del usuario.
  ///
  /// [deviceId]: ID del dispositivo.
  /// [deviceType]: Tipo de dispositivo.
  /// [osVersion]: Versión del sistema operativo.
  ///
  /// Retorna:
  /// - Un objeto `http.Response` con la respuesta del backend.
  ///
  /// Lanza:
  /// - Una excepción si ocurre un error durante la solicitud.
  Future<http.Response> updateFirebaseTokenService({
    required String deviceId,
    required String deviceType,
    required String osVersion,
  }) async {
    String? token = await UserDataPrefs().getUserToken();
    try {
      final response = await httpClient.put(Uri.parse(userFirebaseToken),
          headers: <String, String>{
            'Content-Type': 'application/json',
            'Authorization': 'Bearer $token',
          },
          body: jsonEncode({
            "deviceId": deviceId,
            "deviceType": deviceType,
            "osVersion": osVersion
          }));
      return response;
    } catch (e) {
      throw Exception('Error in update firebase token: $e');
    }
  }

  /// Método para eliminar el token de Firebase.
  ///
  /// Este método realiza una solicitud DELETE al endpoint correspondiente para eliminar
  /// el token de Firebase del dispositivo del usuario.
  ///
  /// Retorna:
  /// - Un objeto `http.Response` con la respuesta del backend.
  ///
  /// Lanza:
  /// - Una excepción si ocurre un error durante la solicitud.
  Future<http.Response> deleteFirebaseTokenService() async {
    String? token = await UserDataPrefs().getUserToken();

    try {
      final response = await httpClient.delete(
        Uri.parse(userFirebaseToken),
        headers: <String, String>{
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
      return response;
    } catch (e) {
      throw Exception('Error in update firebase token: $e');
    }
  }

  /// Método para obtener el perfil móvil del usuario.
  ///
  /// Este método realiza una solicitud GET al endpoint correspondiente para obtener
  /// la información del perfil del usuario autenticado.
  ///
  /// Flujo del método:
  /// 1. Obtiene el token del usuario desde las preferencias locales utilizando `UserDataPrefs`.
  /// 2. Realiza una solicitud GET al endpoint `userProfileMobile` con el token en los encabezados.
  /// 3. Retorna la respuesta HTTP del backend.
  /// 4. Si ocurre un error, lanza una excepción con un mensaje descriptivo.
  ///
  /// Retorna:
  /// - Un objeto `http.Response` con la respuesta del backend.
  ///
  /// Lanza:
  /// - Una excepción si ocurre un error durante la solicitud.
  Future<http.Response> getUserProfileMobileService() async {
    String? token = await UserDataPrefs().getUserToken();
    try {
      // Realiza la solicitud GET al backend
      final response = await httpClient.get(
        Uri.parse(userProfileMobile),
        headers: <String, String>{
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      // Retorna la respuesta del backend
      return response;
    } catch (e) {
      // Registra el error y lanza una excepción
      log("Error en el servicio [${e.toString()}]");
      throw Exception('Error en el servicio: $e');
    }
  }
}
