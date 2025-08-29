import 'dart:async';
import 'dart:math';
import 'package:appimotion_plus/controllers/maps/google_routes_controller.dart';
import 'package:appimotion_plus/models/trips/validate_user_in_trip.dart';
import 'package:appimotion_plus/services/local_storage/travel_service.dart';
import 'package:appimotion_plus/ui/providers/providers.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:google_maps_utils/google_maps_utils.dart';
import 'package:flutter_polyline_points/flutter_polyline_points.dart';
import 'package:intl/intl.dart';

final navigationProvider =
    StateNotifierProvider.autoDispose<NavigationProvider, NavigationState>(
        (ref) {
  final location = ref.watch(locationProvider);
  final travelLocalService = ref.watch(travelLocalServiceProvider);
  final googleRoutesController = ref.watch(googleRoutesControllerProvider);
  return NavigationProvider(
      location, travelLocalService, googleRoutesController);
});

class NavigationProvider extends StateNotifier<NavigationState> {
  final LocationProvider _locationProvider;
  final TravelService _travelService;
  final GoogleRoutesController _routesController;
  late Completer<GoogleMapController> googleMapsController = Completer();
  StreamSubscription<Position>? _positionStream;
  Timer? _timer;
  late TravelMode travelMode;
  late String routeTravelMode;
  final Duration duration = const Duration(seconds: 15);

  NavigationProvider(
      this._locationProvider, this._travelService, this._routesController)
      : super(NavigationState()) {
    _timer = null;
  }

  /// Configura y comienza la navegación hacia el destino
  void navigateToDestination(
      GoogleMapController controller, TickerProvider ticker) async {
    late LocationSettings locationSettings;

    state = state.copyWith(mapStatus: "onDestination");

    if (defaultTargetPlatform == TargetPlatform.android) {
      locationSettings = AndroidSettings(
          accuracy: LocationAccuracy.high,
          intervalDuration: const Duration(seconds: 0),
          foregroundNotificationConfig: const ForegroundNotificationConfig(
            notificationText:
                "The App will continue to receive your location even when you aren't using it",
            notificationTitle: "Running in Background",
          ));
    } else if (defaultTargetPlatform == TargetPlatform.iOS) {
      locationSettings = AppleSettings(
        accuracy: LocationAccuracy.high,
        activityType: ActivityType.automotiveNavigation,
        pauseLocationUpdatesAutomatically: true,
        showBackgroundLocationIndicator: true,
      );
    } else {
      throw UnsupportedError("Plataforma no soportada");
    }

    _positionStream =
        Geolocator.getPositionStream(locationSettings: locationSettings)
            .listen((Position? position) async {
      if (position == null) return;
      final newPosition = LatLng(position.latitude, position.longitude);

      // Mueve la cámara sin recalcular la ruta
      await _locationProvider.moveMapCamera(newPosition, controller,
          zoom: 14.47, bearing: position.heading);

      // Guarda los datos periódicamente si es necesario
      startSaveDataTimer(position);
    });
  }

  /// Configura el destino y dibuja la ruta
  Future<void> setDestination(
      TripLocationLatLong place, String vehicleType) async {
    await setTypeVehicle(vehicleType);
    state = state.copyWith(
      destination: place.adress,
      mapStatus: "route",
      destinationCoordinates: LatLng(place.latitude, place.longitude),
    );

    Position position = await _locationProvider.getMyCurrentLocation();
    await drawRoute(LatLng(place.latitude, place.longitude), position);
    await addDestinationMarker(state.destinationCoordinates);
  }

  /// Configura el tipo de vehículo y el modo de transporte
  setTypeVehicle(String vehicle) async {
    if (vehicle.contains("Vehículo") || vehicle.contains("Car")) {
      travelMode = TravelMode.driving;
      routeTravelMode = "DRIVE";
    } else if (vehicle.contains("Bicicleta") || vehicle.contains("Bike")) {
      travelMode = TravelMode.bicycling;
      routeTravelMode = "BICYCLE";
    } else if (vehicle.contains("Caminata") || vehicle.contains("Walking")) {
      travelMode = TravelMode.walking;
      routeTravelMode = "WALK";
    } else if (vehicle.contains("Motocicleta") ||
        vehicle.contains("Motorcycle")) {
      travelMode = TravelMode.walking;
      routeTravelMode = "TWO_WHEELER";
    } else if (vehicle.contains("Buses") || vehicle.contains("Transit")) {
      travelMode = TravelMode.walking;
      routeTravelMode = "TRANSIT";
    } else {
      travelMode = TravelMode.driving;
      routeTravelMode = "DRIVE";
    }
  }

  /// Inicia un temporizador para guardar datos periódicamente
  void startSaveDataTimer(Position position) {
    if (_timer?.isActive ?? false) return;

    _timer = Timer.periodic(duration, (timer) {
      saveTravelData(position);
      _timer?.cancel();
    });
  }

  /// Guarda los datos del viaje en el repositorio
  void saveTravelData(Position position) {
    try {
      _travelService.insertTravel(
        latitude: position.latitude,
        longitude: position.longitude,
        speed: position.speed,
      );
    } catch (e) {
      debugPrint("Error al guardar datos del viaje: $e");
    }
  }

  /// Dibuja la ruta entre la ubicación actual y el destino
  Future<void> drawRoute(LatLng destination, Position myCurrentLocation) async {
    if (state.polylineCoordinates.isNotEmpty) return;

    try {
      final response = await _routesController.getRouteInfoController(
        origin: LatLng(myCurrentLocation.latitude, myCurrentLocation.longitude),
        destination: destination,
        transportType: routeTravelMode,
      );

      if (response != null && response.routes.isNotEmpty) {
        final coordinates = PolyUtils.decode(
          response.routes.first.legs.first.polyline.encodedPolyline,
        ).map((point) => LatLng(point.x.toDouble(), point.y.toDouble()));
        //analizar el error que no permite pintar la ruta
        state = state.copyWith(
          polylineCoordinates: coordinates.toList(),
          distance:
              response.routes.first.legs.first.localizedValues.distance.text,
          time: response.routes.first.legs.first.localizedValues.duration.text,
        );

        const PolylineId id = PolylineId('route');
        final Polyline polyline = Polyline(
          polylineId: id,
          color: Colors.deepOrange,
          width: 4,
          points: state.polylineCoordinates,
        );

        state = state.copyWith(polyline: {id: polyline});

        calculateTime(response.routes.first.duration);
      }
    } catch (e) {
      debugPrint("Error al dibujar la ruta: $e");
    }
  }

  /// Agrega un marcador en el destino
  Future<void> addDestinationMarker(LatLng destination) async {
    final Uint8List destinationMarkerIcon = await _locationProvider
        .getBytesFromAsset('assets/images/destination_marker.png', 50);

    const MarkerId id = MarkerId("destination");
    final Marker destinationMarker = Marker(
      markerId: id,
      position: destination,
      icon: BitmapDescriptor.bytes(destinationMarkerIcon),
    );

    if (!mounted) {
      if (!mounted) {
        return; // Verifica si el Notifier sigue activo antes de actualizar el estado.
      }
    }

    state = state.copyWith(
      markers: {...state.markers, id: destinationMarker},
    );
  }

  /// Detiene la navegación y limpia los recursos
  void stopNavigation() {
    _positionStream?.cancel();
    _positionStream =
        null; // Opcional, para evitar referencias a una suscripción cancelada.

    if (_timer?.isActive ?? false) {
      _timer?.cancel();
      _timer = null; // Liberar referencia
    }

    state = state.copyWith(
      markers: {},
      polylineCoordinates: [],
      polyline: {},
      mapStatus: "idle",
    );
  }

  void removeRoute() async {
    _timer?.cancel();
    state = state.copyWith(
        //markers: {},
        polylineCoordinates: [],
        polyline: {},
        mapStatus: "idle");
  }

  bool getRouteDeviation(LatLng location, List<LatLng> polylineCoordinates) {
    final points = <Point<num>>[];
    final list = polylineCoordinates.toList();
    for (var i = 0; i < list.length; i++) {
      points.add(Point(list[i].latitude, list[i].longitude));
    }
    final result = PolyUtils.isLocationOnEdgeTolerance(
      Point(location.latitude, location.longitude),
      points,
      false,
      70,
    );

    return result;
  }

  calculateTime(String duration) {
    final googleDuration =
        (double.parse(duration.split('s').first) / 60).round();
    var estimatedEndDuration =
        DateTime.now().add(Duration(minutes: (googleDuration).toInt()));
    String formattedTime = DateFormat('h:mm a').format(estimatedEndDuration);
    state = state.copyWith(
      estimatedTime: formattedTime,
    );
  }
}

class NavigationState {
  late String destination;
  late String mapStatus;
  final bool gettingRoute;
  final bool arrived;
  LatLng destinationCoordinates;
  List<LatLng> polylineCoordinates;
  Map<PolylineId, Polyline> polyline;
  late PolylinePoints? polylinePoints;
  Map<MarkerId, Marker> markers;
  List<dynamic> directions;
  String time;
  String distance;
  String estimatedTime;

  NavigationState(
      {this.destination = " ",
      this.mapStatus = "idle",
      this.gettingRoute = false,
      this.arrived = true,
      this.destinationCoordinates = const LatLng(0, 0),
      this.polylineCoordinates = const [],
      this.polyline = const {},
      this.polylinePoints,
      this.markers = const {},
      this.directions = const <dynamic>[],
      this.time = "",
      this.distance = "",
      this.estimatedTime = ""});

  NavigationState copyWith({
    String? destination,
    String? mapStatus,
    bool? gettingRoute,
    bool? arrived,
    LatLng? destinationCoordinates,
    List<LatLng>? polylineCoordinates,
    Map<PolylineId, Polyline>? polyline,
    PolylinePoints? polylinePoints,
    Map<MarkerId, Marker>? markers,
    List<dynamic>? directions,
    String? time,
    String? distance,
    String? estimatedTime,
  }) {
    return NavigationState(
        destination: destination ?? this.destination,
        mapStatus: mapStatus ?? this.mapStatus,
        gettingRoute: gettingRoute ?? this.gettingRoute,
        arrived: arrived ?? this.arrived,
        destinationCoordinates:
            destinationCoordinates ?? this.destinationCoordinates,
        polylineCoordinates: polylineCoordinates ?? this.polylineCoordinates,
        polyline: polyline ?? this.polyline,
        polylinePoints: polylinePoints ?? this.polylinePoints,
        markers: markers ?? this.markers,
        directions: directions ?? this.directions,
        time: time ?? this.time,
        distance: distance ?? this.distance,
        estimatedTime: estimatedTime ?? this.estimatedTime);
  }
}
