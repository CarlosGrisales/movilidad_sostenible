import 'package:appimotion_plus/config/l10n/app_localizations.dart';
import 'package:appimotion_plus/controllers/routes/trip_business_controller.dart';
import 'package:appimotion_plus/ui/widgets/dialogs/custom_dialogs.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:appimotion_plus/controllers/preferences/travel_data_prefs.dart';
import 'package:appimotion_plus/models/drift/travel_database.dart';
import 'package:appimotion_plus/models/trips/end_trip_model.dart';
import 'package:appimotion_plus/services/local_storage/travel_service.dart';
import 'package:appimotion_plus/ui/providers/navigation/show_business_route_to_passenger_provider.dart';
import 'package:appimotion_plus/ui/views/business_route/widgets/custom_reservation_dialog.dart';
import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';
import 'package:appimotion_plus/utils/helpers/hours_centralizations.dart';
import '../../../models/routes/bussines_route.dart';
import '../../../models/maps/google_routes_model.dart';
import 'package:appimotion_plus/ui/providers/providers.dart';
import 'package:flutter_svg/flutter_svg.dart' show SvgPicture;

/// Clase `ShowBusinessRouteToPassenger`.
///
/// Esta vista muestra el mapa con los puntos de paradas de la ruta empresarial y un botón para reservar.
///
/// ### Características:
/// - Muestra un mapa interactivo con las paradas de la ruta empresarial.
/// - Incluye un botón para que el pasajero pueda reservar la ruta.
/// - Utiliza un diseño limpio y estilizado con íconos representativos.
///
/// ### Parámetros:
/// - **`route`**: Objeto `BusinessRoute` que contiene los detalles de la ruta empresarial (obligatorio).
class ShowBusinessRouteToPassenger extends ConsumerStatefulWidget {
  /// Objeto que contiene los detalles de la ruta empresarial.
  final BusinessRoute route;

  /// Constructor de la clase `ShowBusinessRouteToPassenger`.
  ///
  /// ### Parámetros:
  /// - **`route`**: Detalles de la ruta empresarial (obligatorio).
  const ShowBusinessRouteToPassenger({
    Key? key,
    required this.route,
  }) : super(key: key);

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _ShowBusinessRouteToPassengerState();
}

class _ShowBusinessRouteToPassengerState
    extends ConsumerState<ShowBusinessRouteToPassenger>
    with TickerProviderStateMixin {
  /// Modelo de direcciones.
  late Steps directionModel;

  /// Controlador de viajes empresariales.
  late final BussinesTripController _businessController;

  /// Preferencias de datos de viaje.
  final travelDataPrefs = TravelDataPrefs();

  /// Controlador de texto.
  TextEditingController controller = TextEditingController();

  /// Identificador del viaje.
  String? tripId;

  /// Lista de datos de viaje.
  List<TravelsDriftData> travelList = [];

  /// Servicio de datos de viaje.
  late TravelService travelService;

  /// Indica si los datos están cargando.
  bool isLoading = false;

  /// Diálogos personalizados.
  late final CustomDialogs customDialogs;

  @override
  void initState() {
    super.initState();
    customDialogs = CustomDialogs(context: context);
    _businessController = ref.read(businnesTripControllerProvider);
  }

  @override
  Widget build(BuildContext context) {
    final locationsProvider = ref.watch(locationProvider.notifier);
    final navigationController =
        ref.watch(showBusinessRouteToPassengerProvider);
    travelService = ref.watch(travelLocalServiceProvider);
    controller = TextEditingController(text: "");
    if (navigationController.directions.isNotEmpty) {
      directionModel = navigationController.directions.firstOrNull;
    }
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          foregroundColor: const Color(0xFF003087),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () {
              ref
                  .read(showBusinessRouteToPassengerProvider.notifier)
                  .stopNavigation();
              Navigator.of(context).pop();
            },
          ),
          title: Row(
            mainAxisSize: MainAxisSize.max,
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.blue,
                  ),
                  child: Center(
                    child: SvgPicture.asset(
                      "assets/icons/bussinesRoute.svg",
                      width: 25,
                      height: 25,
                      colorFilter:
                          const ColorFilter.mode(Colors.white, BlendMode.srcIn),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    CustomText(
                      text: widget.route.name,
                      fontSize: 1.9,
                      isBold: true,
                    ),
                    CustomText(
                      text: 'Code: ${widget.route.code}',
                      fontSize: 1.5,
                      textColor: Colors.blue,
                    )
                  ],
                ),
              ),
            ],
          ),
        ),
        body: Stack(
          alignment: AlignmentDirectional.center,
          children: [
            GoogleMap(
              compassEnabled: false,
              myLocationButtonEnabled: false,
              myLocationEnabled: true,
              zoomControlsEnabled: false,
              initialCameraPosition:
                  locationsProvider.state.initialCameraPosition,
              markers: navigationController.markers.values.toSet(),
              polylines: Set<Polyline>.of(navigationController.polyline.values),
              onMapCreated: (GoogleMapController controller) async {
                if (!ref
                    .read(showBusinessRouteToPassengerProvider.notifier)
                    .googleMapsController
                    .isCompleted) {
                  ref
                      .read(showBusinessRouteToPassengerProvider.notifier)
                      .googleMapsController
                      .complete(controller);
                }
                ref
                    .read(showBusinessRouteToPassengerProvider.notifier)
                    .navigateToDestination(controller, this, ref);
              },
            ),
            //boton reservar
            Positioned(
              bottom: 50.0,
              child: Container(
                width: MediaQuery.of(context).size.width - 60,
                margin: const EdgeInsets.symmetric(horizontal: 16),
                child: FilledButton(
                  onPressed: () async {
                    try {
                      final success = await _businessController
                          .reserveBussinesRouteController(
                        widget.route.id,
                      );

                      if (!success) return;
                      ref
                          .read(showBusinessRouteToPassengerProvider.notifier)
                          .stopNavigation();

                      customDialogReservationDetails(
                        context,
                        nameRoute: widget.route.name,
                        timeEnd: HoursCentralization
                            .transformDateAndHourToHourLocalTime(
                          widget.route.endTime,
                        ),
                        initialRouteName: widget.route.locationOrigin.address,
                        finishRouteName:
                            widget.route.locationDestination.address,
                        initialRouteTime: HoursCentralization
                            .transformDateAndHourToHourLocalTime(
                          widget.route.startTime,
                        ),
                        finishRouteTime: HoursCentralization
                            .transformDateAndHourToHourLocalTime(
                          widget.route.endTime,
                        ),
                      );
                    } catch (e) {
                      _showErrorDialog(
                        "¡Ups!",
                        AppLocalizations.of(context)!.somethingWentWrong,
                      );
                    }
                  },
                  style: const ButtonStyle(
                    backgroundColor: WidgetStatePropertyAll<Color>(
                      Color(0xFF003087),
                    ),
                  ),
                  child: CustomText(
                    text: AppLocalizations.of(context)!.reserve,
                    fontSize: 1.6,
                    textColor: Colors.white,
                  ),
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
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 12,
                          height: 12,
                          decoration: const BoxDecoration(
                              shape: BoxShape.circle, color: Colors.green),
                        ),
                        const SizedBox(
                          width: 8,
                        ),
                        CustomText(
                          text: widget.route.locationOrigin.address,
                          fontSize: 1.5,
                          isBold: true,
                          textColor: Colors.blue,
                        ),
                      ],
                    ),
                    CustomText(
                      text: HoursCentralization.adjustDateAndHourToLocalTime(
                          widget.route.startTime),
                      fontSize: 1.5,
                      isBold: true,
                      textColor: Colors.blue,
                    )
                  ],
                ),
              ),
            )
          ],
        ));
  }

  /// Muestra un diálogo de error en caso de fallo
  void _showErrorDialog(String title, String description) {
    customDialogs.errorAlert(
      title: title,
      description: description,
    );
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
}
