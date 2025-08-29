/// Modelo que representa un usuario en el sistema.
///
/// Este modelo incluye información básica del usuario, como su identificador,
/// token de autenticación y un código asociado.
///
/// ### Propiedades:
/// - **`id`**: Identificador único del usuario (opcional).
/// - **`token`**: Token de autenticación del usuario (opcional).
/// - **`codigo`**: Código asociado al usuario (opcional).
///
/// ### Métodos:
/// - **`copyWith`**: Crea una copia del usuario con un nuevo token.
/// - **`copyWithCode`**: Crea una copia del usuario con un nuevo código.
/// - **`copyWithId`**: Crea una copia del usuario con un nuevo identificador.
///
/// ### Uso:
/// Este modelo se utiliza para manejar la información básica del usuario en el sistema,
/// como la autenticación o la asociación de datos específicos.
class UserAppimotion {
  /// Constructor de la clase `UserAppimotion`.
  ///
  /// [id]: Identificador único del usuario.
  /// [token]: Token de autenticación del usuario.
  /// [codigo]: Código asociado al usuario.
  const UserAppimotion({this.id, this.token, this.codigo});

  /// Token de autenticación del usuario.
  final String? token;

  /// Código asociado al usuario.
  final String? codigo;

  /// Identificador único del usuario.
  final String? id;

  /// Crea una copia del usuario con un nuevo token.
  ///
  /// [token]: Nuevo token de autenticación.
  ///
  /// Retorna:
  /// - Una nueva instancia de `UserAppimotion` con el token actualizado.
  UserAppimotion copyWith({
    String? token,
  }) {
    return UserAppimotion(token: token ?? this.token);
  }

  /// Crea una copia del usuario con un nuevo código.
  ///
  /// [codigo]: Nuevo código asociado al usuario.
  ///
  /// Retorna:
  /// - Una nueva instancia de `UserAppimotion` con el código actualizado.
  UserAppimotion copyWithCode({
    String? codigo,
  }) {
    return UserAppimotion(codigo: codigo ?? this.codigo);
  }

  /// Crea una copia del usuario con un nuevo identificador.
  ///
  /// [codigo]: Nuevo identificador único del usuario.
  ///
  /// Retorna:
  /// - Una nueva instancia de `UserAppimotion` con el identificador actualizado.
  UserAppimotion copyWithId({
    String? codigo,
  }) {
    return UserAppimotion(codigo: codigo ?? this.codigo);
  }
}
