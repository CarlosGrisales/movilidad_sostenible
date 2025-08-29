import 'dart:developer';
import 'dart:convert';
import 'package:appimotion_plus/utils/endpoint.dart';
import 'package:http/http.dart' as http;

/// Servicio para manejar la autenticación con Microsoft Entra ID.
///
/// La clase `AuthenticationMicrosoftAPIService` proporciona métodos para interactuar con el backend
/// y realizar operaciones relacionadas con la autenticación de usuarios utilizando Microsoft Entra ID.
class AuthenticationMicrosoftAPIService {
  /// Cliente HTTP utilizado para realizar solicitudes al backend.
  final http.Client httpClient;

  /// Constructor de `AuthenticationMicrosoftAPIService`.
  ///
  /// [httpClient]: Cliente HTTP opcional. Si no se proporciona, se utiliza un cliente por defecto.
  AuthenticationMicrosoftAPIService({http.Client? httpClient})
      : httpClient = httpClient ?? http.Client();

  /// Método para autenticar a un usuario utilizando Microsoft Entra ID.
  ///
  /// Este método realiza una solicitud POST al endpoint correspondiente para autenticar
  /// al usuario utilizando un token de Microsoft Entra ID.
  ///
  /// [token]: Token de Microsoft Entra ID proporcionado por el cliente.
  ///
  /// Flujo del método:
  /// 1. Prepara los datos del token en formato JSON.
  /// 2. Realiza una solicitud POST al endpoint `loginEntraId` con los datos en el cuerpo.
  /// 3. Retorna la respuesta HTTP del backend.
  /// 4. Si ocurre un error, lanza una excepción con un mensaje descriptivo.
  ///
  /// Retorna:
  /// - Un objeto `http.Response` con la respuesta del backend.
  ///
  /// Lanza:
  /// - Una excepción si ocurre un error durante la solicitud.
  Future<http.Response> loginUserMicrosoftService({
    required String token,
  }) async {
    try {
      // Prepara los datos para la solicitud
      var datos = {'entraIdToken': token};
      var jsonDatos = jsonEncode(datos);

      // Realiza la solicitud POST al backend
      final response = await httpClient.post(
        Uri.parse(loginEntraId),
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
