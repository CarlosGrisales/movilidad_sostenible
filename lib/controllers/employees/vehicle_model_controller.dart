import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:appimotion_plus/config/providers/app_localizations_provider.dart';
import 'package:appimotion_plus/controllers/controllers.dart';
import 'package:appimotion_plus/ui/widgets/dialogs/custom_dialogs.dart';
import 'package:appimotion_plus/ui/widgets/dialogs/custom_progress_dialog.dart';
import 'package:appimotion_plus/ui/widgets/dialogs/custom_session_dialogs.dart';
import 'package:appimotion_plus/ui/widgets/providers/dialgos_provider.dart';

/// Proveedor de `VehicleController` utilizando Riverpod.
/// Este proveedor inyecta las dependencias necesarias para el controlador,
/// como los servicios, diálogos personalizados, localización y diálogos de sesión.
final vehicleControllerProvider = Provider<VehicleController>((ref) {
  final customDialogs = ref.watch(customDialogsProvider);
  final customSessionDialogs = ref.watch(customSessionDialogsProvider);
  final customProgressDialog = ref.watch(customProgressDialogProvider);
  final appLocalizations = ref.watch(appLocalizationsProvider);

  return VehicleController(
    VehicleServices(),
    customDialogs,
    customSessionDialogs,
    customProgressDialog,
    appLocalizations,
  );
});

/// Controlador para gestionar la lógica relacionada con los vehículos.
/// Este controlador interactúa con el servicio `VehicleServices` para realizar solicitudes
/// al backend y utiliza componentes de la interfaz de usuario para mostrar diálogos
/// de progreso, alertas y resultados.
class VehicleController {
  final VehicleServices _vehicleService;
  final CustomDialogs _customDialogs;
  final CustomSessionDialogs _customSessionDialogs;
  final CustomProgressDialog _customProgressDialog;
  final AppLocalizations _appLocalizations;

  /// Constructor del controlador `VehicleController`.
  ///
  /// Recibe las dependencias necesarias para manejar la lógica de vehículos.
  VehicleController(
    this._vehicleService,
    this._customDialogs,
    this._customSessionDialogs,
    this._customProgressDialog,
    this._appLocalizations,
  );

  /// Método para crear un vehículo.
  ///
  /// [vehicleModel]: Modelo del vehículo a crear.
  ///
  /// Flujo del método:
  /// 1. Muestra un diálogo de progreso mientras se realiza la solicitud.
  /// 2. Realiza la solicitud al backend utilizando `VehicleServices`.
  /// 3. Procesa la respuesta del backend:
  ///    - Si la respuesta es exitosa (código 200 o 201), retorna `true`.
  ///    - Si ocurre un error, maneja el error utilizando `_handleHttpError`.
  /// 4. Maneja excepciones inesperadas cerrando el diálogo de progreso.
  ///
  /// Retorna `true` si la operación es exitosa, de lo contrario `false`.
  Future<bool> createVehicle({
    required VehicleModel vehicleModel,
  }) async {
    try {
      _customProgressDialog.show();
      final response = await _vehicleService.createVehicleService(vehicleModel);
      _customProgressDialog.dissmiss();
      if (response.statusCode == 200 || response.statusCode == 201) {
        return true;
      } else {
        _handleHttpError(response.statusCode);
      }
    } catch (e) {
      _customProgressDialog.dissmiss();
      log('Error creando vehículo: $e');
    }
    return false;
  }

  /// Método para actualizar un vehículo.
  ///
  /// [updatedVehicle]: Modelo del vehículo actualizado.
  ///
  /// Flujo del método:
  /// 1. Muestra un diálogo de progreso mientras se realiza la solicitud.
  /// 2. Realiza la solicitud al backend utilizando `VehicleServices`.
  /// 3. Procesa la respuesta del backend:
  ///    - Si la respuesta es exitosa (código 200 o 201), retorna `true`.
  ///    - Si ocurre un error, maneja el error utilizando `_handleHttpError`.
  /// 4. Maneja excepciones inesperadas cerrando el diálogo de progreso.
  ///
  /// Retorna `true` si la operación es exitosa, de lo contrario `false`.
  Future<bool> updateVehicle(
    VehicleModel updatedVehicle,
  ) async {
    try {
      _customProgressDialog.show();
      final response =
          await _vehicleService.updateVehicleService(updatedVehicle);
      _customProgressDialog.dissmiss();
      if (response.statusCode == 200 || response.statusCode == 201) {
        return true;
      } else {
        _handleHttpError(response.statusCode);
      }
    } catch (e) {
      _customProgressDialog.dissmiss();
      log('Error actualizando vehículo: $e');
    }
    return false;
  }

  /// Método para obtener todos los vehículos.
  ///
  /// Este método realiza una solicitud al backend para obtener la lista de vehículos.
  ///
  /// Flujo del método:
  /// 1. Muestra un diálogo de progreso mientras se realiza la solicitud.
  /// 2. Realiza la solicitud al backend utilizando `VehicleServices`.
  /// 3. Procesa la respuesta del backend:
  ///    - Si la respuesta es exitosa (código 200), convierte los datos en una lista de `VehicleModel`.
  ///    - Si ocurre un error, maneja el error utilizando `_handleHttpError`.
  /// 4. Maneja excepciones inesperadas cerrando el diálogo de progreso.
  ///
  /// Retorna una lista de objetos `VehicleModel` si la operación es exitosa.
  Future<List<VehicleModel>> getAllVehiclesAll() async {
    List<VehicleModel> vehiclesList = [];
    try {
      _customProgressDialog.show();
      final response = await _vehicleService.getVehiclesService();
      _customProgressDialog.dissmiss();
      if (response.statusCode == 200) {
        final List<dynamic> vehiclesJson = jsonDecode(response.body)['data'];
        for (var vehicleJson in vehiclesJson) {
          vehiclesList.add(VehicleModel.fromJson(vehicleJson));
        }
      } else {
        _handleHttpError(response.statusCode);
      }
    } catch (e) {
      _customProgressDialog.dissmiss();
      log('Error obteniendo vehículos: $e');
    }
    return vehiclesList;
  }

  /// Método para eliminar un vehículo.
  ///
  /// [vehicleId]: ID del vehículo a eliminar.
  ///
  /// Flujo del método:
  /// 1. Muestra un diálogo de progreso mientras se realiza la solicitud.
  /// 2. Realiza la solicitud al backend utilizando `VehicleServices`.
  /// 3. Procesa la respuesta del backend:
  ///    - Si la respuesta es exitosa (código 200 o 204), muestra un diálogo de éxito.
  ///    - Si ocurre un error, maneja el error utilizando `_handleHttpError`.
  /// 4. Maneja excepciones inesperadas cerrando el diálogo de progreso.
  Future<void> deleteVehicle({required String vehicleId}) async {
    try {
      _customProgressDialog.show();
      final response = await _vehicleService.deleteVehicleService(vehicleId);
      _customProgressDialog.dissmiss();
      if (response.statusCode == 200 || response.statusCode == 204) {
        _customDialogs.approvedAlert(
          description: "Vehicle deleted",
        );
      } else {
        _handleHttpError(response.statusCode);
      }
    } catch (e) {
      _customProgressDialog.dissmiss();
      log('Error eliminando vehículo: $e');
    }
  }

  /// Método privado para manejar errores HTTP.
  ///
  /// [statusCode]: Código de estado HTTP recibido en la respuesta.
  ///
  /// Este método maneja los errores HTTP comunes:
  /// - Si el código de estado es 401, muestra un diálogo de sesión expirada.
  /// - Si el código de estado es 500, muestra un mensaje de error del servidor.
  /// - Para otros códigos de estado, muestra un mensaje genérico de error.
  void _handleHttpError(int statusCode) {
    if (statusCode == 401) {
      _customSessionDialogs.showSessionExpiredDialog();
    } else {
      _customDialogs.errorAlert(
        title: "¡Ups!",
        description: statusCode == 500
            ? _appLocalizations.servererror
            : _appLocalizations.somethingWentWrong,
      );
    }
  }
}
