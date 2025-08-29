import 'dart:convert';
import 'dart:core';
import 'dart:io';
import 'dart:math';
import 'package:appimotion_plus/controllers/employees/user_controller.dart';
import 'package:appimotion_plus/controllers/preferences/user_data_prefs.dart';
import 'package:appimotion_plus/controllers/routes/trip_controller.dart';
import 'package:appimotion_plus/controllers/super_admin/super_admin_controller.dart';
import 'package:appimotion_plus/models/trips/validate_user_in_trip.dart';
import 'package:appimotion_plus/services/routes/trip_service.dart';
import 'package:appimotion_plus/ui/views/star_trip/ongoing_trip_view.dart';
import 'package:appimotion_plus/ui/views/star_trip/search_place_view.dart';
import 'package:appimotion_plus/ui/views/utils_home/favorite_home_view.dart';
import 'package:appimotion_plus/ui/widgets/dialogs/custom_dialogs.dart';
import 'package:appimotion_plus/ui/widgets/dialogs/custom_progress_dialog.dart';
import 'package:appimotion_plus/ui/widgets/dialogs/custom_session_dialogs.dart';
import 'package:appimotion_plus/utils/helpers/geocoding_google.dart';
import 'package:appimotion_plus/utils/responsive.dart';
import 'package:google_maps_utils/google_maps_utils.dart';
import 'package:flutter/material.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_svg/flutter_svg.dart' show SvgPicture;
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:appimotion_plus/ui/providers/providers.dart';
import 'package:appimotion_plus/config/l10n/app_localizations.dart';
import 'package:google_places_flutter/model/prediction.dart';

/// Clase `StarTripView`.
///
/// Este widget representa la vista inicial para iniciar un viaje, mostrando un mapa interactivo con la ubicación del usuario y opciones para seleccionar un destino o acceder a lugares favoritos.
///
/// ### Características:
/// - Muestra un mapa interactivo con la ubicación actual del usuario.
/// - Permite al usuario seleccionar un destino para iniciar un viaje.
/// - Incluye un botón para acceder a los lugares favoritos.
/// - Maneja la validación de viajes en curso y muestra mensajes de error o confirmación según el estado.
///
/// ### Ejemplo de uso:
/// ```dart
/// Navigator.push(
///   context,
///   MaterialPageRoute(
///     builder: (context) => const StarTripView(),
///   ),
/// );
/// ```
class StarTripView extends ConsumerStatefulWidget {
  const StarTripView({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _StarTripViewState();
}

class _StarTripViewState extends ConsumerState<StarTripView> {
  final TripService _tripService = TripService();
  late GoogleMapController mapController;
  late RegularTripController _tripsController;
  late final SuperAdminController _superAdminController;
  late final RegisterUserController userController;
  late final Geocoding _geocodingHelper;
  Prediction? prediction;
  List<String?>? zones;
  final Set<Marker> _markers = {};
  final userDataPrefs = UserDataPrefs();
  late final CustomSessionDialogs _sessionDialogs;
  late final CustomDialogs _customDialog;
  late final CustomProgressDialog _processDialog;
  late final AppLocalizations _appLocalizations;

  @override
  void initState() {
    super.initState();
    _geocodingHelper = ref.read(geocodinProvider);
    _superAdminController = ref.read(superAdminControllerProvider);
    userController = ref.read(registerUserControllerProvider);
    _tripsController = ref.read(regularTripControllerProvider);
    getDeviceInfo();
    _getTripId();
    _sessionDialogs = CustomSessionDialogs(context: context);
    _customDialog = CustomDialogs(context: context);
    _processDialog = CustomProgressDialog(context: context);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _appLocalizations = AppLocalizations.of(context)!;
    });
  }

  @override
  void dispose() {
    mapController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final Responsive responsive = Responsive.fromContext(context);
    final locationsProvider = ref.watch(locationProvider.notifier);

    return PopScope(
      canPop: false,
      child: Scaffold(
        extendBody: true,
        resizeToAvoidBottomInset: false,
        body: Stack(
          children: [
            GoogleMap(
              myLocationButtonEnabled: false,
              myLocationEnabled: false,
              mapToolbarEnabled: false,
              zoomControlsEnabled: false,
              markers: _markers,
              initialCameraPosition:
                  locationsProvider.state.initialCameraPosition,
              onMapCreated: (GoogleMapController controller) async {
                Position position =
                    await locationsProvider.state.getMyCurrentLocation();
                if (!ref
                    .read(locationProvider.notifier)
                    .state
                    .googleMapsController
                    .isCompleted) {
                  locationsProvider.state.googleMapsController
                      .complete(controller);
                }
                mapController = controller;
                ref
                    .read(locationProvider.notifier)
                    .state
                    .initialCameraPosition = CameraPosition(
                  target: LatLng(position.latitude, position.longitude),
                  zoom: 14,
                );
                await locationsProvider.state.moveMapCamera(
                    LatLng(position.latitude, position.longitude), controller);
                await _initializeUserLocationMarker(
                    locationsProvider.state, position);
              },
            ),
            Positioned(
              bottom: Platform.isIOS ? responsive.hp(25) : responsive.hp(24),
              right: 23,
              child: IconButton(
                onPressed: () async {
                  Position position =
                      await locationsProvider.state.getMyCurrentLocation();
                  await locationsProvider.state.moveMapCamera(
                      LatLng(position.latitude, position.longitude),
                      mapController);
                  setState(() {
                    _removeMarkers();
                    _initializeUserLocationMarker(
                        locationsProvider.state, position);
                  });
                },
                icon: Image.asset(
                  'assets/images/border_line_location.png',
                  width: 70,
                  height: 70,
                  fit: BoxFit.fill,
                ),
              ),
            ),
            //boton a donde quieres ir
            Positioned(
                bottom: Platform.isIOS ? responsive.hp(16) : responsive.hp(15),
                left: 0,
                right: 0,
                child: Container(
                  alignment: AlignmentDirectional.center,
                  padding: const EdgeInsets.all(16),
                  decoration:
                      BoxDecoration(borderRadius: BorderRadius.circular(10.0)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Expanded(
                              flex: 2,
                              child: ElevatedButton(
                                onPressed: () async {
                                  _processDialog.show();
                                  try {
                                    final responseGetTrip =
                                        await _tripService.lastTripService();
                                    if (context.mounted) Navigator.pop(context);
                                    final int statusCode =
                                        responseGetTrip.statusCode;
                                    final Map<String, dynamic> responseBody =
                                        jsonDecode(responseGetTrip.body)
                                            as Map<String, dynamic>;
                                    //validación de teletrabajo activo
                                    if (statusCode == 409) {
                                      final String errorMessage =
                                          responseBody["message"] ??
                                              _appLocalizations
                                                  .somethingWentWrong;

                                      if (context.mounted) {
                                        _customDialog.errorAlert(
                                          title: "¡Ups!",
                                          description: errorMessage,
                                        );
                                      }
                                      //validación de carpoling activo
                                    } else if (statusCode == 400) {
                                      final String infoMessage =
                                          responseBody["Message"] ??
                                              _appLocalizations
                                                  .somethingWentWrong;

                                      if (context.mounted) {
                                        _customDialog.confirmAlert(
                                          content: infoMessage,
                                          onFirstButtonPressed: () =>
                                              Navigator.pop(context),
                                          onSecondButtonPressed: () {
                                            Navigator.pop(context);
                                            Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                builder: (context) =>
                                                    const SearchPlaceView(),
                                              ),
                                            );
                                          },
                                        );
                                      }
                                    } else if (statusCode == 401) {
                                      _sessionDialogs
                                          .showSessionExpiredDialog();
                                    } else {
                                      // Si no hubo errores, navegar a la siguiente vista
                                      if (context.mounted) {
                                        await Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) =>
                                                const SearchPlaceView(),
                                          ),
                                        );
                                      }
                                    }
                                  } catch (e) {
                                    // Cerrar la pantalla de carga antes de mostrar errores
                                    if (context.mounted) Navigator.pop(context);

                                    debugPrint(
                                        "Error al obtener el estado del viaje: $e");

                                    if (context.mounted) {
                                      _showErrorDialog(
                                        "¡Ups!",
                                        AppLocalizations.of(context)!
                                            .somethingWentWrong,
                                      );
                                    }
                                  }
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.white,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(30.0),
                                    side: const BorderSide(
                                        color: Color(0xFF003087)),
                                  ),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment
                                      .spaceBetween, // Alinea los extremos
                                  children: [
                                    // Texto alineado a la izquierda
                                    Expanded(
                                      child: Text(
                                        AppLocalizations.of(context)!
                                            .whereDoUWantGo,
                                        style: GoogleFonts.nunito(
                                          color: Colors.black54,
                                          fontSize: 13,
                                        ),
                                        textAlign: TextAlign
                                            .left, // Asegura la alineación a la izquierda
                                      ),
                                    ),

                                    // Ícono alineado a la derecha
                                    SvgPicture.asset(
                                      'assets/icons/Go_small.svg', // Ruta de tu archivo SVG
                                      width: 28, // Tamaño del ícono
                                      height: 28,
                                      colorFilter: const ColorFilter.mode(
                                        Color(0xFFFE5000), // Color del ícono
                                        BlendMode
                                            .srcIn, // Modo de mezcla para aplicar el color
                                      ), // Color del ícono
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            IconButton(
                              onPressed: () => Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) =>
                                          const FavoriteHomeView())),
                              icon: Image.asset(
                                'assets/images/Solid_Favorite_40.png',
                                width: 65,
                                height: 65,
                                fit: BoxFit.fill,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                )),
          ],
        ),
      ),
    );
  }

  /// Muestra un diálogo de error en caso de fallo
  void _showErrorDialog(String title, String description) {
    _customDialog.errorAlert(
      title: title,
      description: description,
    );
  }

  Future<void> getDeviceInfo() async {
    final DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
    String osName = '';
    String osVersion = '';
    String? firebaseToken = await UserDataPrefs().getFirebaseToken();

    if (Platform.isAndroid) {
      // Android device
      AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
      osName = 'Android';
      osVersion = androidInfo.version.release;
    } else if (Platform.isIOS) {
      // iOS device
      IosDeviceInfo iosInfo = await deviceInfo.iosInfo;
      osName = 'iOS';
      osVersion = iosInfo.systemVersion;
    }

    if (firebaseToken.isNotEmpty) {
      await userController.updateFirebaseTokenController(
          deviceId: firebaseToken, deviceType: osName, osVersion: osVersion);
    }
  }

  Future<void> _getTripId() async {
    zones = await UserDataPrefs().getZoneId();
    final prediction = await _tripsController.getLastTripController();
    if (prediction == null) return;

    await ref.watch(navigationProvider.notifier).setDestination(
          TripLocationLatLong(
              adress: prediction.finalTripLocation!.adress,
              latitude: prediction.finalTripLocation!.latitude,
              longitude: prediction.finalTripLocation!.longitude),
          prediction.vehicleType!.transportationName,
        );
    if (!mounted) return;
    await Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) => OngoingTripView(
                  vehicleTypeId: prediction.vehicleType!.transportationName,
                  vehiclePoints: prediction.vehicleType!.transportationPoints,
                  tripType: int.parse(prediction.tripType ?? '3'),
                  tripSharedId: prediction.carpooling!.tripSharedId,
                )));
  }

  Future<void> _initializeUserLocationMarker(
      LocationProvider provider, Position position) async {
    await provider.setUserMarker(position);
    final userLocation = provider.userLocation;
    if (userLocation != null) {
      setState(() {
        _removeMarkers();
        getLastLocationAndCheckZones(
            LatLng(position.latitude, position.longitude));
        _markers.add(userLocation);
      });
    }
  }

  void getLastLocationAndCheckZones(LatLng position) async {
    if (!mounted) return;

    String? lastLocation = await UserDataPrefs().getLastLocation();
    String? lastTime = await UserDataPrefs().getLastTimeLocation();

    if (!mounted) return;

    if ((lastLocation != null &&
        lastLocation.trim().isNotEmpty &&
        lastTime != " ")) {
      final lastQueryDateTime = DateTime.parse(lastTime!);
      final difference = DateTime.now().difference(lastQueryDateTime);

      List<Point> points = [
        Point(position.latitude, position.longitude),
        ..._parseLastLocation(lastLocation),
      ];

      if (calculateDistanceBetweenCoordinates(points) ||
          (difference.inHours >= 8)) {
        if (!mounted) return;
        await _superAdminController.getUserZonesController(
          data: await _geocodingHelper.getOriginAddress(position),
        );
        if (!mounted) return;
        await UserDataPrefs()
            .setLastTimeLocation(DateTime.now().toIso8601String());
        await UserDataPrefs()
            .setLastLocation("${position.latitude}, ${position.longitude}");
      } else {
        if (zones == null || zones!.isEmpty) {
          if (!mounted) return;
          await _superAdminController.getUserZonesController(
            data: await _geocodingHelper.getOriginAddress(position),
          );
        }
      }
    } else {
      await UserDataPrefs()
          .setLastLocation("${position.latitude}, ${position.longitude}");
      await UserDataPrefs()
          .setLastTimeLocation(DateTime.now().toIso8601String());
      if (mounted) getLastLocationAndCheckZones(position);
    }
  }

//LatLng(6.168976, -75.617876)
  List<Point> _parseLastLocation(String lastLocation) {
    List<String> parts = lastLocation.split(',');
    double longitude = double.parse(parts[0]);
    double latitude = double.parse(parts[1]);
    return [Point(latitude, longitude)];
  }

  //ajuste gps
  bool calculateDistanceBetweenCoordinates(List<Point> points) {
    double kilometers =
        SphericalUtils.computeDistanceFromListOfPoints(points).toDouble() /
            1000;
    return kilometers > 30;
  }

  Future<void> _removeMarkers() async {
    if (_markers.isNotEmpty) {
      _markers.removeWhere((marker) => marker.markerId.value == 'userLocation');
    }
  }
}
