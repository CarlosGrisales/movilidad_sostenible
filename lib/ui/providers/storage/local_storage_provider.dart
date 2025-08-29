import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:appimotion_plus/models/drift/travel_database.dart';
import 'package:appimotion_plus/services/local_storage/travel_service.dart';

/// Proveedor de la base de datos Drift
final travelDatabaseProvider = Provider<TravelDatabase>((ref) {
  return TravelDatabase();
});

/// Proveedor del servicio que gestiona las operaciones con Drift
final travelLocalServiceProvider = Provider<TravelService>((ref) {
  final db = ref.watch(travelDatabaseProvider);
  return TravelService(db: db);
});