import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'package:appimotion_plus/controllers/preferences/user_data_prefs.dart';
import 'package:appimotion_plus/models/trips/favorite_place_model.dart';
import 'package:appimotion_plus/utils/endpoint.dart';
import 'package:http/http.dart' as http;

/// Servicio para manejar las operaciones relacionadas con los lugares favoritos.
///
/// La clase `FavoritePlaceService` proporciona métodos para interactuar con el backend
/// y realizar operaciones CRUD (Crear, Leer, Actualizar, Eliminar) sobre los lugares favoritos.
class FavoritePlaceService {
  /// Cliente HTTP utilizado para realizar solicitudes al backend.
  final http.Client httpClient;

  /// Constructor de `FavoritePlaceService`.
  ///
  /// [httpClient]: Cliente HTTP opcional. Si no se proporciona, se utiliza un cliente por defecto.
  FavoritePlaceService({http.Client? httpClient})
      : httpClient = httpClient ?? http.Client();

  /// Método para agregar un lugar favorito.
  ///
  /// Este método realiza una solicitud POST al endpoint correspondiente para agregar
  /// un nuevo lugar favorito.
  ///
  /// [favoritePlaceModel]: Modelo que contiene los datos del lugar favorito a agregar.
  ///
  /// Retorna:
  /// - Un objeto `http.Response` con la respuesta del backend.
  ///
  /// Lanza:
  /// - Una excepción si ocurre un error durante la solicitud.
  Future<http.Response> addFavoritePlaceService(
      FavoritePlaceModel favoritePlaceModel) async {
    String? token = await UserDataPrefs().getUserToken();
    try {
      var data = {
        "latitude": favoritePlaceModel.latitude,
        "longitude": favoritePlaceModel.longitude,
        "addressDestination": favoritePlaceModel.addressDestination,
        "namePlace": favoritePlaceModel.namePlace
      };
      var jsonDatos = jsonEncode(data);
      final response = await httpClient.post(Uri.parse(favoritePlace),
          headers: <String, String>{
            'Content-Type': 'application/json',
            'Authorization': 'Bearer $token',
          },
          body: jsonDatos);
      return response;
    } catch (e) {
      log("Error en el servicio [${e.toString()}]");
      throw Exception('Error en el servicio: $e');
    }
  }

  /// Método para actualizar un lugar favorito.
  ///
  /// Este método realiza una solicitud PUT al endpoint correspondiente para actualizar
  /// el nombre de un lugar favorito existente.
  ///
  /// [id]: ID del lugar favorito a actualizar.
  /// [namePlace]: Nuevo nombre del lugar favorito.
  ///
  /// Retorna:
  /// - Un objeto `http.Response` con la respuesta del backend.
  ///
  /// Lanza:
  /// - Una excepción si ocurre un error durante la solicitud.
  Future<http.Response> updateFavoritePlaceService(
      String id, String namePlace) async {
    String? token = await UserDataPrefs().getUserToken();
    try {
      var data = {"favoritePlaceId": id, "namePlace": namePlace};
      var jsonDatos = jsonEncode(data);

      final response = await httpClient.put(Uri.parse(favoritePlace),
          headers: <String, String>{
            'Content-Type': 'application/json',
            'Authorization': 'Bearer $token',
          },
          body: jsonDatos);
      return response;
    } catch (e) {
      log("Error en el servicio [${e.toString()}]");
      throw Exception('Error en el servicio: $e');
    }
  }

  /// Método para eliminar un lugar favorito.
  ///
  /// Este método realiza una solicitud DELETE al endpoint correspondiente para eliminar
  /// un lugar favorito existente.
  ///
  /// [id]: ID del lugar favorito a eliminar.
  ///
  /// Retorna:
  /// - Un objeto `http.Response` con la respuesta del backend.
  ///
  /// Lanza:
  /// - Una excepción si ocurre un error durante la solicitud.
  Future<http.Response> deleteFavoritePlaceService(String id) async {
    String? token = await UserDataPrefs().getUserToken();
    try {
      final response = await httpClient
          .delete(Uri.parse('$favoritePlace/$id'), headers: <String, String>{
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      });
      return response;
    } catch (e) {
      log("Error en el servicio [${e.toString()}]");
      throw Exception('Error en el servicio: $e');
    }
  }

  /// Método para obtener la lista de lugares favoritos.
  ///
  /// Este método realiza una solicitud GET al endpoint correspondiente para obtener
  /// todos los lugares favoritos del usuario.
  ///
  /// Retorna:
  /// - Un objeto `http.Response` con la respuesta del backend.
  ///
  /// Lanza:
  /// - Una excepción si ocurre un error durante la solicitud.
  Future<http.Response> getFavoritePlaceService() async {
    String? token = await UserDataPrefs().getUserToken();
    try {
      final response = await httpClient
          .get(Uri.parse(favoritePlace), headers: <String, String>{
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      });
      return response;
    } catch (e) {
      log("Error en el servicio [${e.toString()}]");
      throw Exception('Error en el servicio: ${e.toString()}');
    }
  }
}
