import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:appimotion_plus/models/manegement/headquarter_model.dart';
import 'package:appimotion_plus/models/trips/favorite_place_model.dart';
import 'package:appimotion_plus/services/manegement/headquarter_services.dart';
import 'package:appimotion_plus/ui/widgets/dialogs/custom_dialogs.dart';
import 'package:appimotion_plus/ui/widgets/dialogs/custom_progress_dialog.dart';
import 'package:appimotion_plus/ui/widgets/providers/dialgos_provider.dart';

/// Proveedor de `HeadquarterController` utilizando Riverpod.
/// Este proveedor inyecta las dependencias necesarias para el controlador,
/// como los servicios de sedes y los diálogos personalizados.
final headquarterControllerProvider = Provider<HeadquarterController>((ref) {
  final customDialogs = ref.watch(customDialogsProvider);
  final customProgressDialog = ref.watch(customProgressDialogProvider);

  return HeadquarterController(
    HeadquarterServices(),
    customDialogs,
    customProgressDialog,
  );
});

/// Controlador para manejar la lógica relacionada con las sedes y lugares favoritos.
///
/// Este controlador interactúa con el servicio `HeadquarterServices` para realizar solicitudes
/// al backend y procesar los datos relacionados con las sedes y lugares favoritos.
class HeadquarterController {
  final HeadquarterServices _headquarterServices;
  final CustomDialogs _customDialogs;
  final CustomProgressDialog _customProgressDialog;

  /// Constructor del controlador `HeadquarterController`.
  ///
  /// Recibe las dependencias necesarias para manejar las sedes y lugares favoritos.
  HeadquarterController(
    this._headquarterServices,
    this._customDialogs,
    this._customProgressDialog,
  );

  /// Método para obtener las sedes de un cliente por su ID.
  ///
  /// Este método realiza una solicitud al backend para obtener las sedes asociadas
  /// a un cliente específico, incluyendo las áreas y zonas de cada sede.
  ///
  /// [clientId]: ID del cliente.
  ///
  /// Retorna una lista de objetos `HeadquartersModel` si la operación es exitosa.
  Future<List<HeadquartersModel>> headquarterVerifyController({
    required String clientId,
  }) async {
    try {
      final response =
          await _headquarterServices.headquarterGetService(clientId: clientId);

      List<HeadquartersModel> headquarterInfo = [];
      List<AreaModel> areas = [];
      HeadquarterZoneModel? zone;

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseData = json.decode(response.body);

        for (var item in responseData["data"]) {
          // Obtener la información de la sede
          final String headquartersId = item['id'];
          final String headquartersName = item['headquartersName'];

          // Crear el objeto HeadquarterZoneModel
          final responseZone = await _headquarterServices
              .headquarterZoneService(headquarterId: headquartersId);
          final Map<String, dynamic> zoneData = json.decode(responseZone.body);
          zone = HeadquarterZoneModel.fromJson(zoneData['data']);

          // Crear la lista de áreas
          if (areas.isEmpty) {
            final responseArea = await _headquarterServices
                .headquarterAreaService(clientId: clientId);
            final Map<String, dynamic> areaData =
                json.decode(responseArea.body);
            for (var area in areaData['data']) {
              areas.add(AreaModel.fromJson(area));
            }
          }

          // Crear el objeto HeadquartersModel y agregarlo a la lista
          HeadquartersModel headquarterModel = HeadquartersModel(
            headquartersId: headquartersId,
            headquartersName: headquartersName,
            areas: areas,
            headquartersZone: zone,
          );

          headquarterInfo.add(headquarterModel);
        }
      }

      return headquarterInfo;
    } catch (error) {
      // Manejar el error
      throw Exception('Failed to load headquarters: $error');
    }
  }

  /// Método para obtener los lugares favoritos de las sedes.
  ///
  /// Este método realiza una solicitud al backend para obtener los lugares favoritos
  /// asociados a las sedes.
  ///
  /// Retorna una lista de objetos `FavoritePlaceModel` si la operación es exitosa.
  Future<List<FavoritePlaceModel>>
      getHeadquarterFavoritePlaceController() async {
    List<FavoritePlaceModel> favoritePlaceInfo = [];

    try {
      _customProgressDialog.show();
      final response =
          await _headquarterServices.getHeadquarterFavoriteLocations();
      _customProgressDialog.dissmiss();

      final Map<String, dynamic> responseData = json.decode(response.body);

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = responseData["data"] as List<dynamic>?;

        if (data != null && data.isNotEmpty) {
          favoritePlaceInfo =
              data.map((item) => FavoritePlaceModel.fromJson(item)).toList();
        }
      } else {
        _customDialogs.errorAlert(
          title: "¡Ups!",
          description: responseData["Message"],
        );
      }
    } catch (e) {
      log("Error inesperado al obtener favoritos: ${e.toString()}");
    }

    return favoritePlaceInfo;
  }
}
