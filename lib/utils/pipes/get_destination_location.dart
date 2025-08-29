/// Función `getDestinationLocation`.
///
/// Esta función utiliza la biblioteca `geocoding` para obtener la dirección de una ubicación
/// específica a partir de sus coordenadas de latitud y longitud.
///
/// ### Parámetros:
/// - **`lat`**: Latitud de la ubicación (puede ser nula).
/// - **`long`**: Longitud de la ubicación (puede ser nula).
///
/// ### Retorno:
/// - Retorna un `String` con la dirección formateada de la ubicación, o una cadena vacía si no se encuentra.
///
/// ### Manejo de errores:
/// - Si ocurre un error durante la obtención de la dirección, retorna una cadena vacía.
import 'package:appimotion_plus/services/local_storage/geocoding_service.dart';
import 'package:geocoding/geocoding.dart';

Future<String> getDestinationLocation(
    double? lat, double? long, GeocodingService geocodingService) async {
  try {
    String viaPrincipal = '';
    List<Placemark> placemarks =
        await geocodingService.placemarkFromCoordinates(lat!, long!);

    if (placemarks.isNotEmpty) {
      if (placemarks[0].subThoroughfare != '' &&
          placemarks[0].thoroughfare != '') {
        viaPrincipal =
            "${placemarks[0].thoroughfare} #${placemarks[0].subThoroughfare}";
      } else if (placemarks[0].thoroughfare != '') {
        viaPrincipal = "${placemarks[0].thoroughfare}, ${placemarks[0].street}";
      } else {
        viaPrincipal = placemarks[0].street!;
      }
      return viaPrincipal;
    }

    return '';
  } catch (e) {
    return '';
  }
}
