/// Archivo `geocoding_google.dart`.
///
/// Este archivo contiene la clase `Geocoding`, que proporciona métodos para obtener información
/// geográfica, como direcciones y zonas, utilizando coordenadas geográficas y servicios externos.

import 'package:appimotion_plus/controllers/super_admin/super_admin_controller.dart';
import 'package:appimotion_plus/models/super_admin/zone_model.dart';
import 'package:appimotion_plus/models/trips/trip_zone_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geocoding/geocoding.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

/// Proveedor de `Geocoding`.
///
/// Este proveedor utiliza `flutter_riverpod` para proporcionar una instancia de la clase `Geocoding`.
final geocodinProvider = Provider<Geocoding>((ref) {
  final superAdminController = ref.watch(superAdminControllerProvider);

  return Geocoding(
    superAdminController,
  );
});

/// Clase `Geocoding`.
///
/// Esta clase proporciona métodos para obtener direcciones y zonas basadas en coordenadas geográficas.
class Geocoding {
  /// Controlador de SuperAdmin para obtener información de zonas.
  final SuperAdminController _superAdminController;

  /// Constructor de la clase `Geocoding`.
  Geocoding(this._superAdminController);

  /// Obtiene la dirección de origen a partir de una posición geográfica.
  ///
  /// ### Parámetros:
  /// - **`position`**: Coordenadas geográficas (`LatLng`).
  ///
  /// ### Retorno:
  /// - Una lista de cadenas que contiene el país, área administrativa y localidad más frecuente.
  Future<List<String>> getOriginAddress(LatLng position) async {
    try {
      await setLocaleIdentifier("es_ES");
      List<Placemark> placeMarks =
          await placemarkFromCoordinates(position.latitude, position.longitude);

      if (placeMarks.isNotEmpty) {
        String? mostFrequentLocality =
            await _getMostFrequentLocality(position, placeMarks);

        if (mostFrequentLocality != null) {
          return [
            placeMarks[0].country!,
            placeMarks[0].administrativeArea!,
            mostFrequentLocality,
          ];
        } else {
          return [];
        }
      } else {
        return [];
      }
    } catch (e) {
      return [];
    }
  }

  /// Obtiene la localidad más frecuente de una lista de `Placemark`.
  ///
  /// ### Parámetros:
  /// - **`position`**: Coordenadas geográficas (`LatLng`).
  /// - **`placeMarks`**: Lista de `Placemark` obtenida de las coordenadas.
  ///
  /// ### Retorno:
  /// - La localidad más frecuente como cadena, o `null` si no se encuentra.
  Future<String?> _getMostFrequentLocality(
      LatLng position, List<Placemark> placeMarks) async {
    try {
      if (placeMarks.isNotEmpty) {
        // Mapa para contar las ocurrencias de cada localidad.
        Map<String, int> localityCounts = {};

        for (var place in placeMarks) {
          String locality = place.locality ?? '';

          // Ignorar localidades vacías.
          if (locality.isNotEmpty) {
            localityCounts[locality] = (localityCounts[locality] ?? 0) + 1;
          }
        }

        // Verificar si se encontró al menos una localidad válida.
        if (localityCounts.isNotEmpty) {
          // Encontrar la localidad que más se repite.
          return localityCounts.entries
              .reduce((a, b) => a.value > b.value ? a : b)
              .key;
        } else {
          // Si no hay localidades válidas, usar subAdministrativeArea.
          Map<String, int> subAreaCounts = {};

          for (var place in placeMarks) {
            String subAdministrativeArea = place.subAdministrativeArea ?? '';

            // Ignorar áreas vacías.
            if (subAdministrativeArea.isNotEmpty) {
              subAreaCounts[subAdministrativeArea] =
                  (subAreaCounts[subAdministrativeArea] ?? 0) + 1;
            }
          }

          // Encontrar el subAdministrativeArea que más se repite.
          if (subAreaCounts.isNotEmpty) {
            return subAreaCounts.entries
                .reduce((a, b) => a.value > b.value ? a : b)
                .key;
          }
        }
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  /// Obtiene la zona correspondiente a un destino.
  ///
  /// ### Parámetros:
  /// - **`destination`**: Coordenadas geográficas del destino (`LatLng`).
  ///
  /// ### Retorno:
  /// - Un objeto `TripZone` que representa la zona del destino.
  ///
  /// ### Excepciones:
  /// - Lanza una excepción si no se puede obtener la zona.
  Future<TripZone> getZoneForDestination(LatLng destination) async {
    List<String> originAddress = await getOriginAddress(destination);

    Zones? zone = await _superAdminController.getDestinationZonesController(
        data: originAddress);

    if (zone != null) {
      return TripZone(
        zoneId: zone.zone.zoneId,
        country: zone.zone.country,
        countryState: CountryState(
          stateId: zone.zone.countryState.stateId,
          state: zone.zone.countryState.state,
          city: City(
            cityId: zone.zone.countryState.city.cityId,
            cityName: zone.zone.countryState.city.cityName,
          ),
        ),
      );
    } else {
      throw Exception("No se pudo obtener la zona para el destino.");
    }
  }
}
