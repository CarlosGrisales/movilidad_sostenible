/// Modelo que representa la información básica de un usuario.
///
/// Este modelo incluye datos como el nombre, apellido y posición del usuario.
///
/// ### Propiedades:
/// - **`name`**: Nombre del usuario.
/// - **`lastName`**: Apellido del usuario.
/// - **`position`**: Posición o área del usuario.
///
/// ### Métodos:
/// - **`fromJson`**: Crea una instancia de `GetUserModel` a partir de un mapa JSON.
/// - **`fullName`**: Devuelve el nombre completo del usuario.
/// - **`copyWith`**: Crea una copia del modelo con valores actualizados.
///
/// ### Uso:
/// Este modelo se utiliza para manejar y representar la información básica del usuario
/// en el sistema.
class GetUserModel {
  /// Nombre del usuario.
  final String name;

  /// Apellido del usuario.
  final String lastName;

  /// Posición o área del usuario.
  final String position;

  /// Constructor de la clase `GetUserModel`.
  const GetUserModel({
    required this.name,
    required this.lastName,
    required this.position,
  });

  /// Método para convertir JSON a modelo.
  factory GetUserModel.fromJson(Map<String, dynamic> json) {
    final userData = json['data'];
    return GetUserModel(
      name: userData['userName'] ?? '',
      lastName: userData['userLastname'] ?? '',
      position: userData['clientHeadquarters']?['area']?['areaName'] ?? '',
    );
  }

  /// Devuelve el nombre completo del usuario.
  String get fullName => '$name $lastName';

  /// Crea una copia del modelo con valores actualizados.
  GetUserModel copyWith({
    String? name,
    String? lastName,
    String? position,
  }) {
    return GetUserModel(
      name: name ?? this.name,
      lastName: lastName ?? this.lastName,
      position: position ?? this.position,
    );
  }
}
