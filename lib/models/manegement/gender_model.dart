/// Modelo que representa un género en el sistema.
///
/// Este modelo incluye información básica sobre un género, como su identificador,
/// nombre, URL del ícono asociado y si está activo.
///
/// ### Propiedades:
/// - **`id`**: Identificador único del género (opcional).
/// - **`name`**: Nombre del género (opcional).
/// - **`urlIcon`**: URL del ícono asociado al género (opcional).
/// - **`isActive`**: Indica si el género está activo (opcional).
///
/// ### Uso:
/// Este modelo se utiliza para manejar datos relacionados con los géneros en el sistema.
class GenderModel {
  /// Identificador único del género.
  String? id;

  /// Nombre del género.
  String? name;

  /// URL del ícono asociado al género.
  String? urlIcon;

  /// Indica si el género está activo.
  bool? isActive;

  /// Constructor de la clase `GenderModel`.
  GenderModel(this.id, this.name, this.urlIcon, this.isActive);
}
