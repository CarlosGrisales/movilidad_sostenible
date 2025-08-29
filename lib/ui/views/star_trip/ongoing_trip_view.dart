import 'dart:math';
import 'package:appimotion_plus/controllers/preferences/travel_data_prefs.dart';
import 'package:appimotion_plus/controllers/routes/trip_controller.dart';
import 'package:appimotion_plus/models/drift/travel_database.dart';
import 'package:appimotion_plus/models/trips/end_trip_model.dart';
import 'package:appimotion_plus/services/local_storage/travel_service.dart';
import 'package:appimotion_plus/ui/widgets/custom_button_transport_selected.dart';
import 'package:appimotion_plus/ui/widgets/custom_textfiel_info.dart';
import 'package:appimotion_plus/ui/widgets/dialogs/custom_progress_dialog.dart';
import 'package:wakelock_plus/wakelock_plus.dart';
import 'package:appimotion_plus/ui/views/star_trip/trip_transport_finish.dart';
import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../controllers/preferences/user_data_prefs.dart';
import '../../../models/maps/google_routes_model.dart';
import '../../widgets/custom_icon_button_outlined.dart';
import 'package:google_maps_utils/google_maps_utils.dart';
import 'package:flutter_svg/flutter_svg.dart' show SvgPicture;
import 'package:appimotion_plus/ui/providers/providers.dart';
import 'package:appimotion_plus/config/l10n/app_localizations.dart';
import '../utils_home/notifications_home_view.dart';
import 'package:geolocator/geolocator.dart';

/// Clase `OngoingTripView`.
///
/// Este widget representa la vista de un viaje en curso, mostrando información en tiempo real sobre la navegación, el destino y las estadísticas del viaje.
///
/// ### Características:
/// - Muestra un mapa interactivo con la ruta y el destino.
/// - Proporciona información en tiempo real como tiempo estimado de llegada, distancia y tiempo transcurrido.
/// - Permite finalizar el viaje y registrar los datos de seguimiento.
/// - Integra un botón para acceder a notificaciones durante el viaje.
///
/// ### Parámetros:
/// - **`vehicleTypeId`**: Identificador del tipo de vehículo.
/// - **`vehiclePoints`**: Puntos asociados al vehículo.
/// - **`tripType`** *(opcional)*: Tipo de viaje (por defecto, `3`).
/// - **`tripSharedId`** *(opcional)*: Identificador del viaje compartido.
///
/// ### Ejemplo de uso:
/// ```dart
/// OngoingTripView(
///   vehicleTypeId: "12345",
///   vehiclePoints: 10.0,
///   tripType: 1,
///   tripSharedId: "abc123",
/// )
/// ```

class OngoingTripView extends ConsumerStatefulWidget {
  /// Identificador del tipo de vehículo.
  final String vehicleTypeId;

  /// Puntos asociados al vehículo.
  final double vehiclePoints;

  /// Tipo de viaje (opcional).
  final int? tripType;

  /// Identificador del viaje compartido (opcional).
  final String? tripSharedId;

  /// Constructor de la clase `OngoingTripView`.
  const OngoingTripView({
    super.key,
    required this.vehicleTypeId,
    required this.vehiclePoints,
    this.tripType,
    this.tripSharedId,
  });

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _OngoingTripViewState();
}

class _OngoingTripViewState extends ConsumerState<OngoingTripView>
    with TickerProviderStateMixin {
  /// Preferencias del usuario.
  final userDataPrefs = UserDataPrefs();

  /// Token del usuario.
  String? token;

  /// Modelo de direcciones.
  late Steps directionModel;

  /// Preferencias de datos de viaje.
  final travelDataPrefs = TravelDataPrefs();

  /// Controlador de texto para el destino.
  TextEditingController controller = TextEditingController();

  /// Identificador del viaje.
  String? tripId;

  /// Coordenadas actuales.
  double? currentLatitude;
  double? currentLongitude;

  /// Lista de datos de viaje.
  List<TravelsDriftData> travelList = [];

  /// Distancia recorrida en kilómetros.
  double kilometers = 0;

  /// Nombre del vehículo.
  String vehicleName = "";

  /// Controlador de viajes regulares.
  late RegularTripController _tripsController;

  /// Servicio de viajes.
  late TravelService travelService;

  /// Diálogo de progreso personalizado.
  late final CustomProgressDialog _customProgressDialog;

  @override
  void initState() {
    super.initState();
    _tripsController = ref.read(regularTripControllerProvider);
    _customProgressDialog = CustomProgressDialog(context: context);
    WakelockPlus.enable();
    _initializePrefs();
  }

  @override
  void dispose() {
    controller.dispose(); // Si estás guardando el controlador, lo liberas
    WakelockPlus.disable(); // Deshabilitar el wakelock
    super.dispose(); // Llamada a dispose del padre
  }

  @override
  Widget build(BuildContext context) {
    final locationsProvider = ref.watch(locationProvider.notifier);
    final navigationController = ref.watch(navigationProvider);
    travelService = ref.watch(travelLocalServiceProvider);
    controller = TextEditingController(text: navigationController.destination);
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
                shadowColor: Colors.black54,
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
                      title: controller.text,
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
                        myLocationEnabled: true,
                        zoomControlsEnabled: false,
                        compassEnabled: false,
                        mapToolbarEnabled: false,
                        initialCameraPosition:
                            locationsProvider.state.initialCameraPosition,
                        markers: navigationController.markers.values.toSet(),
                        polylines: Set<Polyline>.of(
                            navigationController.polyline.values),
                        onMapCreated: (GoogleMapController controller) async {
                          if (!ref
                              .read(navigationProvider.notifier)
                              .googleMapsController
                              .isCompleted) {
                            ref
                                .read(navigationProvider.notifier)
                                .googleMapsController
                                .complete(controller);
                          }
                          ref
                              .read(navigationProvider.notifier)
                              .navigateToDestination(controller, this);
                        },
                      ),
                      //icono campana
                      Positioned(
                        top: 15.0,
                        right: 16.0,
                        child: Row(
                          children: [
                            CustomIconButtonOutlined(
                              onPressed: () => Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      const NotificationstHomeView(),
                                ),
                              ),
                              icon: SvgPicture.asset(
                                'assets/icons/notificaciones.svg',
                                fit: BoxFit.contain,
                              ),
                            ),
                            const SizedBox(width: 16.0),
                          ],
                        ),
                      ),
                    ],
                  )),
                  //informacion en la parte inferior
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
                            )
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
                                buttonText: widget.vehicleTypeId,
                                vehiclePoints: widget.vehiclePoints),
                            const SizedBox(height: 16.0),
                            //finalizar viaje
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 14),
                              child: SizedBox(
                                width: double.infinity,
                                child: FilledButton(
                                  onPressed: () async {
                                    ref
                                        .read(navigationProvider.notifier)
                                        .stopNavigation();

                                    // Espera a que transformData() se complete y luego llama a endTrip
                                    List<DataTracking> transformedData =
                                        await transformData();
                                    final tripIndicator = await _tripsController
                                        .endTripController(
                                      endTrip: EndTrip(
                                        tripId: tripId!,
                                        type: widget.tripType ?? 3,
                                        tripSharedId: widget.tripSharedId,
                                        points: 0,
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
                                          vehicle: widget.vehicleTypeId,
                                        ),
                                      ),
                                    );
                                  },
                                  style: const ButtonStyle(
                                    backgroundColor:
                                        WidgetStatePropertyAll<Color>(
                                      Color(0xFF003087),
                                    ),
                                  ),
                                  child: CustomText(
                                    text: AppLocalizations.of(context)!.endTrip,
                                    fontSize: (1.9),
                                    textColor: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 16.0),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            )
          ],
        ));
  }

  Future<void> _initializePrefs() async {
    tripId = await travelDataPrefs.getTripId();
    currentLatitude = await travelDataPrefs.getCurrentLocationLat();
    currentLongitude = await travelDataPrefs.getCurrentLocationLong();
    token = await userDataPrefs.getUserToken();
  }

  Future<void> getDataTravel() async {
    travelList = await travelService.getTravelData();
  }

  Future<Position> getCurrentLocation() async {
    final locationProviderState = ref.read(locationProvider.notifier).state;
    return await locationProviderState.getMyCurrentLocation();
  }

  Future<List<DataTracking>> transformData() async {
    try {
      _customProgressDialog.show();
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
      points.add(Point(
        position.latitude,
        position.longitude,
      ));

      String stringKm =
          (SphericalUtils.computeDistanceFromListOfPoints(points).toDouble() /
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
}
