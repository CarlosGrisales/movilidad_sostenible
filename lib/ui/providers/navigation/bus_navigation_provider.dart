import 'dart:async';
import 'dart:math';
import 'dart:ui' as ui;
import 'package:appimotion_plus/controllers/maps/google_routes_controller.dart';
import 'package:appimotion_plus/models/maps/google_routes_model.dart';
import 'package:appimotion_plus/models/routes/bussines_route.dart';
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
import 'package:intl/intl.dart';

final busNavigationProvider = StateNotifierProvider.autoDispose<
    BusNavigationProvider, BusNavigationState>((ref) {
  final locationProProvider = ref.watch(locationProvider);
  return BusNavigationProvider(
      locationProProvider, ref.watch(travelLocalServiceProvider));
});

class BusNavigationProvider extends StateNotifier<BusNavigationState> {
  final LocationProvider _locationProvider;
  final TravelService _travelService;
  late Completer<GoogleMapController> googleMapsController = Completer();
  late StreamSubscription<Position> _positionStream;
  late double oldLatitude = 0.0;
  late double oldLongitude = 0.0;
  late List<Steps> directions;
  late Timer? _timer;
  final Duration duration = const Duration(seconds: 10);
  Animation<double>? animation;
  AnimationController? _driverAnimationController;
  BusNavigationProvider(this._locationProvider, this._travelService)
      : super(BusNavigationState()) {
    _timer = null;
  }

  void navigateToDestination(GoogleMapController controller,
      TickerProvider ticker, WidgetRef ref) async {
    late LocationSettings locationSettings;

    state = state.copyWith(
      mapStatus: "onDestination",
    );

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
      locationSettings = const LocationSettings(
        accuracy: LocationAccuracy.high,
        distanceFilter: 1,
      );
    }

    _positionStream =
        Geolocator.getPositionStream(locationSettings: locationSettings)
            .listen((Position? position) async {
      final newPosition = LatLng(position!.latitude, position.longitude);
      addDriverMarker(LatLng(oldLatitude, oldLongitude), newPosition, ticker);
      oldLatitude = position.latitude;
      oldLongitude = position.longitude;
      positionCameraToRoute(state.destinationCoordinates, controller);
      startSaveDataTimer(position);
      final isOnRoute =
          getRouteDeviation(newPosition, state.polylineCoordinates);
      if (!isOnRoute || state.directions.isEmpty) {
        await getDirections(LatLng(position.latitude, position.longitude),
            state.destinationCoordinates, ref);
      }
    });
  }

  setDestination(
      RelevantLocation origin,
      RelevantLocation destination,
      List<TracedRoute> waypoints,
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
    // await addDestinationMarker(state.destinationCoordinates);
    await addOriginDestinationRouteMarker(
        LatLng(origin.latitude, origin.longitude),
        LatLng(destination.latitude, destination.longitude));
    await addTraceRouteMarkers(locationsPointsStopsRoutes);
    await getDirections(LatLng(origin.latitude, origin.longitude),
        state.destinationCoordinates, ref);
    //getTotalDistanceAndTime(destinationCoordinates);
  }

  void startSaveDataTimer(Position position) {
    if (_timer == null || !_timer!.isActive) {
      _timer = Timer.periodic(duration, (timer) {
        saveTravelData(position);
        _timer?.cancel();
      });
    }
  }

  saveTravelData(Position position) {
    _travelService.insertTravel(
      latitude: position.latitude,
      longitude: position.longitude,
      speed: position.speed,
    );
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
      debugPrint(e as String?);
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
    _timer?.cancel();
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
      calculateTime(response.routes.first.duration);
      directions = response.routes.first.legs.first.steps;
      state = state.copyWith(
          directions: directions,
          time: response.routes.first.legs.first.localizedValues.duration.text,
          distance:
              response.routes.first.legs.first.localizedValues.distance.text);
    }
  }

  //ajuste gps
  void getNextDirection(LatLng from) {
    if (state.directions.length > 1) {
      var closestDirectionIndex = state.directions.where((direction) {
        return SphericalUtils.computeDistanceBetween(
              Point(from.latitude, from.longitude),
              Point(
                direction.startLocation.latLng.latitude,
                direction.startLocation.latLng.longitude,
              ),
            ) <
            7;
      });

      if (closestDirectionIndex.isNotEmpty) {
        directions.removeAt(0);
        state = state.copyWith(directions: directions);
        //state.directions.removeAt(0);
      }
    }
  }

  positionCameraToRoute(
      LatLng destination, GoogleMapController controller) async {
    //var c = await googleMapsController.future;
    await _locationProvider.moveMapCamera(destination, controller,
        zoom: 12.5, bearing: 10);
    // ignore: empty_catches
  }

  addDriverMarker(
      LatLng oldPos, LatLng newDriverPos, TickerProvider ticker) async {
    final Uint8List markerIcon =
        await getBytesFromAsset('assets/images/car.png', 100);
    MarkerId id = const MarkerId("driverMarker");

    // Dispose the previous controller if it exists
    _driverAnimationController?.dispose();

    _driverAnimationController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: ticker,
    )..repeat(reverse: false);

    Tween<double> tween = Tween(begin: 0, end: 1);
    animation = tween.animate(_driverAnimationController!)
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

    await _driverAnimationController!.forward();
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

  @override
  void dispose() {
    _driverAnimationController?.dispose();
    _positionStream.cancel();
    _timer?.cancel();
    super.dispose();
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
