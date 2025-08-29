import 'package:appimotion_plus/controllers/preferences/travel_data_prefs.dart';
import 'package:appimotion_plus/controllers/routes/trip_controller.dart';
import 'package:appimotion_plus/controllers/routes/trip_shared_controller.dart';
import 'package:appimotion_plus/models/drift/travel_database.dart';
import 'package:appimotion_plus/models/trips/end_trip_model.dart';
import 'package:appimotion_plus/services/local_storage/travel_service.dart';
import 'package:appimotion_plus/ui/views/star_trip/trip_transport_finish.dart';
import 'package:appimotion_plus/ui/widgets/custom_icon_button_img.dart';
import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';
import 'package:appimotion_plus/ui/widgets/custom_textfiel_info.dart';
import 'package:appimotion_plus/ui/widgets/dialogs/custom_progress_dialog.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../controllers/preferences/user_data_prefs.dart';
import '../../../models/maps/google_routes_model.dart';
import '../../../models/trips/tripshared_users_applicants_model.dart';
import '../../../utils/responsive.dart';
import '../../widgets/custom_icon_button_outlined.dart';
import 'package:appimotion_plus/ui/providers/providers.dart';
import 'package:appimotion_plus/config/l10n/app_localizations.dart';
import 'package:url_launcher/url_launcher.dart';
import 'dart:math';
import 'package:google_maps_utils/google_maps_utils.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../utils_home/support_home_view.dart';
import 'package:geolocator/geolocator.dart';

/// Clase `OngoingTripViewSharedVehicle`.
///
/// Este widget representa la vista de un viaje en curso para un vehículo compartido.
///
/// ### Características:
/// - Muestra un mapa interactivo con marcadores y rutas.
/// - Incluye un carrusel de usuarios pasajeros.
/// - Permite finalizar el viaje y registrar los datos de seguimiento.
/// - Incluye un botón para acceder a soporte técnico.
///
/// ### Parámetros:
/// - **`tripSharedId`**: Identificador del viaje compartido.
/// - **`vehicleId`**: Identificador del vehículo.
/// - **`latOrigen`**: Latitud del origen del viaje.
/// - **`longOrigen`**: Longitud del origen del viaje.
///
/// ### Ejemplo de uso:
/// ```dart
/// OngoingTripViewSharedVehicle(
///   tripSharedId: "12345",
///   vehicleId: "ABC123",
///   latOrigen: 4.12345,
///   longOrigen: -74.12345,
/// )
/// ```
class OngoingTripViewSharedVehicle extends ConsumerStatefulWidget {
  /// Identificador del viaje compartido.
  final String tripSharedId;

  /// Identificador del vehículo.
  final String vehicleId;

  /// Latitud del origen del viaje.
  final double? latOrigen;

  /// Longitud del origen del viaje.
  final double? longOrigen;

  /// Constructor de la clase `OngoingTripViewSharedVehicle`.
  const OngoingTripViewSharedVehicle({
    super.key,
    required this.tripSharedId,
    required this.vehicleId,
    required this.latOrigen,
    required this.longOrigen,
  });

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _OngoingTripViewSharedVehicleState();
}

class _OngoingTripViewSharedVehicleState
    extends ConsumerState<OngoingTripViewSharedVehicle>
    with TickerProviderStateMixin {
  final userDataPrefs = UserDataPrefs();
  late Steps directionModel;
  final travelDataPrefs = TravelDataPrefs();
  TextEditingController controller = TextEditingController();
  String? tripId;
  double? currentLatitude;
  double? currentLongitude;
  List<TravelsDriftData> travelList = [];
  late RegularTripController _tripsController;
  late TravelService travelService;
  double kilometers = 0;
  List<TripsharedUsersApplicants> _listTripSharedUser = [];
  late SharedTripController tripSharedUsersController;
  late final CustomProgressDialog _customProgressDialog;

  @override
  void initState() {
    super.initState();
    _tripsController = ref.read(regularTripControllerProvider);
    tripSharedUsersController = ref.read(sharedTripControllerProvider);
    _customProgressDialog = CustomProgressDialog(context: context);
    _initializePrefs();
    _initializeList();
  }

  Future<void> _initializeList() async {
    try {
      final List<TripsharedUsersApplicants> list =
          await tripSharedUsersController
              .getTripSharedUsersApplicantsController();
      setState(() {
        _listTripSharedUser = list;
      });
    } catch (e) {
      debugPrint("Error en la lista de los usuarios aceptados $e");
    }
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
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        automaticallyImplyLeading: false,
        shadowColor: Colors.black38,
        toolbarHeight: 180,
        elevation: 10,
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
                  initialCameraPosition:
                      locationsProvider.state.initialCameraPosition,
                  markers: navigationController.markers.values.toSet(),
                  polylines:
                      Set<Polyline>.of(navigationController.polyline.values),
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
                //boton soporte técnico

                Positioned(
                  top: 10.0,
                  right: 16.0,
                  child: Row(
                    children: [
                      Padding(
                        padding:
                            const EdgeInsetsDirectional.fromSTEB(0, 0, 22, 0),
                        child: CustomIconButtonOutlined(
                          color: const Color(0xFF003087),
                          onPressed: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const SupportHomeView(),
                            ),
                          ),
                          icon: SvgPicture.asset(
                            'assets/icons/soporte.svg',
                            fit: BoxFit.contain,
                          ),
                        ),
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
                      height: 280,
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
                      padding: const EdgeInsets.all(5.0),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          //carrusel de usuarios pasajeros
                          BottomSheetCarousel(listUser: _listTripSharedUser),
                          //boton finalizar viaje carro compartido conductor
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 18),
                            child: SizedBox(
                              width: double.infinity,
                              child: OutlinedButton(
                                onPressed: () async {
                                  ref
                                      .read(navigationProvider.notifier)
                                      .stopNavigation();

                                  List<DataTracking> transformedData =
                                      await transformData();

                                  final tripIndicator =
                                      await _tripsController.endTripController(
                                    endTrip: EndTrip(
                                      tripId: tripId!,
                                      tripSharedId: widget.tripSharedId,
                                      type: 2,
                                      points: 0,
                                      kilometres: kilometers,
                                      dataTracking: transformedData,
                                    ),
                                  );
                                  if (tripIndicator == null) return;

                                  await Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => TripTransportFinish(
                                        tripIndicators: tripIndicator,
                                        vehicle: widget.vehicleId,
                                      ),
                                    ),
                                  );
                                },
                                child: CustomText(
                                  text: AppLocalizations.of(context)!.endTrip,
                                  fontSize: (2.0),
                                  textColor: const Color(0xFF003087),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                )
              ],
            ),
          ),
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

      DataTracking firstData = DataTracking(
        latitude: widget.latOrigen!,
        longitude: widget.longOrigen!,
        speed: 0,
        adress: 'Inicio',
      );
      if (currentLatitude != 0.0 && currentLongitude != 0.0) {
        tracking.add(firstData);
        points.add(Point(currentLatitude!, currentLongitude!));
      } else if (widget.latOrigen != null &&
          widget.longOrigen != null &&
          widget.latOrigen != 0.0 &&
          widget.longOrigen != 0.0) {
        tracking.add(firstData);
        points.add(Point(widget.latOrigen!, widget.longOrigen!));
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

class BottomSheetCarousel extends ConsumerStatefulWidget {
  final List<TripsharedUsersApplicants> listUser;

  const BottomSheetCarousel({Key? key, required this.listUser})
      : super(key: key);

  @override
  ConsumerState<BottomSheetCarousel> createState() => _BottomSheetCarousel();
}

class _BottomSheetCarousel extends ConsumerState<BottomSheetCarousel> {
  final PageController _pageController = PageController(viewportFraction: 0.8);
  late SharedTripController tripSharedUsersController;

  @override
  void initState() {
    super.initState();
    tripSharedUsersController = ref.read(sharedTripControllerProvider);
  }

  @override
  Widget build(BuildContext context) {
    final Responsive responsive = Responsive.fromContext(context);
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      height: widget.listUser.isEmpty ? 50 : 150,
      width: double.infinity,
      alignment: Alignment.center,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(30.0),
          topRight: Radius.circular(30.0),
        ),
      ),
      child: widget.listUser.isEmpty
          ? Center(
              child: Text(
              AppLocalizations.of(context)!.useravailable,
            ))
          : Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Expanded(
                  child: Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back_ios),
                        onPressed: () {
                          _pageController.previousPage(
                            duration: const Duration(milliseconds: 200),
                            curve: Curves.easeInOut,
                          );
                        },
                      ),
                      Expanded(
                        child: PageView.builder(
                          controller: _pageController,
                          itemCount: widget.listUser.length,
                          itemBuilder: (context, index) {
                            TripsharedUsersApplicants userDetails =
                                widget.listUser[index];
                            return Card(
                              elevation: 3,
                              shadowColor: Colors.black54,
                              color: Colors.white,
                              shape: RoundedRectangleBorder(
                                side: const BorderSide(
                                    color: Color.fromARGB(255, 35, 167, 255),
                                    width: 1),
                                borderRadius: BorderRadius.circular(45),
                              ),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: <Widget>[
                                  ListTile(
                                    leading: ClipOval(
                                      child: Image.asset(
                                        "assets/images/perfil.png",
                                        width: 45,
                                        height: 45,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                    title: CustomText(
                                      text: AppLocalizations.of(context)!
                                          .nextpassenger,
                                      fontSize: 1.4,
                                      textColor: Colors.grey,
                                    ),
                                    subtitle: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        CustomText(
                                            text: userDetails.userName,
                                            fontSize: 1.7),
                                        CustomText(
                                          text: userDetails.finalAddress,
                                          fontSize: 1.4,
                                          textColor: Colors.blue,
                                        ),
                                      ],
                                    ),
                                  ),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: <Widget>[
                                      CustomIconButtonImg(
                                        size: responsive.wp(9),
                                        onPressed: () {
                                          openWhatsAppChat(
                                              userDetails.telephone);
                                        },
                                        svgPath:
                                            'assets/icons/Solid_chat_40.svg',
                                      ),
                                      const SizedBox(width: 8),
                                      CustomIconButtonImg(
                                        size: responsive.wp(9),
                                        onPressed: () {
                                          makePhoneCall(userDetails.telephone);
                                        },
                                        svgPath:
                                            'assets/icons/Solid_call_40.svg',
                                      ),
                                      const SizedBox(width: 20),
                                    ],
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.arrow_forward_ios),
                        onPressed: () {
                          _pageController.nextPage(
                            duration: const Duration(milliseconds: 200),
                            curve: Curves.easeInOut,
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}

// tiene que ser en este formato openWhatsAppChat("+1234567890");
void openWhatsAppChat(String phoneNumber) async {
  String whatsappUrl = "https://wa.me/$phoneNumber";
  if (await canLaunch(whatsappUrl)) {
    await launch(whatsappUrl);
  } else {
    debugPrint("No se pudo abrir WhatsApp");
  }
}

void makePhoneCall(String phoneNumber) async {
  String telUrl = "tel:$phoneNumber";
  if (await canLaunch(telUrl)) {
    await launch(telUrl);
  } else {
    debugPrint("No se pudo realizar la llamada");
  }
}
