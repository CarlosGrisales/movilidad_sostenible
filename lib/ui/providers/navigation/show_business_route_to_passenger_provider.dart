import 'dart:async';
import 'package:appimotion_plus/controllers/maps/google_routes_controller.dart';
import 'package:appimotion_plus/models/maps/google_routes_model.dart';
import 'package:appimotion_plus/ui/providers/providers.dart';
import 'package:appimotion_plus/utils/globals.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:flutter_polyline_points/flutter_polyline_points.dart';
import '../../../models/routes/bussines_route.dart';

final showBusinessRouteToPassengerProvider = StateNotifierProvider.autoDispose<
    ShowBusinessRouteToPassengerProvider, BusNavigationState>((ref) {
  final locationProProvider = ref.watch(locationProvider);
  return ShowBusinessRouteToPassengerProvider(locationProProvider);
});

class ShowBusinessRouteToPassengerProvider
    extends StateNotifier<BusNavigationState> {
  final LocationProvider _locationProvider;
  late Completer<GoogleMapController> googleMapsController = Completer();
  late StreamSubscription<Position> _positionStream;
  late double oldLatitude = 0.0;
  late double oldLongitude = 0.0;
  late List<Steps> directions;

  ShowBusinessRouteToPassengerProvider(this._locationProvider)
      : super(BusNavigationState());

  void navigateToDestination(GoogleMapController controller,
      TickerProvider ticker, WidgetRef ref) async {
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
      oldLatitude = position!.latitude;
      oldLongitude = position.longitude;
      positionCameraToRoute(state.destinationCoordinates, controller);
      if (state.directions.isEmpty) {
        await getDirections(LatLng(position.latitude, position.longitude),
            state.destinationCoordinates, ref);
      }
    });
  }

  setDestination(
      RelevantLocation origin,
      RelevantLocation destination,
      List<TracedRoute> waypoints,
      BuildContext context,
      List<LocationsPointsStopsRoute> locationsPointsStopsRoutes,
      WidgetRef ref) async {
    List<PolylineWayPoint> polyLineWayPoints = [];
    state = state.copyWith(
        //destination: place.description!,
        mapStatus: "route",
        destinationCoordinates:
            LatLng(destination.latitude, destination.longitude));

    for (var point in waypoints) {
      PolylineWayPoint wayPoint =
          PolylineWayPoint(location: '${point.latitude},${point.longitude}');
      polyLineWayPoints.add(wayPoint);
    }

    await drawRoute(LatLng(origin.latitude, origin.longitude),
        LatLng(destination.latitude, destination.longitude), polyLineWayPoints);
    //await addTraceRouteMarker(waypoints); //Para las locationStops
    await addOriginDestinationRouteMarker(
        LatLng(origin.latitude, origin.longitude),
        LatLng(destination.latitude, destination.longitude));
    await addTraceRouteMarkers(locationsPointsStopsRoutes);
    await getDirections(LatLng(origin.latitude, origin.longitude),
        state.destinationCoordinates, ref);
  }

  drawRoute(LatLng origin, LatLng destination,
      List<PolylineWayPoint> wayPoints) async {
    try {
      if (state.polyline.isNotEmpty) {
        state.polyline.clear();
        state.polylineCoordinates.clear();
        state = state.copyWith(polyline: {}, polylineCoordinates: []);
      }

      state = state.copyWith(polylinePoints: PolylinePoints());

      PolylineResult result = await state.polylinePoints!
          .getRouteBetweenCoordinates(
              googleApiKey: googleServicesKey,
              request: PolylineRequest(
                  origin: PointLatLng(origin.latitude, origin.longitude),
                  destination:
                      PointLatLng(destination.latitude, destination.longitude),
                  wayPoints: wayPoints,
                  mode: TravelMode.driving));

      if (result.points.isNotEmpty) {
        final List<LatLng> coordinates = [];
        for (var point in result.points) {
          coordinates.add(LatLng(point.latitude, point.longitude));
        }
        state = state.copyWith(polylineCoordinates: coordinates);
      }

      PolylineId id = const PolylineId('route');

      Polyline myPolyline = Polyline(
        width: 4,
        visible: true,
        polylineId: id,
        color: Colors.deepOrange,
        points: state.polylineCoordinates,
      );
      state = state.copyWith(polyline: {...state.polyline, id: myPolyline});

      if (state.mapStatus != "onDestination") {
        //await positionCameraToRoute(destination);
      }
    } catch (e) {
      // Handle error
      print(e);
    }
  }

  addOriginDestinationRouteMarker(LatLng origin, LatLng destination) async {
    final Uint8List originMarkerIcon = await _locationProvider
        .getBytesFromAsset('assets/images/origin_marker.png', 50);
    final Uint8List destinationMarkerIcon = await _locationProvider
        .getBytesFromAsset('assets/images/destination_marker.png', 50);

    // Crear el marcador de origen
    final originMarker = Marker(
      markerId: const MarkerId('origin'),
      position: origin,
      icon: BitmapDescriptor.fromBytes(originMarkerIcon),
    );

    // Crear el marcador de destino
    final destinationMarker = Marker(
      markerId: const MarkerId('destination'),
      position: destination,
      icon: BitmapDescriptor.fromBytes(destinationMarkerIcon),
    );

    // Actualizar el estado con los nuevos marcadores
    state = state.copyWith(
      markers: {
        ...state.markers, // Mantener los marcadores existentes
        const MarkerId('origin'): originMarker, // Agregar el marcador de origen
        const MarkerId('destination'):
            destinationMarker, // Agregar el marcador de destino
      },
    );
  }

  Future<void> addTraceRouteMarkers(
      List<LocationsPointsStopsRoute> locationsPointsStopsRoutes) async {
    final Uint8List traceIcon = await _locationProvider.getBytesFromAsset(
      'assets/images/trace_marker.png',
      40,
    );

    final newMarkers = <MarkerId, Marker>{};

    for (int index = 0; index < locationsPointsStopsRoutes.length; index++) {
      final markerData = locationsPointsStopsRoutes[index];
      final position = LatLng(markerData.latitude, markerData.longitude);
      final id = MarkerId('trace_$index');

      final traceMarker = Marker(
        markerId: id,
        position: position,
        icon: BitmapDescriptor.fromBytes(traceIcon),
        infoWindow: InfoWindow(title: "Parada ${index + 1}"),
      );

      newMarkers[id] = traceMarker;
    }

    // Combina los existentes con los nuevos
    state = state.copyWith(
      markers: {...state.markers, ...newMarkers},
    );
  }

  void stopNavigation() async {
    await _positionStream.cancel();
    state = state.copyWith(
        markers: {}, polylineCoordinates: [], polyline: {}, mapStatus: "idle");
  }

  getDirections(LatLng from, LatLng to, WidgetRef ref) async {
    final GoogleRoutesController routesController =
        ref.read(googleRoutesControllerProvider);

    final response = await routesController.getRouteInfoController(
        origin: from, destination: to, transportType: "Car");

    if (response != null) {
      directions = response.routes.first.legs.first.steps;
      state = state.copyWith(
          directions: directions,
          time: response.routes.first.legs.first.localizedValues.duration.text,
          distance:
              response.routes.first.legs.first.localizedValues.distance.text);
    }
  }

  positionCameraToRoute(
      LatLng destination, GoogleMapController controller) async {
    //var c = await googleMapsController.future;
    await _locationProvider.moveMapCamera(destination, controller,
        zoom: 12.5, bearing: 10);
    // ignore: empty_catches
  }
}

class BusNavigationState {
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

  BusNavigationState(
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

  BusNavigationState copyWith({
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
    return BusNavigationState(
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
