import 'dart:convert';
import 'dart:developer';
import 'package:appimotion_plus/controllers/preferences/user_data_prefs.dart';
import 'package:appimotion_plus/models/employees/vehicle_model.dart';
import 'package:appimotion_plus/utils/endpoint.dart';
import 'package:http/http.dart' as http;

/// Servicio para manejar las operaciones relacionadas con los vehículos.
///
/// La clase `VehicleServices` proporciona métodos para interactuar con el backend
/// y realizar operaciones CRUD (Crear, Leer, Actualizar, Eliminar) sobre los vehículos.
class VehicleServices {
  /// Cliente HTTP utilizado para realizar solicitudes al backend.
  final http.Client httpClient;

  /// Constructor de `VehicleServices`.
  ///
  /// [httpClient]: Cliente HTTP opcional. Si no se proporciona, se utiliza un cliente por defecto.
  VehicleServices({http.Client? httpClient})
      : httpClient = httpClient ?? http.Client();

  /// Método para crear un vehículo.
  ///
  /// Este método realiza una solicitud POST al endpoint correspondiente para crear un nuevo vehículo.
  ///
  /// [vehicleModel]: Modelo que contiene los datos del vehículo a crear.
  ///
  /// Retorna:
  /// - Un objeto `http.Response` con la respuesta del backend.
  ///
  /// Lanza:
  /// - Una excepción si ocurre un error durante la solicitud.
  Future<http.Response> createVehicleService(VehicleModel vehicleModel) async {
    String? token = await UserDataPrefs().getUserToken();
    try {
      Map<String, dynamic> vehicleData = {
        'brand': vehicleModel.brand,
        'color': vehicleModel.color,
        'plate': vehicleModel.plate,
        'numberOfSeats': vehicleModel.numberOfSeats,
        'vehicleTypeId': vehicleModel.usualTransportation.transportationId,
      };

      var jsonDatos = jsonEncode(vehicleData);

      final response = await httpClient.post(
        Uri.parse(employeesPlusHome),
        headers: <String, String>{
          'Authorization': 'Bearer $token',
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

  /// Método para obtener la lista de vehículos.
  ///
  /// Este método realiza una solicitud GET al endpoint correspondiente para obtener
  /// los vehículos asociados al usuario autenticado.
  ///
  /// Retorna:
  /// - Un objeto `http.Response` con la respuesta del backend.
  ///
  /// Lanza:
  /// - Una excepción si ocurre un error durante la solicitud.
  Future<http.Response> getVehiclesService() async {
    String? token = await UserDataPrefs().getUserToken();
    try {
      final response = await httpClient.get(
        Uri.parse(employeesPlusHome),
        headers: <String, String>{
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );

      return response;
    } catch (e) {
      log("Error en el servicio al obtener vehículo [${e.toString()}]");
      throw Exception('Error en el servicio: $e');
    }
  }

  /// Método para eliminar un vehículo.
  ///
  /// Este método realiza una solicitud DELETE al endpoint correspondiente para eliminar
  /// un vehículo específico.
  ///
  /// [vehicleId]: ID del vehículo a eliminar.
  ///
  /// Retorna:
  /// - Un objeto `http.Response` con la respuesta del backend.
  ///
  /// Lanza:
  /// - Una excepción si ocurre un error durante la solicitud.
  Future<http.Response> deleteVehicleService(String vehicleId) async {
    String? token = await UserDataPrefs().getUserToken();
    try {
      final response = await httpClient.delete(
        Uri.parse("$employeesPlusHome/$vehicleId"),
        headers: <String, String>{
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );

      return response;
    } catch (e) {
      log("Error en el servicio al eliminar vehículo: ${e.toString()}");
      throw Exception('Error en el servicio: $e');
    }
  }

  /// Método para actualizar un vehículo.
  ///
  /// Este método realiza una solicitud PUT al endpoint correspondiente para actualizar
  /// los datos de un vehículo existente.
  ///
  /// [updatedVehicle]: Modelo que contiene los datos actualizados del vehículo.
  ///
  /// Retorna:
  /// - Un objeto `http.Response` con la respuesta del backend.
  ///
  /// Lanza:
  /// - Una excepción si ocurre un error durante la solicitud.
  Future<http.Response> updateVehicleService(
    VehicleModel updatedVehicle,
  ) async {
    String? token = await UserDataPrefs().getUserToken();
    try {
      Map<String, dynamic> vehicleData = {
        'vehicleId': updatedVehicle.vehicleId.toString(),
        'brand': updatedVehicle.brand.toString(),
        'color': updatedVehicle.color.toString(),
        'plate': updatedVehicle.plate.toString(),
        'numberOfSeats': updatedVehicle.numberOfSeats,
        'vehicleTypeId':
            updatedVehicle.usualTransportation.transportationId.toString(),
      };

      var jsonDatos = jsonEncode(vehicleData);

      final response = await httpClient.put(
        Uri.parse(employeesPlusHome),
        headers: <String, String>{
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
        body: jsonDatos,
      );

      return response;
    } catch (e) {
      log("Error en el servicio al actualizar vehículo: ${e.toString()}");
      throw Exception('Error en el servicio: $e');
    }
  }
}
