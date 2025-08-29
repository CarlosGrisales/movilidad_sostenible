import 'dart:convert';
import 'package:appimotion_plus/controllers/preferences/user_data_prefs.dart';
import 'package:appimotion_plus/utils/endpoint.dart';
import 'package:http/http.dart' as http;

/// Servicio para manejar las operaciones relacionadas con los premios.
///
/// La clase `AwardService` proporciona métodos para interactuar con el backend
/// y realizar operaciones relacionadas con la redención de premios.
class AwardService {
  /// Cliente HTTP utilizado para realizar solicitudes al backend.
  final http.Client httpClient;

  /// Constructor de `AwardService`.
  ///
  /// [httpClient]: Cliente HTTP opcional. Si no se proporciona, se utiliza un cliente por defecto.
  AwardService({http.Client? httpClient})
      : httpClient = httpClient ?? http.Client();

  /// Método para redimir un premio de una campaña.
  ///
  /// Este método realiza una solicitud POST al endpoint correspondiente para redimir
  /// un premio asociado a una campaña específica.
  ///
  /// [campaignId]: ID de la campaña a la que pertenece el premio.
  /// [awardId]: ID del premio que se desea redimir.
  ///
  /// Flujo del método:
  /// 1. Obtiene el token del usuario desde las preferencias locales utilizando `UserDataPrefs`.
  /// 2. Realiza una solicitud POST al endpoint `redeemAward` con los datos necesarios.
  /// 3. Retorna la respuesta HTTP del backend.
  /// 4. Si ocurre un error, lanza una excepción con un mensaje descriptivo.
  ///
  /// Retorna:
  /// - Un objeto `http.Response` con la respuesta del backend.
  ///
  /// Lanza:
  /// - Una excepción si ocurre un error durante la solicitud.
  Future<http.Response> userRedeemAward(
      String campaignId, String awardId) async {
    // Obtiene el token del usuario
    String? token = await UserDataPrefs().getUserToken();
    try {
      // Realiza la solicitud POST al backend
      final response = await httpClient.post(
        Uri.parse(redeemAward),
        headers: <String, String>{
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({"campaignId": campaignId, "awardId": awardId}),
      );

      // Retorna la respuesta del backend
      return response;
    } catch (e) {
      // Lanza una excepción en caso de error
      throw Exception('Error in user campaign: $e');
    }
  }
}
