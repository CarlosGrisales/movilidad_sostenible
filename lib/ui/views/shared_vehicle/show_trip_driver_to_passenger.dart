import 'dart:io';
import 'package:appimotion_plus/controllers/employees/user_controller.dart';
import 'package:appimotion_plus/controllers/preferences/travel_data_prefs.dart';
import 'package:appimotion_plus/controllers/routes/trip_shared_controller.dart';
import 'package:appimotion_plus/models/drift/travel_database.dart';
import 'package:appimotion_plus/models/manegement/get_user_model.dart';
import 'package:appimotion_plus/models/trips/end_trip_model.dart';
import 'package:appimotion_plus/services/local_storage/travel_service.dart';
import 'package:appimotion_plus/ui/providers/navigation/show_route_to_passenger_provider.dart';
import 'package:appimotion_plus/ui/views/star_trip/navigation_bar_view.dart';
import 'package:appimotion_plus/ui/widgets/custom_icon_button_img.dart';
import 'package:appimotion_plus/ui/widgets/custom_textfiel_info.dart';
import 'package:appimotion_plus/ui/widgets/full_screen_loader.dart';
import 'package:appimotion_plus/utils/responsive.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../controllers/preferences/user_data_prefs.dart';
import '../../../models/maps/google_routes_model.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:appimotion_plus/ui/providers/providers.dart';
import 'package:appimotion_plus/config/l10n/app_localizations.dart';
import 'package:geolocator/geolocator.dart';

/// Clase `ShowTripDriverToPassenger`.
///
/// Este widget muestra la vista de un viaje compartido desde la perspectiva del pasajero, con detalles del conductor y la ruta.
///
/// ### Características:
/// - Muestra un mapa interactivo con la ruta del viaje.
/// - Permite al pasajero enviar una solicitud para unirse al viaje.
/// - Incluye un diálogo de confirmación al enviar la solicitud.
///
/// ### Parámetros:
/// - **`tripId`**: Identificador del viaje.
/// - **`nameDriver`**: Nombre del conductor.
/// - **`direccionOrigen`**: Dirección de origen del viaje.
/// - **`direccionDestino`**: Dirección de destino del viaje.
/// - **`latitudOrigen`**: Latitud del origen.
/// - **`latitudDestino`**: Latitud del destino.
/// - **`longitudOrigen`**: Longitud del origen.
/// - **`longitudDestino`**: Longitud del destino.
///
/// ### Ejemplo de uso:
/// ```dart
/// ShowTripDriverToPassenger(
///   tripId: "12345",
///   nameDriver: "Juan Pérez",
///   direccionOrigen: "Calle 123",
///   direccionDestino: "Avenida 456",
///   latitudOrigen: 4.12345,
///   latitudDestino: 4.54321,
///   longitudOrigen: -74.12345,
///   longitudDestino: -74.54321,
/// )
/// ```
///
class ShowTripDriverToPassenger extends ConsumerStatefulWidget {
  final String tripId;
  final String nameDriver;
  final String direccionOrigen;
  final String direccionDestino;
  final double latitudOrigen;
  final double latitudDestino;
  final double longitudOrigen;
  final double longitudDestino;
  const ShowTripDriverToPassenger(
      {Key? key,
      required this.tripId,
      required this.nameDriver,
      required this.direccionOrigen,
      required this.direccionDestino,
      required this.latitudOrigen,
      required this.latitudDestino,
      required this.longitudOrigen,
      required this.longitudDestino})
      : super(key: key);

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _OngoingTripViewSharedVehiclePassengerState();
}

class _OngoingTripViewSharedVehiclePassengerState
    extends ConsumerState<ShowTripDriverToPassenger>
    with TickerProviderStateMixin {
  final userDataPrefs = UserDataPrefs();
  GetUserModel? getUserProfile;
  late GoogleMapController mapController;
  late final RegisterUserController _registerEntraId;
  late Future<LatLng> _futurePosition;
  late Steps directionModel;
  final travelDataPrefs = TravelDataPrefs();
  TextEditingController controller = TextEditingController();
  String? tripId;
  List<TravelsDriftData> travelList = [];
  late SharedTripController _tripSharedController;
  late TravelService travelService;

  @override
  void initState() {
    super.initState();
    _registerEntraId = ref.read(registerUserControllerProvider);
    _tripSharedController = ref.read(sharedTripControllerProvider);
    _initializePrefs();
    _initializeToken();
    _futurePosition = _getInitialLocation();
  }

  /// Obtiene la ubicación inicial
  Future<LatLng> _getInitialLocation() async {
    final locationsProvider = ref.read(locationProvider.notifier);
    Position position = await locationsProvider.state.getMyCurrentLocation();

    return LatLng(position.latitude, position.longitude);
  }

  Future<void> _initializeToken() async {
    getUserProfile = await _registerEntraId.getUserInfoController();
  }

  @override
  Widget build(BuildContext context) {
    //final locationsProvider = ref.watch(locationProvider.notifier);
    final navigationController = ref.watch(showRouteToPassengerProvider);
    travelService = ref.watch(travelLocalServiceProvider);
    controller = TextEditingController(text: widget.direccionDestino);
    if (navigationController.directions.isNotEmpty) {
      directionModel = navigationController.directions.firstOrNull;
    }
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        automaticallyImplyLeading: false,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            ref.read(showRouteToPassengerProvider.notifier).stopNavigation();
            Navigator.of(context).pop();
          },
        ),
      ),
      body: FutureBuilder<LatLng>(
        future: _futurePosition,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
                child: FullScreenLoader()); // Cargando ubicación
          }

          if (snapshot.hasError || !snapshot.hasData) {
            return Center(
                child: Text(
              AppLocalizations.of(context)!.somethingWentWrong,
            ));
          }

          final LatLng initialLocation = snapshot.data!;
          debugPrint(
              "Ubicación inicial: ${initialLocation.latitude}, ${initialLocation.longitude}");

          return Stack(
            alignment: AlignmentDirectional.center,
            children: [
              GoogleMap(
                myLocationButtonEnabled: false,
                myLocationEnabled: false,
                zoomControlsEnabled: false,
                initialCameraPosition: CameraPosition(
                  target: initialLocation, // Usa la ubicación obtenida
                  zoom: 14,
                ),
                markers: navigationController.markers.values.toSet(),
                polylines:
                    Set<Polyline>.of(navigationController.polyline.values),
                onMapCreated: (GoogleMapController controller) async {
                  if (!ref
                      .read(showRouteToPassengerProvider.notifier)
                      .googleMapsController
                      .isCompleted) {
                    ref
                        .read(showRouteToPassengerProvider.notifier)
                        .googleMapsController
                        .complete(controller);
                  }
                  mapController = controller;
                  ref
                      .read(showRouteToPassengerProvider.notifier)
                      .navigateToDestination(controller, this, ref);
                },
              ),
              Positioned(
                bottom: Platform.isIOS ? 620 : 600,
                right: 23,
                child: IconButton(
                  onPressed: () {
                    if (navigationController.markers.isNotEmpty) {
                      // Obtiene el primer marcador de la lista (ajusta si hay más de uno)
                      Marker marker = navigationController.markers.values.last;

                      // Extrae la posición del marcador
                      LatLng markerPosition = marker.position;

                      // Mueve la cámara hacia la posición del marcador
                      mapController.animateCamera(
                        CameraUpdate.newCameraPosition(
                          CameraPosition(
                            target: markerPosition,
                            zoom:
                                14, // Ajusta el nivel de zoom según lo necesites
                          ),
                        ),
                      );
                    } else {
                      debugPrint("No hay marcadores disponibles");
                    }
                  },
                  icon: Image.asset(
                    'assets/images/border_line_location.png',
                    width: 70,
                    height: 70,
                    fit: BoxFit.fill,
                  ),
                ),
              ),
              Positioned(
                bottom: 100.0,
                child: IconButton.filled(
                  iconSize: 30,
                  color: Colors.blueAccent,
                  onPressed: () async {
                    try {
                      await _tripSharedController
                          .createRequestTripSharedController(
                              widget.tripId,
                              widget.latitudDestino,
                              widget.longitudDestino,
                              widget.direccionDestino);
                      showMyDialog(context, ref);
                    } catch (e) {
                      debugPrint("Error al crear la solicitud: $e");
                    }
                  },
                  icon: const Icon(
                    Icons.check,
                    color: Colors.white,
                  ),
                ),
              ),
              // Contenedor para el diseño del AppBar
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(20),
                      bottomRight: Radius.circular(20),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomTextfielInfo(
                        iconData: 'assets/images/Solid.png',
                        title: controller.text,
                        subtitle: AppLocalizations.of(context)!.destination,
                      ),
                      const SizedBox(height: 10),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Future<void> _initializePrefs() async {
    tripId = await travelDataPrefs.getTripId();
  }

  Future<void> getDataTravel() async {
    travelList = await travelService.getTravelData();
  }

  Future<List<DataTracking>> transformData() async {
    await getDataTravel();
    List<DataTracking> tracking = [];
    for (TravelsDriftData travel in travelList) {
      DataTracking data = DataTracking(
        latitude: travel.latitude,
        longitude: travel.longitude,
        speed: travel.speed.toInt(),
        adress: '',
      );
      tracking.add(data);
    }
    return tracking;
  }

  void showMyDialog(BuildContext context, WidgetRef ref) {
    ref.read(navigationProvider.notifier).stopNavigation();

    Future.delayed(const Duration(milliseconds: 200), () {
      if (context.mounted) {
        showDialog(
          context: context,
          builder: (BuildContext context) {
            return MyDialog(
              getUser: getUserProfile!,
              nameDriver: widget.nameDriver,
            );
          },
        );
      }
    });
  }
}

class MyDialog extends StatelessWidget {
  final GetUserModel getUser;
  final String nameDriver;

  const MyDialog({super.key, required this.getUser, required this.nameDriver});

  @override
  Widget build(BuildContext context) {
    final Responsive responsive = Responsive.fromContext(context);
    return Dialog(
      backgroundColor: Colors.transparent,
      child: SizedBox(
        width: responsive.wp(20),
        height: responsive.hp(20),
        child: Stack(
          children: [
            Card(
              shape: RoundedRectangleBorder(
                side: const BorderSide(
                    color: Color.fromARGB(255, 35, 167, 255), width: 2),
                borderRadius: BorderRadius.circular(45),
              ),
              elevation: 6,
              child: Container(
                alignment: AlignmentDirectional.center,
                width: responsive.wp(75),
                height: responsive.hp(35),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(
                      color: const Color.fromARGB(255, 35, 167, 255), width: 1),
                  borderRadius: BorderRadius.circular(45),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    RichText(
                      textAlign: TextAlign.center,
                      text: TextSpan(
                        style: TextStyle(
                            fontSize: responsive.hp(5), color: Colors.black),
                        children: [
                          TextSpan(
                            text: AppLocalizations.of(context)!
                                .requestCarpoolingTitle,
                            style: GoogleFonts.nunito(
                              fontWeight: FontWeight.w600,
                              textStyle:
                                  Theme.of(context).textTheme.headlineMedium,
                              fontSize: responsive.hp(2.8),
                              color: const Color.fromARGB(255, 0, 48, 135),
                            ),
                          ),
                          TextSpan(
                            text:
                                '${AppLocalizations.of(context)!.requestCarpoolingBody} $nameDriver',
                            style: GoogleFonts.nunito(
                              fontWeight: FontWeight.w600,
                              textStyle:
                                  Theme.of(context).textTheme.headlineMedium,
                              fontSize: responsive.hp(2.8),
                              color: const Color.fromARGB(255, 35, 167, 255),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(
                      height: 50,
                    ),
                  ],
                ),
              ),
            ),
            Positioned(
              left: responsive.wp(25),
              bottom: responsive
                  .wp(-2), // Ajusta la posición vertical de los botones
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CustomIconButtonImg(
                        size: responsive.wp(20),
                        onPressed: () {
                          Navigator.pushNamed(
                              context, NavigationBarView.routeName,
                              arguments: getUser);
                        },
                        svgPath: 'assets/icons/Solid_check_55.svg',
                      ),
                    ],
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
