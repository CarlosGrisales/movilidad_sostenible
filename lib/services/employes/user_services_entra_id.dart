import 'dart:convert';
import 'dart:developer';
import 'package:appimotion_plus/utils/endpoint.dart';
import 'package:http/http.dart' as http;

/// Servicio para manejar las operaciones relacionadas con los usuarios en el sistema.
///
/// La clase `UserServicesEntraId` proporciona métodos para interactuar con el backend
/// y realizar operaciones como obtener información de un usuario por correo electrónico
/// y registrar un usuario final.
class UserServicesEntraId {
  /// Cliente HTTP utilizado para realizar solicitudes al backend.
  final http.Client _httpClient;

  /// Constructor de `UserServicesEntraId`.
  ///
  /// [httpClient]: Cliente HTTP opcional. Si no se proporciona, se utiliza un cliente por defecto.
  UserServicesEntraId({http.Client? httpClient})
      : _httpClient = httpClient ?? http.Client();

  /// Método para obtener información de un usuario por correo electrónico.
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
  Future<http.Response> getUserByEmail({
    required String email,
  }) async {
    try {
      // Realiza la solicitud GET al backend
      final response = await _httpClient.get(
        Uri.parse("$userByEmail/$email"),
        headers: <String, String>{
          'Content-Type': 'application/json',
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

  /// Método para registrar un usuario final.
  ///
  /// Este método realiza una solicitud PUT al endpoint correspondiente para registrar
  /// un usuario final con los datos proporcionados.
  ///
  /// [userId]: ID del usuario.
  /// [name]: Nombre del usuario.
  /// [lastName]: Apellido del usuario.
  /// [birthDate]: Fecha de nacimiento del usuario.
  /// [prefix]: Prefijo telefónico del usuario.
  /// [phone]: Número de teléfono del usuario.
  /// [genderId]: ID del género del usuario.
  /// [direccion]: Dirección del usuario.
  /// [sedeId]: ID de la sede del usuario.
  /// [zoneId]: ID de la zona del usuario.
  /// [dependenciaId]: ID de la dependencia del usuario.
  /// [estadoId]: ID del estado del usuario.
  /// [ciudadId]: ID de la ciudad del usuario.
  /// [worksDays]: Lista de días laborales del usuario.
  /// [terminos]: Indicador de aceptación de términos y condiciones.
  /// [datosPersonles]: Indicador de aceptación de tratamiento de datos personales.
  /// [usualTranportationId]: ID del medio de transporte usual del usuario.
  ///
  /// Retorna:
  /// - Un objeto `http.Response` con la respuesta del backend.
  ///
  /// Lanza:
  /// - Una excepción si ocurre un error durante la solicitud.
  Future<http.Response> registerFinalUser({
    required String userId,
    required String name,
    required String lastName,
    required String birthDate,
    required String prefix,
    required String phone,
    required String genderId,
    required String direccion,
    required String sedeId,
    required String zoneId,
    required String dependenciaId,
    required String estadoId,
    required String ciudadId,
    required List<String> worksDays,
    required bool terminos,
    required bool datosPersonles,
    required String usualTranportationId,
  }) async {
    try {
      // Prepara los datos para la solicitud
      var datos = {
        "userId": userId,
        "name": name,
        "lastName": lastName,
        "birthdate": birthDate,
        "telephonePrefix": prefix,
        "telephoneNumber": phone,
        "genderId": genderId,
        "headquartersId": sedeId,
        "areaId": dependenciaId,
        "zoneId": zoneId,
        "stateId": estadoId,
        "cityId": ciudadId,
        "address": direccion,
        "daysWorkWeek": worksDays,
        "habeasData": terminos,
        "termsAndConditions": datosPersonles,
        "usualTransportationId": usualTranportationId,
      };
      var jsonDatos = jsonEncode(datos);

      // Realiza la solicitud PUT al backend
      final response = await _httpClient.put(
        Uri.parse(createUser),
        headers: <String, String>{
          'Content-Type': 'application/json',
        },
        body: jsonDatos,
      );

      // Retorna la respuesta del backend
      return response;
    } catch (e) {
      // Registra el error y lanza una excepción
      log("Error en el servicio [${e.toString()}]");
      throw Exception('Error al registrar el usuario: $e');
    }
  }
}
