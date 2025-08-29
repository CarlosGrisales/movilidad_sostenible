/// Modelo que representa un vehículo asociado a un usuario.
///
/// Este modelo incluye información detallada sobre el vehículo, como su marca,
/// color, placa, número de asientos y el transporte usual asociado.
///
/// ### Propiedades:
/// - **`vehicleId`**: Identificador único del vehículo (opcional).
/// - **`brand`**: Marca del vehículo.
/// - **`color`**: Color del vehículo.
/// - **`plate`**: Placa del vehículo.
/// - **`numberOfSeats`**: Número de asientos disponibles en el vehículo.
/// - **`usualTransportation`**: Transporte usual asociado al vehículo.
///
/// ### Métodos:
/// - **`fromJson`**: Crea una instancia de `VehicleModel` a partir de un mapa JSON.
/// - **`toJson`**: Convierte una instancia de `VehicleModel` en un mapa JSON.
///
/// ### Uso:
/// Este modelo se utiliza para manejar datos relacionados con los vehículos
/// en el sistema, como la creación, actualización o visualización de información
/// del vehículo.
import 'package:appimotion_plus/models/employees/user_profile_model.dart';

class VehicleModel {
  String? vehicleId;
  String brand;
  String color;
  String plate;
  int numberOfSeats;
  UsualTransportation usualTransportation;

  VehicleModel({
    this.vehicleId,
    required this.brand,
    required this.color,
    required this.plate,
    required this.numberOfSeats,
    required this.usualTransportation,
  });

  factory VehicleModel.fromJson(Map<String, dynamic> json) {
    return VehicleModel(
      vehicleId: json['id'] as String?,
      brand: json['brand'] ?? 'DefaultBrand',
      color: json['color'] ?? 'DefaultColor',
      plate: json['plate'] ?? 'DefaultPlate',
      numberOfSeats: json['numberOfSeats'] ?? 0,
      usualTransportation:
          UsualTransportation.fromJson(json["usualTransportation"]),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': vehicleId,
      'brand': brand,
      'color': color,
      'plate': plate,
      'numberOfSeats': numberOfSeats,
      'usualTransportation': usualTransportation.toJson(),
    };
  }
}
