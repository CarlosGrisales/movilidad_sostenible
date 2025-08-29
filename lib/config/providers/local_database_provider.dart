/// Proveedor de la base de datos local.
///
/// Este proveedor utiliza `flutter_riverpod` para proporcionar acceso a la base de datos local
/// `TravelDatabase`, que se utiliza para gestionar datos relacionados con los viajes.
///
/// ### Dependencias:
/// - **`TravelDatabase`**: Clase que representa la base de datos local.
///
/// ### Uso:
/// Este proveedor se utiliza para acceder a la instancia de la base de datos local en la aplicación.
import 'package:appimotion_plus/models/drift/travel_database.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Proveedor de `TravelDatabase` para manejar la base de datos local.
final travelDatabaseProvider = Provider<TravelDatabase>((ref) {
  /// Retorna una instancia de `TravelDatabase`.
  return TravelDatabase(); // Asegúrate de inicializar correctamente.
});
