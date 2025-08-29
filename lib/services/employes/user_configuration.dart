import 'dart:developer';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../../utils/endpoint.dart';

/// Servicio para manejar las operaciones relacionadas con la configuración del usuario.
///
/// La clase `UserConfiguracionService` proporciona métodos para interactuar con el backend
/// y realizar operaciones como la verificación de códigos y el reenvío de códigos de verificación.
class UserConfiguracionService {
  /// Cliente HTTP utilizado para realizar solicitudes al backend.
  final http.Client httpClient;

  /// Constructor de `UserConfiguracionService`.
  ///
  /// [httpClient]: Cliente HTTP opcional. Si no se proporciona, se utiliza un cliente por defecto.
  UserConfiguracionService({http.Client? httpClient})
      : httpClient = httpClient ?? http.Client();

  /// Método para verificar un código de usuario.
  ///
  /// Este método realiza una solicitud POST al endpoint correspondiente para verificar
  /// un código asociado a un usuario.
  ///
  /// [registedCode]: Código de verificación registrado.
  /// [email]: Correo electrónico del usuario.
  ///
  /// Retorna:
  /// - Un objeto `http.Response` con la respuesta del backend.
  ///
  /// Lanza:
  /// - Una excepción si ocurre un error durante la solicitud.
  Future<http.Response> verificationCodeService({
    required String registedCode,
    required String email,
  }) async {
    try {
      // Prepara los datos para la solicitud
      var datos = {'verificationCode': registedCode, 'email': email};
      var jsonDatos = jsonEncode(datos);

      // Realiza la solicitud POST al backend
      final response = await httpClient.post(
        Uri.parse(userCode),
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
      throw Exception('Error en el servicio: $e');
    }
  }

  /// Método para reenviar un código de verificación.
  ///
  /// Este método realiza una solicitud POST al endpoint correspondiente para reenviar
  /// un código de verificación al correo electrónico del usuario.
  ///
  /// [email]: Correo electrónico del usuario.
  ///
  /// Retorna:
  /// - Un objeto `http.Response` con la respuesta del backend.
  ///
  /// Lanza:
  /// - Una excepción si ocurre un error durante la solicitud.
  Future<http.Response> resendverificationService({
    required String email,
  }) async {
    try {
      // Prepara los datos para la solicitud
      var datos = {'email': email};
      var jsonDatos = jsonEncode(datos);

      // Realiza la solicitud POST al backend
      final response = await httpClient.post(
        Uri.parse(resendCode),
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
      throw Exception('Error en el servicio: $e');
    }
  }
}
