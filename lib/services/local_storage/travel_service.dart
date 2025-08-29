import 'package:drift/drift.dart';
import 'package:appimotion_plus/models/drift/travel_database.dart';

/// Servicio para manejar las operaciones relacionadas con los datos de viajes almacenados localmente.
///
/// La clase `TravelService` proporciona métodos para interactuar con la base de datos local
/// utilizando Drift, permitiendo realizar operaciones CRUD (Crear, Leer, Actualizar, Eliminar)
/// sobre los datos de viajes.
class TravelService {
  /// Instancia de la base de datos local.
  final TravelDatabase db;

  /// Constructor de `TravelService`.
  ///
  /// [db]: Instancia de la base de datos `TravelDatabase` requerida para realizar las operaciones.
  TravelService({required this.db});

  /// Método para limpiar la tabla de viajes.
  ///
  /// Este método elimina todos los registros de la tabla `travelsDrift`.
  ///
  /// Retorna:
  /// - Un `Future<void>` que se completa cuando la operación finaliza.
  Future<void> clearTable() async {
    await db.delete(db.travelsDrift).go();
  }

  /// Método para obtener todos los datos de viajes.
  ///
  /// Este método realiza una consulta a la tabla `travelsDrift` y retorna todos los registros.
  ///
  /// Retorna:
  /// - Una lista de objetos `TravelsDriftData` que representan los datos de los viajes.
  Future<List<TravelsDriftData>> getTravelData() async {
    return await db.select(db.travelsDrift).get();
  }

  /// Método para obtener el último viaje registrado.
  ///
  /// Este método realiza una consulta a la tabla `travelsDrift` y retorna el último registro
  /// basado en el ID en orden descendente.
  ///
  /// Retorna:
  /// - Un objeto `TravelsDriftData` que representa el último viaje registrado.
  Future<TravelsDriftData> getLastTravel() async {
    return await (db.select(db.travelsDrift)
          ..orderBy([(t) => OrderingTerm.desc(t.id)])
          ..limit(1))
        .getSingle();
  }

  /// Método para insertar un nuevo viaje.
  ///
  /// Este método inserta un nuevo registro en la tabla `travelsDrift` con los datos proporcionados.
  ///
  /// [latitude]: Latitud del viaje.
  /// [longitude]: Longitud del viaje.
  /// [speed]: Velocidad registrada durante el viaje.
  ///
  /// Retorna:
  /// - Un `Future<void>` que se completa cuando la operación finaliza.
  Future<void> insertTravel({
    required double latitude,
    required double longitude,
    required double speed,
  }) async {
    final companion = TravelsDriftCompanion(
      latitude: Value(latitude),
      longitude: Value(longitude),
      speed: Value(speed),
    );
    await db.into(db.travelsDrift).insert(companion);
  }
}
