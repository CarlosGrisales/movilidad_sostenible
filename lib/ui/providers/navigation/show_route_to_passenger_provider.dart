import 'dart:async';
import 'dart:math';
import 'dart:ui' as ui;
import 'package:appimotion_plus/controllers/maps/google_routes_controller.dart';
import 'package:appimotion_plus/models/maps/google_routes_model.dart';
import 'package:appimotion_plus/services/local_storage/travel_service.dart';
import 'package:appimotion_plus/ui/providers/providers.dart';
import 'package:appimotion_plus/utils/globals.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:google_maps_utils/google_maps_utils.dart';
import 'package:flutter_polyline_points/flutter_polyline_points.dart';

final showRouteToPassengerProvider = StateNotifierProvider.autoDispose<
    ShowRouteToPassengerProvider, BusNavigationState>((ref) {
  final currentLocationProvider = ref.watch(locationProvider);
  return ShowRouteToPassengerProvider(
      currentLocationProvider, ref.watch(travelLocalServiceProvider));
});

class ShowRouteToPassengerProvider extends StateNotifier<BusNavigationState> {
  final LocationProvider _locationProvider;
  final TravelService travelService;
  late Completer<GoogleMapController> googleMapsController = Completer();
  late StreamSubscription<Position> _positionStream;
  late double oldLatitude = 6.2138;
  late double oldLongitude = -75.6138;
  late List<Steps> directions;
  //late Timer? timer;
  final Duration duration = const Duration(seconds: 30);
  Animation<double>? animation;
  late LocationSettings locationSettings = const LocationSettings();

  ShowRouteToPassengerProvider(this._locationProvider, this.travelService)
      : super(BusNavigationState());

  Future<void> navigateToDestination(GoogleMapController controller,
      TickerProvider ticker, WidgetRef ref) async {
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

    try {
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      final newPosition = LatLng(position.latitude, position.longitude);

      // Agregar el marcador del conductor en la posición inicial
      addDriverMarker(LatLng(oldLatitude, oldLongitude), newPosition, ticker);
      oldLatitude = position.latitude;
      oldLongitude = position.longitude;

      // Centrar la cámara en la ruta
      positionCameraToRoute(state.destinationCoordinates, controller);

      // Consultar la API de Google solo una vez
      if (state.directions.isEmpty) {
        await getDirections(newPosition, state.destinationCoordinates, ref);
      }
    } catch (e) {
      ("Error obteniendo la ubicación: $e");
    }
  }

  setDestination(
    LatLng origin,
    LatLng destination,
    BuildContext context,
    WidgetRef ref,
  ) async {
    state = state.copyWith(
      mapStatus: "route",
      destinationCoordinates: destination,
    );

    await drawRoute(origin, destination);
    await addDestinationMarker(destination);
    await getDirections(origin, destination, ref);
  }

  drawRoute(LatLng origin, LatLng destination) async {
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
      (e);
    }
  }

  addDestinationMarker(LatLng destination) async {
    final position = LatLng(destination.latitude, destination.longitude);
    const id = MarkerId("destination");
    final destinationMarker = Marker(
      markerId: id,
      position: position,
      rotation: 0,
      visible: true,
    );
    state = state.copyWith(markers: {...state.markers, id: destinationMarker});
  }

  void stopNavigation() async {
    await _positionStream.cancel();
    state = state.copyWith(
        markers: {}, polylineCoordinates: [], polyline: {}, mapStatus: "idle");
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
      100,
    );

    return result;
  }

  getDirections(LatLng from, LatLng to, WidgetRef ref) async {
    final GoogleRoutesController routesController =
        ref.read(googleRoutesControllerProvider);

    final response = await routesController.getRouteInfoController(
        origin: from, destination: to, transportType: "DRIVE");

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
        zoom: 14.47, bearing: 10);
    // ignore: empty_catches
  }

  addDriverMarker(
      LatLng oldPos, LatLng newDriverPos, TickerProvider ticker) async {
    final Uint8List markerIcon =
        await getBytesFromAsset('assets/images/car.png', 100);
    MarkerId id = const MarkerId("driverMarker");

    AnimationController animationController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: ticker, // Use appropriate vsync here
    )..repeat(reverse: false);

    Tween<double> tween = Tween(begin: 0, end: 1);
    animation = tween.animate(animationController)
      ..addListener(() {
        final v = animation!.value;

        double lng = v * newDriverPos.longitude + (1 - v) * oldPos.longitude;

        double lat = v * newDriverPos.latitude + (1 - v) * oldPos.latitude;

        LatLng newPos = LatLng(lat, lng);
        Marker newCar = Marker(
            markerId: id,
            position: newPos,
            visible: true,
            rotation: 0,
            icon: BitmapDescriptor.fromBytes(markerIcon));
        state = state.copyWith(
          markers: {...state.markers, id: newCar},
        );
      });

    await animationController.forward();
  }

  Future<Uint8List> getBytesFromAsset(String path, int width) async {
    ByteData data = await rootBundle.load(path);
    ui.Codec codec = await ui.instantiateImageCodec(data.buffer.asUint8List(),
        targetWidth: width);
    ui.FrameInfo fi = await codec.getNextFrame();
    return (await fi.image.toByteData(format: ui.ImageByteFormat.png))!
        .buffer
        .asUint8List();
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
