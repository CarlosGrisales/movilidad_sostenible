import 'package:appimotion_plus/models/drift/tables/travel_table.dart';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import 'dart:io';

part 'travel_database.g.dart'; // Obligatorio para generar el código

/// Base de datos `TravelDatabase` para gestionar la tabla `TravelsDrift`.
///
/// Esta base de datos utiliza Drift para manejar la persistencia local de los datos
/// relacionados con los viajes, como la latitud, longitud y velocidad.
@DriftDatabase(tables: [TravelsDrift]) // Nombre exacto de la clase Table
class TravelDatabase extends _$TravelDatabase {
  /// Constructor de `TravelDatabase`.
  ///
  /// Inicializa la conexión a la base de datos utilizando `_openConnection`.
  TravelDatabase() : super(_openConnection());

  /// Versión del esquema de la base de datos.
  ///
  /// Incrementa este valor si realizas cambios en la estructura de las tablas.
  @override
  int get schemaVersion => 1;
}

/// Método para abrir la conexión a la base de datos.
///
/// Utiliza `LazyDatabase` para inicializar la base de datos en el directorio
/// de documentos de la aplicación.
LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dir = await getApplicationDocumentsDirectory();
    final file = File(p.join(dir.path, 'appimotion_plus.db'));
    return NativeDatabase(file);
  });
}
