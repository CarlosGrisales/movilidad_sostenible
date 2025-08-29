import 'dart:convert';
import 'dart:developer';
import 'package:appimotion_plus/config/l10n/app_localizations.dart';
import 'package:appimotion_plus/config/providers/app_localizations_provider.dart';
import 'package:appimotion_plus/controllers/preferences/user_data_prefs.dart';
import 'package:appimotion_plus/models/manegement/gender_model.dart';
import 'package:appimotion_plus/models/super_admin/telephoneprefix_model.dart';
import 'package:appimotion_plus/models/super_admin/zone_model.dart';
import 'package:appimotion_plus/services/super_admin/super_admin_service.dart';
import 'package:appimotion_plus/ui/widgets/dialogs/custom_dialogs.dart';
import 'package:appimotion_plus/ui/widgets/dialogs/custom_progress_dialog.dart';
import 'package:appimotion_plus/ui/widgets/dialogs/custom_session_dialogs.dart';
import 'package:appimotion_plus/ui/widgets/providers/dialgos_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Proveedor de `SuperAdminController` utilizando Riverpod.
///
/// Este proveedor inyecta las dependencias necesarias para el controlador,
/// como los servicios de administración, diálogos personalizados y localización.
final superAdminControllerProvider = Provider<SuperAdminController>((ref) {
  final customDialogs = ref.watch(customDialogsProvider);
  final customProgressDialog = ref.watch(customProgressDialogProvider);
  final customSessionDialogs = ref.watch(customSessionDialogsProvider);
  final appLocalizations = ref.watch(appLocalizationsProvider);
  final userDataPrefs = ref.watch(userDataPrefsProvider);

  return SuperAdminController(
    SuperAdminServices(),
    customDialogs,
    appLocalizations,
    customProgressDialog,
    customSessionDialogs,
    userDataPrefs,
  );
});

/// Controlador para manejar la lógica relacionada con la administración de superusuarios.
///
/// Este controlador interactúa con el servicio `SuperAdminServices` para realizar solicitudes
/// al backend y procesar los datos relacionados con la administración, como la verificación
/// de géneros, prefijos, ventanas de mantenimiento y zonas.
class SuperAdminController {
  final SuperAdminServices _superAdminService;
  final CustomDialogs _customDialogs;
  final AppLocalizations _appLocalizations;
  final CustomProgressDialog _customProgressDialog;
  final CustomSessionDialogs _customSessionDialogs;
  final UserDataPrefs _userDataPrefs;

  /// Constructor del controlador `SuperAdminController`.
  ///
  /// Recibe las dependencias necesarias para manejar las operaciones de administración.
  SuperAdminController(
    this._superAdminService,
    this._customDialogs,
    this._appLocalizations,
    this._customProgressDialog,
    this._customSessionDialogs,
    this._userDataPrefs,
  );

  /// Método para verificar los géneros disponibles.
  ///
  /// Retorna una lista de objetos `GenderModel` si la operación es exitosa.
  Future<List<GenderModel>> genderVerifyController() async {
    try {
      final response = await _superAdminService.getGenderService();
      List<GenderModel> genderInfo = [];
      if (response.statusCode == 200 || response.statusCode == 201) {
        final Map<String, dynamic> responseData = json.decode(response.body);
        for (var item in responseData["data"]) {
          genderInfo.add(GenderModel(
              item['id'], item['name'], item['urlIcon'], item['isActive']));
        }
        return genderInfo;
      }
      return genderInfo;
    } catch (e) {
      log("Error al obtener los géneros: ${e.toString()}");
      throw Exception("Error: $e");
    }
  }

  /// Método para verificar los prefijos disponibles.
  ///
  /// Retorna una lista de objetos `PrefixModel` si la operación es exitosa.
  Future<List<PrefixModel>> prefixVerificationController() async {
    try {
      final response = await _superAdminService.getPrefixService();
      List<PrefixModel> prefixInfo = [];
      if (response.statusCode == 200 || response.statusCode == 201) {
        final Map<String, dynamic> responseData = json.decode(response.body);
        for (var item in responseData["data"]) {
          prefixInfo.add(PrefixModel(
              id: item['id'],
              country: item['country'],
              prefix: item['prefix']));
        }
        return prefixInfo;
      }
      return prefixInfo;
    } catch (e) {
      log("Error al obtener los prefijos: ${e.toString()}");
      throw Exception("Error: $e");
    }
  }

  /// Método para verificar si hay una ventana de mantenimiento activa.
  ///
  /// Retorna `true` si la ventana de mantenimiento está activa, de lo contrario `false`.
  Future<bool> maintenanceWindowController() async {
    try {
      _customProgressDialog.show();
      final response = await _superAdminService.maintenanceWindowService();
      _customProgressDialog.dissmiss();
      if (response.statusCode == 200 || response.statusCode == 201) {
        final Map<String, dynamic> responseData = json.decode(response.body);
        final maintenance = responseData["data"]["maintenance"];

        if (maintenance) {
          _customDialogs.errorAlert(
            title: "¡Ups!",
            description: responseData["message"],
          );
        }
        return maintenance;
      } else {
        _handleHttpError(response.statusCode);
        return false;
      }
    } catch (e) {
      _customProgressDialog.dissmiss();
      log("Error al verificar ventana de mantenimiento: $e");
      return false;
    }
  }

  /// Método para obtener las zonas de destino.
  ///
  /// [data]: Lista que contiene el país, estado y ciudad.
  ///
  /// Retorna un objeto `Zones` si la operación es exitosa, de lo contrario `null`.
  Future<Zones?> getDestinationZonesController(
      {required List<String> data}) async {
    try {
      final response = await _superAdminService.getZonesService(
          country: data[0], state: data[1], city: data[2]);

      if (response.statusCode == 200 || response.statusCode == 201) {
        return zonesFromJson(response.body);
      }
    } catch (e) {
      log("Error al obtener zonas de destino: ${e.toString()}");
    }
    return null;
  }

  /// Método para manejar errores HTTP.
  ///
  /// [statusCode]: Código de estado HTTP recibido en la respuesta.
  /// [message]: Mensaje opcional para mostrar en caso de error.
  ///
  /// Este método maneja los errores HTTP comunes:
  /// - Si el código de estado es 401, muestra un diálogo de sesión expirada.
  /// - Si el código de estado es 500, muestra un mensaje de error del servidor.
  /// - Para otros códigos de estado, muestra un mensaje genérico de error.
  void _handleHttpError(int statusCode, [String? message]) {
    if (statusCode == 401) {
      _customSessionDialogs.showSessionExpiredDialog();
    } else {
      _customDialogs.errorAlert(
        title: "¡Ups!",
        description: statusCode == 500
            ? _appLocalizations.servererror
            : message ?? _appLocalizations.somethingWentWrong,
      );
    }
  }

  /// Método para obtener las zonas del usuario.
  ///
  /// [data]: Lista que contiene el país, estado y ciudad.
  ///
  /// Este método actualiza las preferencias del usuario con las zonas obtenidas.
  Future<void> getUserZonesController({
    required List<String> data,
  }) async {
    try {
      final response = await _superAdminService.getZonesService(
          country: data[0], state: data[1], city: data[2]);

      if (response.statusCode == 200 || response.statusCode == 201) {
        List<String> zoneId = [];
        List<String> zoneName = [];
        final Zones responseData = zonesFromJson(response.body);
        zoneId.add(responseData.zone.zoneId);
        zoneId.add(responseData.zone.countryState.stateId);
        zoneId.add(responseData.zone.countryState.city.cityId);

        zoneName.add(responseData.zone.country);
        zoneName.add(responseData.zone.countryState.state);
        zoneName.add(responseData.zone.countryState.city.cityName);

        await _userDataPrefs.isUserInZone(true);
        await _userDataPrefs.setZoneId(zoneId);
        await _userDataPrefs.setZoneName(zoneName);
      } else if (response.statusCode == 404) {
        await _userDataPrefs.isUserInZone(false);
        await _userDataPrefs.deleteZoneId();
        await _userDataPrefs.deleteZoneName();

        _customDialogs.errorAlert(
          title: _appLocalizations.zones_controller_dialog_error_title_text,
          description:
              _appLocalizations.zones_controller_dialog_error_description_text,
        );
      }
    } catch (e) {
      log("Error al obtener zonas: ${e.toString()}");
    }
  }
}
