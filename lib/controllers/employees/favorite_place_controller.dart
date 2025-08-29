import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:appimotion_plus/controllers/controllers.dart';
import 'package:appimotion_plus/services/employes/favorite_place_service.dart';
import 'package:appimotion_plus/models/trips/favorite_place_model.dart';
import 'package:appimotion_plus/ui/widgets/dialogs/custom_dialogs.dart';
import 'package:appimotion_plus/ui/widgets/dialogs/custom_progress_dialog.dart';
import 'package:appimotion_plus/ui/widgets/dialogs/custom_session_dialogs.dart';
import 'package:appimotion_plus/ui/widgets/providers/dialgos_provider.dart';

/// Proveedor de `FavoritePlaceController` utilizando Riverpod.
/// Este proveedor inyecta las dependencias necesarias para el controlador,
/// como los servicios, diálogos personalizados y diálogos de sesión.
final favoritePlaceControllerProvider =
    Provider<FavoritePlaceController>((ref) {
  final customDialogs = ref.watch(customDialogsProvider);
  final customSessionDialogs = ref.watch(customSessionDialogsProvider);
  final customProgressDialog = ref.watch(customProgressDialogProvider);

  return FavoritePlaceController(
    FavoritePlaceService(),
    customDialogs,
    customSessionDialogs,
    customProgressDialog,
  );
});

/// Controlador para gestionar la lógica relacionada con los lugares favoritos.
/// Este controlador interactúa con el servicio `FavoritePlaceService` para realizar
/// solicitudes al backend y utiliza componentes de la interfaz de usuario para mostrar
/// diálogos de progreso, alertas y resultados al usuario.
class FavoritePlaceController {
  final FavoritePlaceService _favoritePlaceServie;
  final CustomDialogs _customDialogs;
  final CustomSessionDialogs _customSessionDialogs;
  final CustomProgressDialog _customProgressDialog;

  /// Constructor del controlador `FavoritePlaceController`.
  ///
  /// Recibe las dependencias necesarias para manejar la lógica de lugares favoritos.
  FavoritePlaceController(
    this._favoritePlaceServie,
    this._customDialogs,
    this._customSessionDialogs,
    this._customProgressDialog,
  );

  /// Método para agregar un lugar favorito.
  ///
  /// [favoritePlace]: Modelo que contiene los datos del lugar favorito a agregar.
  ///
  /// Flujo del método:
  /// 1. Muestra un diálogo de progreso mientras se realiza la solicitud.
  /// 2. Realiza la solicitud al backend utilizando `FavoritePlaceService`.
  /// 3. Procesa la respuesta del backend:
  ///    - Si la respuesta es exitosa (código 200 o 201), muestra un diálogo de éxito.
  ///    - Si ocurre un error, muestra un diálogo de error con el mensaje recibido.
  /// 4. Maneja excepciones inesperadas mostrando un mensaje de error en la consola.
  ///
  /// Retorna el ID del lugar favorito agregado si la operación es exitosa.
  Future<String> addFavoritePlaceController(
      FavoritePlaceModel favoritePlace) async {
    try {
      _customProgressDialog.show();
      final response =
          await _favoritePlaceServie.addFavoritePlaceService(favoritePlace);
      _customProgressDialog.dissmiss();
      final Map<String, dynamic> responseData = json.decode(response.body);
      if (response.statusCode == 200 || response.statusCode == 201) {
        _customDialogs.approvedAlert(description: responseData["message"]);
        return responseData['data'];
      } else {
        _customDialogs.errorAlert(
          title: "¡Ups!",
          description: responseData["Message"] ?? responseData["message"],
        );
      }
    } catch (e) {
      _customProgressDialog.dissmiss();
      log("Error al obtener datos[${e.toString()}]");
    }
    return '';
  }

  /// Método para actualizar el nombre de un lugar favorito.
  ///
  /// [id]: ID del lugar favorito a actualizar.
  /// [namePlace]: Nuevo nombre del lugar favorito.
  ///
  /// Flujo del método:
  /// 1. Muestra un diálogo de progreso mientras se realiza la solicitud.
  /// 2. Realiza la solicitud al backend utilizando `FavoritePlaceService`.
  /// 3. Procesa la respuesta del backend:
  ///    - Si la respuesta es exitosa (código 200 o 201), retorna `true`.
  ///    - Si ocurre un error, muestra un diálogo de error con el mensaje recibido.
  /// 4. Maneja excepciones inesperadas mostrando un mensaje de error en la consola.
  ///
  /// Retorna `true` si la operación es exitosa, de lo contrario `false`.
  Future<bool> updateFavoritePlaceController(
      String id, String namePlace) async {
    try {
      _customProgressDialog.show();
      final response =
          await _favoritePlaceServie.updateFavoritePlaceService(id, namePlace);
      _customProgressDialog.dissmiss();
      final Map<String, dynamic> responseData = json.decode(response.body);
      if (response.statusCode == 200 || response.statusCode == 201) {
        return true;
      } else {
        _customDialogs.errorAlert(
          title: "¡Ups!",
          description: responseData["Message"],
        );
      }
    } catch (e) {
      _customProgressDialog.dissmiss();
      log("Error al obtener datos[${e.toString()}]");
    }
    return false;
  }

  /// Método para eliminar un lugar favorito.
  ///
  /// [list]: Lista de lugares favoritos actualizada tras la eliminación.
  /// [id]: ID del lugar favorito a eliminar.
  ///
  /// Flujo del método:
  /// 1. Muestra un diálogo de progreso mientras se realiza la solicitud.
  /// 2. Realiza la solicitud al backend utilizando `FavoritePlaceService`.
  /// 3. Procesa la respuesta del backend:
  ///    - Si la respuesta es exitosa (código 200 o 201), muestra un diálogo de éxito.
  ///    - Si ocurre un error, muestra un diálogo de error con el mensaje recibido.
  /// 4. Maneja excepciones inesperadas mostrando un mensaje de error en la consola.
  ///
  /// Retorna `true` si la operación es exitosa, de lo contrario `false`.
  Future<bool> deleteFavoritePlaceController(
      List<FavoritePlaceModel> list, String id) async {
    try {
      _customProgressDialog.show();
      final response =
          await _favoritePlaceServie.deleteFavoritePlaceService(id);
      _customProgressDialog.dissmiss();
      final Map<String, dynamic> responseData = json.decode(response.body);
      if (response.statusCode == 200 || response.statusCode == 201) {
        _customDialogs.approvedAlert(description: responseData["message"]);
        return true;
      } else {
        _customDialogs.errorAlert(
          title: "¡Ups!",
          description: responseData["Message"],
        );
      }
    } catch (e) {
      _customProgressDialog.dissmiss();
      log("Error al obtener datos[${e.toString()}]");
    }
    return false;
  }

  /// Método para obtener la lista de lugares favoritos.
  ///
  /// Flujo del método:
  /// 1. Muestra un diálogo de progreso mientras se realiza la solicitud.
  /// 2. Realiza la solicitud al backend utilizando `FavoritePlaceService`.
  /// 3. Procesa la respuesta del backend:
  ///    - Si la respuesta es exitosa (código 200 o 201), retorna una lista de lugares favoritos.
  ///    - Si el código de estado es 401, muestra un diálogo de sesión expirada.
  ///    - Si ocurre un error, muestra un diálogo de error con el mensaje recibido.
  /// 4. Maneja excepciones inesperadas mostrando un mensaje de error en la consola.
  ///
  /// Retorna una lista de `FavoritePlaceModel` si la operación es exitosa.
  Future<List<FavoritePlaceModel>> getFavoritePlaceController() async {
    try {
      _customProgressDialog.show();
      final response = await _favoritePlaceServie.getFavoritePlaceService();
      _customProgressDialog.dissmiss();

      final Map<String, dynamic> responseData = json.decode(response.body);

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = responseData["data"] as List;
        return data.map((item) => FavoritePlaceModel.fromJson(item)).toList();
      } else if (response.statusCode == 401) {
        _customSessionDialogs.showSessionExpiredDialog();
      } else {
        _customDialogs.errorAlert(
          title: "¡Ups!",
          description: responseData["Message"],
        );
      }
    } catch (e) {
      _customProgressDialog.dissmiss();
      log("Error al obtener datos[${e.toString()}]");
    }
    return [];
  }
}
