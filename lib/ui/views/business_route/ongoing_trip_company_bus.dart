import 'dart:math';
import 'package:appimotion_plus/config/l10n/app_localizations.dart';
import 'package:appimotion_plus/controllers/preferences/travel_data_prefs.dart';
import 'package:appimotion_plus/controllers/routes/trip_controller.dart';
import 'package:appimotion_plus/models/drift/travel_database.dart';
import 'package:appimotion_plus/models/trips/end_trip_model.dart';
import 'package:appimotion_plus/services/local_storage/travel_service.dart';
import 'package:appimotion_plus/ui/views/business_route/dialogs/custom_dialog.dart';
import 'package:appimotion_plus/ui/views/star_trip/trip_transport_finish.dart';
import 'package:appimotion_plus/ui/widgets/custom_button_transport_selected.dart';
import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';
import 'package:appimotion_plus/ui/widgets/custom_textfiel_info.dart';
import 'package:appimotion_plus/ui/widgets/dialogs/custom_progress_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_maps_utils/google_maps_utils.dart';
import '../../../controllers/preferences/user_data_prefs.dart';
import '../../../models/maps/google_routes_model.dart';
import '../../../utils/helpers/hours_centralizations.dart';
import '../../providers/navigation/bus_navigation_provider.dart';
import 'package:appimotion_plus/ui/providers/providers.dart';

import 'package:geolocator/geolocator.dart';

/// Clase `OngoingTripViewBusinessRoute`.
///
/// Este widget representa la vista de un viaje empresarial en curso.
/// Es útil para mostrar información en tiempo real sobre el viaje, como la ruta, el destino, el tiempo estimado y la distancia restante.
///
/// ### Características:
/// - Muestra un mapa interactivo con la ruta y los marcadores.
/// - Incluye información sobre el destino, tiempo estimado de llegada y distancia.
/// - Permite iniciar y finalizar el viaje con botones interactivos.
/// - Realiza un seguimiento de los datos del viaje, como la ubicación y la distancia recorrida.
///
/// ### Parámetros:
/// - **`reservationId`**: Identificador de la reserva (obligatorio).
/// - **`tripDuration`**: Duración estimada del viaje en minutos (obligatorio).
/// - **`vehicleTypeId`**: Identificador del tipo de vehículo (obligatorio).
/// - **`vehiclePoints`**: Puntos asignados al vehículo (obligatorio).
/// - **`nameRoute`**: Nombre de la ruta (obligatorio).
/// - **`direccionOrigen`**: Dirección de origen del viaje (obligatorio).
/// - **`latitudOrigen`**: Latitud de origen (obligatorio).
/// - **`longitudOrigen`**: Longitud de origen (obligatorio).
/// - **`direccionDestino`**: Dirección de destino del viaje (obligatorio).
/// - **`latitudDestino`**: Latitud de destino (obligatorio).
/// - **`longitudDestino`**: Longitud de destino (obligatorio).
class OngoingTripViewBusinessRoute extends ConsumerStatefulWidget {
  /// Identificador de la reserva.
  final String reservationId;

  /// Duración estimada del viaje en minutos.
  final int tripDuration;

  /// Identificador del tipo de vehículo.
  final String vehicleTypeId;

  /// Puntos asignados al vehículo.
  final double vehiclePoints;

  /// Nombre de la ruta.
  final String nameRoute;

  /// Dirección de origen del viaje.
  final String direccionOrigen;

  /// Latitud de origen.
  final double latitudOrigen;

  /// Longitud de origen.
  final double longitudOrigen;

  /// Dirección de destino del viaje.
  final String direccionDestino;

  /// Latitud de destino.
  final double latitudDestino;

  /// Longitud de destino.
  final double longitudDestino;

  /// Constructor de la clase `OngoingTripViewBusinessRoute`.
  ///
  /// ### Parámetros:
  /// - **`reservationId`**: Identificador de la reserva (obligatorio).
  /// - **`tripDuration`**: Duración estimada del viaje (obligatorio).
  /// - **`vehicleTypeId`**: Identificador del tipo de vehículo (obligatorio).
  /// - **`vehiclePoints`**: Puntos asignados al vehículo (obligatorio).
  /// - **`nameRoute`**: Nombre de la ruta (obligatorio).
  /// - **`direccionOrigen`**: Dirección de origen (obligatorio).
  /// - **`latitudOrigen`**: Latitud de origen (obligatorio).
  /// - **`longitudOrigen`**: Longitud de origen (obligatorio).
  /// - **`direccionDestino`**: Dirección de destino (obligatorio).
  /// - **`latitudDestino`**: Latitud de destino (obligatorio).
  /// - **`longitudDestino`**: Longitud de destino (obligatorio).
  const OngoingTripViewBusinessRoute({
    super.key,
    required this.reservationId,
    required this.tripDuration,
    required this.vehiclePoints,
    required this.nameRoute,
    required this.vehicleTypeId,
    required this.direccionOrigen,
    required this.latitudOrigen,
    required this.longitudOrigen,
    required this.direccionDestino,
    required this.latitudDestino,
    required this.longitudDestino,
  });

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _OngoingTripViewBusinessRouteState();
}

class _OngoingTripViewBusinessRouteState
    extends ConsumerState<OngoingTripViewBusinessRoute>
    with TickerProviderStateMixin {
  /// Preferencias del usuario.
  final userDataPrefs = UserDataPrefs();

  /// Modelo de direcciones.
  late Steps directionModel;

  /// Preferencias de datos de viaje.
  final travelDataPrefs = TravelDataPrefs();

  /// Controlador de texto para la dirección de destino.
  TextEditingController controller = TextEditingController();

  /// Identificador del viaje.
  String? tripId;

  /// Latitud actual.
  double? currentLatitude;

  /// Longitud actual.
  double? currentLongitude;

  /// Indica si se debe mostrar el botón de finalizar viaje.
  bool showEndTripButton = false;

  /// Distancia recorrida en kilómetros.
  double kilometers = 0;

  /// Lista de datos de viaje.
  List<TravelsDriftData> travelList = [];

  /// Controlador de viajes regulares.
  late RegularTripController _tripsController;

  /// Servicio de datos de viaje.
  late TravelService travelDataService;

  /// Diálogo de progreso personalizado.
  late final CustomProgressDialog _customProgressDialog;

  @override
  void initState() {
    super.initState();
    _customProgressDialog = CustomProgressDialog(context: context);
    _tripsController = ref.read(regularTripControllerProvider);
    _initializePrefs();
  }

  @override
  Widget build(BuildContext context) {
    final locationsProvider = ref.watch(locationProvider.notifier);
    final navigationController = ref.watch(busNavigationProvider);
    travelDataService = ref.watch(travelLocalServiceProvider);
    controller = TextEditingController(text: widget.direccionDestino);
    if (navigationController.directions.isNotEmpty) {
      directionModel = navigationController.directions.firstOrNull;
    }
    return PopScope(
      canPop: false,
      child: Stack(
        children: [
          Scaffold(
            appBar: AppBar(
              backgroundColor: Colors.white,
              surfaceTintColor: Colors.white,
              automaticallyImplyLeading: false,
              shadowColor: Colors.black,
              toolbarHeight: 180,
              elevation: 20,
              shape: const ContinuousRectangleBorder(
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(50),
                  bottomRight: Radius.circular(60),
                ),
              ),
              title: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 10),
                  CustomTextfielInfo(
                    iconData: 'assets/images/Solid.png',
                    title: widget.direccionDestino,
                    subtitle: AppLocalizations.of(context)!.destination,
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      CustomText(
                        text: navigationController.time,
                        fontSize: 1.8,
                      ),
                      Column(
                        children: [
                          CustomText(
                            text: AppLocalizations.of(context)!.arrive,
                            fontSize: 1.8,
                          ),
                          CustomText(
                            text: navigationController.estimatedTime,
                            fontSize: 1.8,
                          ),
                        ],
                      ),
                      CustomText(
                        text: navigationController.distance,
                        fontSize: 1.8,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            body: Stack(
              children: [
                SafeArea(
                  child: Stack(
                    children: [
                      GoogleMap(
                        myLocationButtonEnabled: false,
                        myLocationEnabled: false,
                        zoomControlsEnabled: false,
                        initialCameraPosition:
                            locationsProvider.state.initialCameraPosition,
                        markers: navigationController.markers.values.toSet(),
                        polylines: Set<Polyline>.of(
                          navigationController.polyline.values,
                        ),
                        onMapCreated: (GoogleMapController controller) async {
                          if (!ref
                              .read(busNavigationProvider.notifier)
                              .googleMapsController
                              .isCompleted) {
                            ref
                                .read(busNavigationProvider.notifier)
                                .googleMapsController
                                .complete(controller);
                          }
                          ref
                              .read(busNavigationProvider.notifier)
                              .navigateToDestination(controller, this, ref);
                        },
                      ),
                    ],
                  ),
                ),
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Material(
                    elevation: 2.0,
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(22.0),
                      topRight: Radius.circular(22.0),
                    ),
                    child: Container(
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        boxShadow: [
                          BoxShadow(
                            blurRadius: 22.0,
                            color: Color(0x33000000),
                            offset: Offset(0.0, 0.0),
                            spreadRadius: 4.0,
                          ),
                        ],
                        borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(0.0),
                          bottomRight: Radius.circular(0.0),
                          topLeft: Radius.circular(22.0),
                          topRight: Radius.circular(22.0),
                        ),
                      ),
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          CustomButtonSelected(
                            buttonText:
                                AppLocalizations.of(context)!.companybus,
                            vehiclePoints: widget.vehiclePoints,
                          ),

                          const SizedBox(height: 16.0),
                          //boton estoy en la ruta empresarial
                          Visibility(
                            visible: !showEndTripButton,
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                              ),
                              child: SizedBox(
                                width: double.infinity,
                                child: OutlinedButton(
                                  onPressed: () {
                                    customDialog(
                                      context,
                                      showTwoButtons: true,
                                      title: AppLocalizations.of(context)!
                                          .youarealready,
                                      content: '${widget.nameRoute} ?',
                                      onFirstButtonPressed: () {
                                        Navigator.pop(context);
                                      },
                                      //boton aceptar finalizar el viaje
                                      onSecondButtonPressed: () async {
                                        final hasStarted = await startTrip();
                                        if (!hasStarted) return;
                                        setState(() {
                                          showEndTripButton = true;
                                        });
                                        Navigator.pop(context);
                                      },
                                      sizeFound: 2.5,
                                    );
                                  },
                                  child: CustomText(
                                    text: AppLocalizations.of(context)!
                                        .businessRoute,
                                    fontSize: (2.0),
                                    textColor: const Color(0xFF003087),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          //boton finalizar recorrido
                          Visibility(
                            visible: showEndTripButton,
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                              ),
                              child: SizedBox(
                                width: double.infinity,
                                child: FilledButton(
                                  onPressed: () async {
                                    ref
                                        .read(busNavigationProvider.notifier)
                                        .stopNavigation();

                                    List<DataTracking> transformedData =
                                        await transformData();

                                    final tripIndicator = await _tripsController
                                        .endTripController(
                                      endTrip: EndTrip(
                                        tripId: tripId!,
                                        type: 1,
                                        points: widget.vehiclePoints,
                                        kilometres: kilometers,
                                        dataTracking: transformedData,
                                      ),
                                    );

                                    if (tripIndicator == null) return;

                                    await Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            TripTransportFinish(
                                                tripIndicators: tripIndicator,
                                                vehicle: AppLocalizations.of(
                                                        context)!
                                                    .companybus),
                                      ),
                                    );
                                  },
                                  style: const ButtonStyle(
                                    backgroundColor:
                                        WidgetStatePropertyAll<Color>(
                                      Color(0xFF003087),
                                    ), // Cambia el color aquí
                                  ),
                                  child: CustomText(
                                    text: AppLocalizations.of(context)!.endTrip,
                                    fontSize: (2.0),
                                    textColor: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 30),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  Future<void> _initializePrefs() async {
    tripId = await travelDataPrefs.getTripId();
    currentLatitude = await travelDataPrefs.getCurrentLocationLat();
    currentLongitude = await travelDataPrefs.getCurrentLocationLong();
  }

  Future<void> getDataTravel() async {
    travelList = await travelDataService.getTravelData();
  }

  Future<Position> getCurrentLocation() async {
    final locationProviderState = ref.read(locationProvider.notifier).state;
    return await locationProviderState.getMyCurrentLocation();
  }

  Future<List<DataTracking>> transformData() async {
    _customProgressDialog.show();
    try {
      await getDataTravel();
      List<DataTracking> tracking = [];
      List<Point> points = [];

      // Obtener la ubicación actual del dispositivo
      Position position = await getCurrentLocation();

      // Verificar si currentLatitude y currentLongitude no están vacíos o nulos
      if (currentLatitude != 0.0 && currentLongitude != 0.0) {
        DataTracking firstData = DataTracking(
          latitude: currentLatitude!,
          longitude: currentLongitude!,
          speed: 0,
          adress: 'Inicio',
        );
        tracking.add(firstData);
        points.add(Point(currentLatitude!, currentLongitude!));
      }

      for (TravelsDriftData travel in travelList) {
        DataTracking data = DataTracking(
          latitude: travel.latitude,
          longitude: travel.longitude,
          speed: travel.speed.toInt(),
          adress: '',
        );
        tracking.add(data);
        points.add(Point(travel.latitude, travel.longitude));
      }

      // Crear el último elemento con la ubicación actual del dispositivo
      DataTracking lastData = DataTracking(
        latitude: position.latitude,
        longitude: position.longitude,
        speed: 0,
        adress: 'Fin',
      );
      tracking.add(lastData);
      points.add(Point(position.latitude, position.longitude));

      String stringKm = (SphericalUtils.computeDistanceFromListOfPoints(
                points,
              ).toDouble() /
              1000)
          .toStringAsFixed(3);

      kilometers = double.parse(stringKm);

      return tracking;
    } catch (e) {
      return [];
    } finally {
      _customProgressDialog.dissmiss();
    }
  }

  Future<bool> startTrip() async {
    String timeZone = await FlutterTimezone.getLocalTimezone();
    final response = await _tripsController.startTripController(
      tripDuration: widget.tripDuration.toDouble(),
      timeZone: timeZone,
      dateTimeEnd: HoursCentralization.adjustDateFromNow(21),
      vehicleTypeId: "65a05e5a178ca656792fd60a",
      tripType: 1,
      direccionOrigen: widget.direccionOrigen,
      latitudOrigen: widget.latitudOrigen,
      longitudOrigen: widget.longitudOrigen,
      direccionDestino: widget.direccionDestino,
      latitudDestino: widget.latitudDestino,
      longitudDestino: widget.longitudDestino,
      reservationId: widget.reservationId,
    );

    return response != null;
  }
}
