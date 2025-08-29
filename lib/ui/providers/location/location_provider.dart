import 'dart:async';
import 'dart:ui' as ui;
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';
import 'package:movilidad_sostenible/config/l10n/app_localizations.dart'
    show AppLocalizations;
import 'package:movilidad_sostenible/config/providers/app_localizations_provider.dart';
import 'package:movilidad_sostenible/ui/widgets/dialogs/custom_dialogs.dart';
import 'package:movilidad_sostenible/ui/widgets/providers/dialgos_provider.dart';

/// Proveedor de estado para `LocationProvider`.
///
/// Este proveedor utiliza `flutter_riverpod` para gestionar el estado de la ubicación.
final locationProvider = StateProvider<LocationProvider>((ref) {
  final dialogs = ref.watch(customDialogsProvider);
  final appLocalizations = ref.watch(appLocalizationsProvider);
  return LocationProvider(dialogs: dialogs, appLocalizations: appLocalizations);
});

/// Clase `LocationProvider`.
///
/// Esta clase gestiona la lógica relacionada con la ubicación del usuario y el control del mapa.
class LocationProvider {
  /// Controlador para el mapa de Google.
  late Completer<GoogleMapController> googleMapsController = Completer();

  /// Coordenadas de destino predeterminadas.
  LatLng destinationCoordinates = const LatLng(6.2138, -75.6138);

  /// Diálogos personalizados para mostrar alertas.
  final CustomDialogs dialogs;

  /// Localizaciones de la aplicación para manejar textos traducidos.
  final AppLocalizations appLocalizations;

  /// Marcador de la ubicación del usuario.
  Marker? userLocation;

  /// Posición inicial de la cámara del mapa.
  CameraPosition initialCameraPosition = const CameraPosition(
    target: LatLng(6.2138, -75.6138),
    zoom: 14.4746,
  );

  /// Constructor de la clase `LocationProvider`.
  LocationProvider({required this.dialogs, required this.appLocalizations});

  /// Mueve la cámara del mapa a una posición específica.
  ///
  /// ### Parámetros:
  /// - **`target`**: Coordenadas de destino (`LatLng`).
  /// - **`controller`**: Controlador del mapa de Google.
  /// - **`zoom`**: Nivel de zoom (por defecto es 16).
  /// - **`bearing`**: Rotación de la cámara (por defecto es 0).
  Future<void> moveMapCamera(
    LatLng target,
    GoogleMapController controller, {
    double zoom = 16,
    double bearing = 0,
  }) async {
    final newCameraPosition = CameraPosition(
      target: target,
      zoom: zoom,
      bearing: bearing,
    );
    await controller.animateCamera(
      CameraUpdate.newCameraPosition(newCameraPosition),
    );
  }

  /// Obtiene la ubicación actual del usuario.
  ///
  /// ### Retorno:
  /// - Retorna la posición actual del usuario (`Position`) o lanza un error si no es posible obtenerla.
  Future<Position> getMyCurrentLocation() async {
    bool serviceEnabled;
    LocationPermission permission;

    // Verifica si los servicios de ubicación están habilitados
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      throw Exception('Los servicios de ubicación están deshabilitados.');
    }

    // Verifica el estado de los permisos de ubicación
    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        throw Exception('Los permisos de ubicación han sido denegados.');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      throw Exception(
        'Los permisos de ubicación han sido denegados permanentemente.',
      );
    }

    // Obtiene la posición actual del usuario
    return await Geolocator.getCurrentPosition();
  }

  /// Establece un marcador en la ubicación actual del usuario.
  ///
  /// ### Parámetros:
  /// - **`position`**: Posición actual del usuario (`Position`).
  Future<void> setUserMarker(Position position) async {
    final Uint8List markerIcon = await getBytesFromAsset(
      'assets/images/current_location.png',
      70,
    );
    MarkerId id = const MarkerId("userLocation");
    userLocation = Marker(
      markerId: id,
      position: LatLng(position.latitude, position.longitude),
      visible: true,
      rotation: 0,
      icon: BitmapDescriptor.fromBytes(markerIcon),
    );
  }

  /// Convierte una imagen de un archivo en un `Uint8List` para usar como ícono de marcador.
  ///
  /// ### Parámetros:
  /// - **`path`**: Ruta del archivo de imagen.
  /// - **`width`**: Ancho deseado de la imagen.
  ///
  /// ### Retorno:
  /// - Retorna un `Uint8List` con los datos de la imagen.
  Future<Uint8List> getBytesFromAsset(String path, int width) async {
    ByteData data = await rootBundle.load(path);
    ui.Codec codec = await ui.instantiateImageCodec(
      data.buffer.asUint8List(),
      targetWidth: width,
    );
    ui.FrameInfo fi = await codec.getNextFrame();
    return (await fi.image.toByteData(
      format: ui.ImageByteFormat.png,
    ))!.buffer.asUint8List();
  }

  /// Limpia el destino actual en el mapa.
  ///
  /// Este método está preparado para futuras implementaciones.
  Future<void> clearDestination() async {
    // Implementación futura
  }

  /// Ajusta la cámara del mapa para mostrar una ruta completa.
  ///
  /// ### Parámetros:
  /// - **`polylines`**: Mapa de polilíneas que representan la ruta.
  Future<void> positionCameraToRoute(
    Map<PolylineId, Polyline> polylines,
  ) async {
    try {
      double minLat = polylines.values.first.points.first.latitude;
      double minLong = polylines.values.first.points.first.longitude;
      double maxLat = polylines.values.first.points.first.latitude;
      double maxLong = polylines.values.first.points.first.longitude;

      for (var poly in polylines.values) {
        for (var point in poly.points) {
          if (point.latitude < minLat) minLat = point.latitude;
          if (point.latitude > maxLat) maxLat = point.latitude;
          if (point.longitude < minLong) minLong = point.longitude;
          if (point.longitude > maxLong) maxLong = point.longitude;
        }
      }

      final c = await googleMapsController.future;
      await c.animateCamera(
        CameraUpdate.newLatLngBounds(
          LatLngBounds(
            southwest: LatLng(minLat, minLong),
            northeast: LatLng(maxLat, maxLong),
          ),
          120,
        ),
      );
    } catch (e) {
      (e); // Manejo de errores
    }
  }
}
