import 'package:drift/drift.dart';

/// Tabla `TravelsDrift` para almacenar información sobre los viajes.
///
/// Esta tabla se utiliza en la base de datos local gestionada por Drift para
/// almacenar datos relacionados con los viajes, como la latitud, longitud y velocidad.
class TravelsDrift extends Table {
  /// Identificador único para cada registro de viaje.
  IntColumn get id => integer().autoIncrement()();

  /// Latitud del punto registrado durante el viaje.
  RealColumn get latitude => real()();

  /// Longitud del punto registrado durante el viaje.
  RealColumn get longitude => real()();

  /// Velocidad registrada en el punto del viaje.
  RealColumn get speed => real()();
}
