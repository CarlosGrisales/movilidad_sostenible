import 'package:appimotion_plus/controllers/employees/user_controller.dart';
import 'package:appimotion_plus/controllers/preferences/travel_data_prefs.dart';
import 'package:appimotion_plus/controllers/routes/trip_controller.dart';
import 'package:appimotion_plus/models/drift/travel_database.dart';
import 'package:appimotion_plus/models/manegement/get_user_model.dart';
import 'package:appimotion_plus/models/trips/end_trip_model.dart';
import 'package:appimotion_plus/services/local_storage/travel_service.dart';
import 'package:appimotion_plus/ui/providers/navigation/passenger_navigation_provider.dart';
import 'package:appimotion_plus/ui/views/star_trip/trip_transport_finish.dart';
import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';
import 'package:appimotion_plus/ui/widgets/custom_textfiel_info.dart';
import 'package:appimotion_plus/ui/widgets/dialogs/custom_dialogs.dart';
import 'package:appimotion_plus/ui/widgets/dialogs/custom_progress_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../controllers/preferences/user_data_prefs.dart';

import '../../../models/maps/google_routes_model.dart';
import '../../../utils/helpers/hours_centralizations.dart';
import '../../../utils/responsive.dart';
import '../../widgets/custom_icon_button_img.dart';
import 'package:appimotion_plus/ui/providers/providers.dart';
import 'package:appimotion_plus/config/l10n/app_localizations.dart';
import 'package:url_launcher/url_launcher.dart';
import 'dart:math';
import 'package:google_maps_utils/google_maps_utils.dart';
import 'package:geolocator/geolocator.dart';

/// Clase `OnGoingTripPassenger`.
///
/// Este widget representa la vista de un viaje en curso para un pasajero.
///
/// ### Características:
/// - Muestra información del viaje, como el destino, tiempo estimado de llegada y distancia.
/// - Incluye un mapa interactivo con marcadores y rutas.
/// - Permite al pasajero confirmar que está con el conductor.
/// - Permite finalizar el viaje y registrar los datos de seguimiento.
///
/// ### Parámetros:
/// - **`tripSharedId`**: Identificador del viaje compartido.
/// - **`nameTransport`**: Nombre del transporte.
/// - **`vehicleTypeId`**: Identificador del tipo de vehículo.
/// - **`driverName`**: Nombre del conductor.
/// - **`detailsCarDriver`**: Detalles del vehículo del conductor.
/// - **`phoneNumberDriver`**: Número de teléfono del conductor.
/// - **`direccionOrigen`**: Dirección de origen del viaje.
/// - **`latitudOrigen`**: Latitud del origen.
/// - **`longitudOrigen`**: Longitud del origen.
/// - **`direccionDestino`**: Dirección de destino del viaje.
/// - **`latitudDestino`**: Latitud del destino.
/// - **`longitudDestino`**: Longitud del destino.
///
/// ### Ejemplo de uso:
/// ```dart
/// OnGoingTripPassenger(
///   tripSharedId: "12345",
///   nameTransport: "Toyota Corolla",
///   vehicleTypeId: "1",
///   driverName: "Juan Pérez",
///   detailsCarDriver: "Placa ABC123",
///   phoneNumberDriver: "+1234567890",
///   direccionOrigen: "Calle 123",
///   latitudOrigen: 4.12345,
///   longitudOrigen: -74.12345,
///   direccionDestino: "Avenida 456",
///   latitudDestino: 4.54321,
///   longitudDestino: -74.54321,
/// )
/// ```
class OnGoingTripPassenger extends ConsumerStatefulWidget {
  /// Identificador del viaje compartido.
  final String tripSharedId;

  /// Nombre del transporte.
  final String nameTransport;

  /// Identificador del tipo de vehículo.
  final String vehicleTypeId;

  /// Nombre del conductor.
  final String driverName;

  /// Detalles del vehículo del conductor.
  final String detailsCarDriver;

  /// Número de teléfono del conductor.
  final String phoneNumberDriver;

  /// Dirección de origen del viaje.
  final String direccionOrigen;

  /// Latitud del origen.
  final double latitudOrigen;

  /// Longitud del origen.
  final double longitudOrigen;

  /// Dirección de destino del viaje.
  final String direccionDestino;

  /// Latitud del destino.
  final double latitudDestino;

  /// Longitud del destino.
  final double longitudDestino;

  /// Constructor de la clase `OnGoingTripPassenger`.
  const OnGoingTripPassenger({
    super.key,
    required this.tripSharedId,
    required this.nameTransport,
    required this.vehicleTypeId,
    required this.driverName,
    required this.detailsCarDriver,
    required this.phoneNumberDriver,
    required this.direccionOrigen,
    required this.latitudOrigen,
    required this.longitudOrigen,
    required this.direccionDestino,
    required this.latitudDestino,
    required this.longitudDestino,
  });

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _OnGoingTripPassenger();
}

class _OnGoingTripPassenger extends ConsumerState<OnGoingTripPassenger>
    with TickerProviderStateMixin {
  final userDataPrefs = UserDataPrefs();
  late Steps directionModel;
  final travelDataPrefs = TravelDataPrefs();
  TextEditingController controller = TextEditingController();
  //String? tripId;
  bool showEndTripButton = false;
  List<TravelsDriftData> travelList = [];
  late RegularTripController _tripsController;
  late TravelService travelService;
  double kilometers = 0;
  String tripId = '';
  double? currentLatitude;
  double? currentLongitude;
  GetUserModel? getUser;
  String? token;
  late final RegisterUserController _registerEntraId;
  late CustomProgressDialog _progressDialog;
  @override
  void initState() {
    super.initState();
    _tripsController = ref.read(regularTripControllerProvider);
    _initializePrefs();
  }

  Future<void> _initializePrefs() async {
    currentLatitude = await travelDataPrefs.getCurrentLocationLat();
    currentLongitude = await travelDataPrefs.getCurrentLocationLong();
    token = await userDataPrefs.getUserToken();
    getUser = await _registerEntraId.getUserInfoController();
  }

  @override
  Widget build(BuildContext context) {
    final locationsProvider = ref.watch(locationProvider.notifier);
    final navigationController = ref.watch(passengerNavigationProvider);
    travelService = ref.watch(travelLocalServiceProvider);
    controller = TextEditingController(text: widget.direccionDestino);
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
      body: Stack(children: [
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
              polylines: Set<Polyline>.of(navigationController.polyline.values),
              onMapCreated: (GoogleMapController controller) async {
                if (!ref
                    .read(passengerNavigationProvider.notifier)
                    .googleMapsController
                    .isCompleted) {
                  ref
                      .read(passengerNavigationProvider.notifier)
                      .googleMapsController
                      .complete(controller);
                }
                ref
                    .read(passengerNavigationProvider.notifier)
                    .navigateToDestination(controller, this, ref);
              },
            ),
          ],
        )),
        Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Material(
                elevation: 1.8,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(22.0),
                  topRight: Radius.circular(22.0),
                ),
                child: Container(
                    height: 220,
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
                    child: SingleChildScrollView(
                        child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        BottomSheetCarousel(
                          tripSharedId: widget.tripSharedId,
                          driverName: widget.driverName,
                          phoneDriver: widget.phoneNumberDriver,
                          carDetails: widget.detailsCarDriver,
                        ),
                        const SizedBox(height: 10),
                        //boton estoy con el conductor
                        Visibility(
                          visible: !showEndTripButton,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: SizedBox(
                              width: double.infinity,
                              child: OutlinedButton(
                                onPressed: showMyDialog,
                                child: CustomText(
                                  text:
                                      AppLocalizations.of(context)!.withDriver,
                                  fontSize: (1.8),
                                  textColor: const Color(0xFF003087),
                                ),
                              ),
                            ),
                          ),
                        ),
                        //boton finalizar viaje pasajero
                        Visibility(
                          visible: showEndTripButton,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: SizedBox(
                              width: double.infinity,
                              child: FilledButton(
                                onPressed: () async {
                                  ref
                                      .read(
                                          passengerNavigationProvider.notifier)
                                      .stopNavigation();

                                  List<DataTracking> transformedData =
                                      await transformData();

                                  final tripIndicator =
                                      await _tripsController.endTripController(
                                    endTrip: EndTrip(
                                      tripId: tripId,
                                      tripSharedId: widget.tripSharedId,
                                      type: 4,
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
                                        vehicle: widget.nameTransport,
                                      ),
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
                                  fontSize: (1.8),
                                  textColor: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    )))))
      ]),
    );
  }

  void showMyDialog() async {
    final CustomDialogs dialogs = CustomDialogs(context: context);
    final value = await showDialog<String?>(
      context: context,
      builder: (BuildContext context) {
        return MyDialog(
          onYesPressed: () async {
            return await startTripPassenger(context); // Retorna el valor
          },
          driverName: widget.driverName,
        );
      },
    );

    // Manejo del valor retornado
    if (value != null) {
      currentLatitude = await travelDataPrefs.getCurrentLocationLat();
      currentLongitude = await travelDataPrefs.getCurrentLocationLong();
      setState(() {
        showEndTripButton = true;
        tripId = value;
      });
    } else {
      // Aquí se muestra el Dialogs.errorAlert si el valor es null
      dialogs.errorAlert(
        title: AppLocalizations.of(context)!.youcannotendyouride,
        description: AppLocalizations.of(context)!.rememberselectdriver,
        passenger: true,
        getUser: getUser,
      );
    }
  }

  Future<String?> startTripPassenger(BuildContext context) async {
    String timeZone = await FlutterTimezone.getLocalTimezone();
    final value = await _tripsController.startTripController(
      tripSharedId: widget.tripSharedId,
      tripDuration: 21,
      timeZone: timeZone,
      dateTimeEnd: HoursCentralization.adjustDateFromNow(21),
      vehicleTypeId: widget.vehicleTypeId,
      tripType: 4,
      direccionOrigen: widget.direccionOrigen,
      latitudOrigen: widget.latitudOrigen,
      longitudOrigen: widget.longitudOrigen,
      direccionDestino: widget.direccionDestino,
      latitudDestino: widget.latitudDestino,
      longitudDestino: widget.longitudDestino,
    );

    return value;
  }

  Future<void> getDataTravel() async {
    travelList = await travelService.getTravelData();
  }

  Future<Position> getCurrentLocation() async {
    final locationProviderState = ref.read(locationProvider.notifier).state;
    return await locationProviderState.getMyCurrentLocation();
  }

  Future<List<DataTracking>> transformData() async {
    _progressDialog.show();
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
      _progressDialog.dissmiss();
    }
  }
}

class MyDialog extends StatelessWidget {
  final Future<String?> Function()? onYesPressed;
  final String driverName;

  const MyDialog({super.key, this.onYesPressed, required this.driverName});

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
                            text: AppLocalizations.of(context)!.youareinvehicle,
                            style: GoogleFonts.nunito(
                              fontWeight: FontWeight.w600,
                              textStyle:
                                  Theme.of(context).textTheme.headlineMedium,
                              fontSize: responsive.hp(2.6),
                              color: const Color.fromARGB(255, 0, 48, 135),
                            ),
                          ),
                          TextSpan(
                            text: '$driverName?',
                            style: GoogleFonts.nunito(
                              fontWeight: FontWeight.w600,
                              textStyle:
                                  Theme.of(context).textTheme.headlineMedium,
                              fontSize: responsive.hp(2.6),
                              color: const Color.fromARGB(255, 35, 167, 255),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(
                      height: 60,
                    ),
                  ],
                ),
              ),
            ),
            Positioned(
              left: responsive.wp(8.5),
              bottom: responsive.wp(-2),
              child: Row(
                children: [
                  Column(
                    children: [
                      const CustomText(
                        isBold: true,
                        text: 'No',
                        fontSize: 1.5,
                        textColor: Color.fromARGB(255, 148, 150, 149),
                        textAlign: TextAlign.center,
                      ),
                      CustomIconButtonImg(
                        size: responsive.wp(20),
                        onPressed: () {
                          Navigator.of(context).pop(null); // Retorna null
                        },
                        svgPath: 'assets/icons/Solid_cancel_55.svg',
                      ),
                    ],
                  ),
                  const SizedBox(width: 50),
                  Column(
                    children: [
                      CustomText(
                        isBold: true,
                        text: AppLocalizations.of(context)!.yes,
                        fontSize: 1.5,
                        textColor: const Color.fromARGB(255, 148, 150, 149),
                        textAlign: TextAlign.center,
                      ),
                      CustomIconButtonImg(
                        size: responsive.wp(20),
                        onPressed: () async {
                          if (onYesPressed != null) {
                            var result =
                                await onYesPressed!(); // Llama a la función
                            Navigator.of(context)
                                .pop(result); // Retorna el resultado
                          }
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

class BottomSheetCarousel extends StatefulWidget {
  final String driverName;
  final String phoneDriver;
  final String carDetails;
  final String tripSharedId;

  const BottomSheetCarousel({
    Key? key,
    required this.driverName,
    required this.phoneDriver,
    required this.carDetails,
    required this.tripSharedId,
  }) : super(key: key);

  @override
  BottomSheetCarouselState createState() => BottomSheetCarouselState();
}

class BottomSheetCarouselState extends State<BottomSheetCarousel> {
  @override
  Widget build(BuildContext context) {
    final Responsive responsive = Responsive.fromContext(context);
    return Stack(
      children: [
        Card(
          shape: RoundedRectangleBorder(
            side: const BorderSide(
                color: Color.fromARGB(255, 35, 167, 255), width: 2),
            borderRadius: BorderRadius.circular(45),
          ),
          elevation: 6,
          child: Container(
            width: responsive.wp(80),
            height: responsive.hp(13),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(
                  color: const Color.fromARGB(255, 35, 167, 255), width: 1),
              borderRadius: BorderRadius.circular(45),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(
                  height: 15,
                ),
                CustomText(text: widget.driverName, fontSize: 1.9),
                CustomText(
                  text: widget.carDetails,
                  fontSize: 1.9,
                  textColor: const Color.fromARGB(255, 35, 167, 255),
                ),
              ],
            ),
          ),
        ),
        Positioned(
          right: responsive.wp(8.5),
          bottom:
              responsive.wp(-0.1), // Ajusta la posición vertical de los botones
          child: Row(
            children: [
              Column(
                children: [
                  //bonton chat whatsapp
                  CustomIconButtonImg(
                    size: responsive.wp(10),
                    onPressed: () {
                      openWhatsAppChat(widget.phoneDriver);
                    },
                    svgPath: 'assets/icons/Solid_chat_40.svg',
                  ),
                ],
              ),
              const SizedBox(width: 10),
              Column(
                children: [
                  //boton llamar
                  CustomIconButtonImg(
                    size: responsive.wp(10),
                    onPressed: () {
                      makePhoneCall(widget.phoneDriver);
                    },
                    svgPath: 'assets/icons/Solid_call_40.svg',
                  ),
                ],
              )
            ],
          ),
        )
      ],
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
