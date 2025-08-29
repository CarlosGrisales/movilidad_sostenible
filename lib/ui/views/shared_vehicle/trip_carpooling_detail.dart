import 'package:appimotion_plus/controllers/employees/user_controller.dart';
import 'package:appimotion_plus/controllers/preferences/user_data_prefs.dart';
import 'package:appimotion_plus/controllers/routes/trip_shared_controller.dart';
import 'package:appimotion_plus/models/manegement/get_user_model.dart';
import 'package:appimotion_plus/models/super_admin/zone_model.dart';
import 'package:appimotion_plus/models/trips/routes_model.dart';
import 'package:appimotion_plus/models/trips/trip_zone_model.dart';
import 'package:appimotion_plus/ui/views/star_trip/navigation_bar_view.dart';
import 'package:appimotion_plus/ui/views/shared_vehicle/widgets/custom_expandable_card.dart';
import 'package:appimotion_plus/ui/widgets/custom_card_carpooling_list.dart';
import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';
import 'package:appimotion_plus/ui/widgets/full_screen_loader.dart';
import 'package:appimotion_plus/utils/helpers/geocoding_google.dart';
import 'package:appimotion_plus/utils/responsive.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:appimotion_plus/config/l10n/app_localizations.dart';

/// Clase `TripCarpoolingDetail`.
///
/// Este widget muestra los detalles de un viaje compartido y permite al usuario publicarlo o cancelarlo.
///
/// ### Características:
/// - Muestra información detallada del viaje, como duración, puntos, dirección de inicio y fin, modelo del vehículo, y datos ambientales.
/// - Permite al usuario publicar el viaje compartido.
/// - Incluye un botón para cancelar el viaje.
/// - Integra un carrusel en la parte inferior para mostrar contenido adicional.
///
/// ### Parámetros:
/// - **`routeInfo`**: Información de la ruta, incluyendo distancia, combustible y emisiones.
/// - **`vehicleModel`**: Modelo del vehículo.
/// - **`tripDuration`**: Duración del viaje en minutos.
/// - **`points`**: Puntos asociados al viaje.
/// - **`starTrip`**: Hora de inicio del viaje.
/// - **`endTrip`**: Hora de finalización del viaje.
/// - **`starTripFormtTime`**: Hora de inicio formateada.
/// - **`endTripFormtTime`**: Hora de finalización formateada.
/// - **`vehicleId`**: Identificador del vehículo.
/// - **`direccionOrigen`**: Dirección de origen del viaje.
/// - **`latitudOrigen`**: Latitud del origen.
/// - **`longitudOrigen`**: Longitud del origen.
/// - **`direccionDestino`**: Dirección de destino del viaje.
/// - **`latitudDestino`**: Latitud del destino.
/// - **`longitudDestino`**: Longitud del destino.
/// - **`slot`**: Número de espacios disponibles en el vehículo.
/// - **`scheduleDates`**: Lista de fechas programadas para el viaje.
///
/// ### Ejemplo de uso:
/// ```dart
/// TripCarpoolingDetail(
///   routeInfo: routeData,
///   vehicleModel: "Toyota Corolla",
///   tripDuration: 45,
///   points: "10",
///   starTrip: "08:00 AM",
///   endTrip: "08:45 AM",
///   starTripFormtTime: "08:00 AM",
///   endTripFormtTime: "08:45 AM",
///   vehicleId: "12345",
///   direccionOrigen: "Calle 123",
///   latitudOrigen: 4.12345,
///   longitudOrigen: -74.12345,
///   direccionDestino: "Avenida 456",
///   latitudDestino: 4.54321,
///   longitudDestino: -74.54321,
///   slot: 3,
///   scheduleDates: [DateTime.now()],
/// )
/// ```

class TripCarpoolingDetail extends ConsumerStatefulWidget {
  final Routes? routeInfo;
  final String vehicleModel;
  final int tripDuration;
  final String points;
  final String starTrip;
  final String endTrip;
  final String starTripFormtTime;
  final String endTripFormtTime;
  final String vehicleId;
  final String direccionOrigen;
  final double latitudOrigen;
  final double longitudOrigen;
  final String direccionDestino;
  final double latitudDestino;
  final double longitudDestino;
  final int slot;
  final List<DateTime> scheduleDates;
  const TripCarpoolingDetail(
      {super.key,
      required this.routeInfo,
      required this.vehicleModel,
      required this.tripDuration,
      required this.points,
      required this.starTrip,
      required this.endTrip,
      required this.starTripFormtTime,
      required this.endTripFormtTime,
      required this.vehicleId,
      required this.longitudOrigen,
      required this.latitudOrigen,
      required this.latitudDestino,
      required this.longitudDestino,
      required this.direccionDestino,
      required this.direccionOrigen,
      required this.slot,
      required this.scheduleDates});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _TripCarpoolingDetailState();
}

class _TripCarpoolingDetailState extends ConsumerState<TripCarpoolingDetail> {
  late SharedTripController _tripSharedController;
  late final Geocoding _geocodingHelper;
  late final RegisterUserController _registerEntraId;
  late GetUserModel? getUser;
  late List<String?> zoneId;
  late List<String?> zoneName;
  TripZone? initialZone;
  TripZone? finalZone;
  bool isLoading = true;

  @override
  void initState() {
    _geocodingHelper = ref.read(geocodinProvider);
    _registerEntraId = ref.read(registerUserControllerProvider);
    _tripSharedController = ref.read(sharedTripControllerProvider);
    super.initState();
    _initializeData();
  }

  Future<void> _initializeData() async {
    getUser = await _registerEntraId.getUserInfoController();
    final zoneId = await UserDataPrefs().getZoneId();
    final zoneName = await UserDataPrefs().getZoneName();

    if (zoneId.isNotEmpty && zoneName.isNotEmpty) {
      initialZone = TripZone(
        zoneId: zoneId[0] ?? '',
        country: zoneName[0] ?? '',
        countryState: CountryState(
          stateId: zoneId[1] ?? '',
          state: zoneName[1] ?? '',
          city: City(cityId: zoneId[2] ?? '', cityName: zoneName[2] ?? ''),
        ),
      );
    }
    finalZone = await _geocodingHelper.getZoneForDestination(
      LatLng(widget.latitudDestino, widget.longitudDestino),
    );
    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final Responsive responsive = Responsive.fromContext(context);
    return Scaffold(
      appBar: AppBar(
        foregroundColor: const Color(0xFF003087),
        title: CustomText(
          textAlign: TextAlign.center,
          isBold: false,
          text: AppLocalizations.of(context)!.tripDetails,
          fontSize: 2.5,
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.of(context).pop(false);
          },
        ),
      ),
      body: isLoading
          ? const Center(child: FullScreenLoader())
          : Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                  SizedBox(height: responsive.hp(10)),
                  //contenedor con detalles del viaje compartido
                  ListView(
                    shrinkWrap: true,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: ExpandableCard(
                          tripDuration: widget.tripDuration.toString(),
                          startAdrees: widget.direccionOrigen,
                          endTAdrees: widget.direccionDestino,
                          vehicle: widget.vehicleModel,
                          starTrip: widget.starTrip,
                          endTrip: widget.endTrip,
                          point: widget.points,
                          distanc: widget.routeInfo!.data.distanceKilometersStr,
                          oil: widget.routeInfo!.data.fuelStr,
                          nox: widget.routeInfo!.data.noxStr,
                          pm2: widget.routeInfo!.data.pM25Str,
                          co2: widget.routeInfo!.data.c02Str,
                        ),
                      )
                    ],
                  ),
                  SizedBox(height: responsive.hp(1)),

                  // Botón para publicar el viaje
                  GestureDetector(
                    onTap: () async {
                      //final duration = widget.routeInfo!.data.durationMinutes;
                      final response = await _tripSharedController
                          .registerTripSharedController(
                              vehicleId: widget.vehicleId,
                              kilometres:
                                  widget.routeInfo!.data.distanceKilometers,
                              tripDuration: widget.tripDuration,
                              currentLatitude: widget.latitudOrigen,
                              currentLongitude: widget.longitudOrigen,
                              currentAddress: widget.direccionOrigen,
                              finalLatitude: widget.latitudDestino,
                              finalLongitude: widget.longitudDestino,
                              finalAddress: widget.direccionDestino,
                              initialZone: initialZone!,
                              finalZone: finalZone!,
                              spaceAvailable: widget.slot,
                              scheduleDate: widget.scheduleDates);
                      if (response) {
                        await Navigator.pushNamed(
                          context,
                          NavigationBarView.routeName,
                          arguments: getUser,
                        );
                      }
                    },
                    child: Container(
                      alignment: Alignment.center,
                      width: responsive.wp(78),
                      height: responsive.hp(6),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(30),
                        border: Border.all(color: const Color(0xFF003087)),
                      ),
                      child: CustomText(
                        textColor: Colors.blue,
                        textAlign: TextAlign.center,
                        isBold: true,
                        text: AppLocalizations.of(context)!.publishButton,
                        fontSize: responsive.hp(0.25),
                      ),
                    ),
                  ),
                  SizedBox(height: responsive.hp(3)),
                  // Botón para cancelar el viaje
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Container(
                      alignment: Alignment.center,
                      width: responsive.wp(78),
                      height: responsive.hp(6),
                      decoration: BoxDecoration(
                        color: const Color(0xFF003087),
                        borderRadius: BorderRadius.circular(30),
                        border: Border.all(color: Colors.white),
                      ),
                      child: CustomText(
                        textColor: Colors.white,
                        textAlign: TextAlign.center,
                        isBold: true,
                        text: AppLocalizations.of(context)!.cancel,
                        fontSize: responsive.hp(0.25),
                      ),
                    ),
                  ),
                  SizedBox(height: responsive.hp(2)),
                ]),
    );
  }
}

class BottomSheetCarousel extends StatefulWidget {
  const BottomSheetCarousel({super.key});

  @override
  BottomSheetCarouselState createState() => BottomSheetCarouselState();
}

class BottomSheetCarouselState extends State<BottomSheetCarousel> {
  final PageController _pageController = PageController(viewportFraction: 1);

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      decoration: const BoxDecoration(
        color: Color.fromARGB(255, 255, 255, 255),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(30.0),
          topRight: Radius.circular(30.0),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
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
                    itemCount: 5,
                    itemBuilder: (context, index) {
                      return CustomCarCarpoolingList(
                        onPressedPri: () {},
                        onPressedSec: () {},
                        opcionBotton: false,
                        width: 400,
                        height: 120,
                        header: Container(
                          width: double.infinity,
                          margin: const EdgeInsets.only(left: 5),
                          child: const Padding(
                            padding: EdgeInsets.all(8.0),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Icon(
                                  Icons.circle,
                                  color: Colors.grey,
                                  size: 60,
                                ),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      CustomText(
                                        text: "Ana Hernadez",
                                        isBold: true,
                                        fontSize: 2.6,
                                        textAlign: TextAlign.left,
                                      ),
                                      CustomText(
                                        text: "Centro Comercial Fanta Fe",
                                        fontSize: 1.6,
                                        textAlign: TextAlign.start,
                                      ),
                                      CustomText(
                                        text: "17 min",
                                        fontSize: 1.4,
                                        textAlign: TextAlign.start,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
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
