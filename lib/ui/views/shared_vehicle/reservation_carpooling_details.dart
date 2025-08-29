import 'package:appimotion_plus/controllers/controllers.dart';
import 'package:appimotion_plus/controllers/notification/notification_contoller.dart';
import 'package:appimotion_plus/controllers/routes/trip_shared_controller.dart';
import 'package:appimotion_plus/models/trips/trip_details.dart';
import 'package:appimotion_plus/ui/views/business_route/widgets/custom_body_card_reservation_details.dart';
import 'package:appimotion_plus/ui/views/business_route/widgets/custom_card_reservation_details.dart';
import 'package:appimotion_plus/ui/views/shared_vehicle/on_going_trip_passenger.dart';
import 'package:appimotion_plus/ui/widgets/custom_icon_button_img.dart';
import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';
import 'package:appimotion_plus/ui/widgets/dialogs/custom_dialogs.dart';
import 'package:appimotion_plus/ui/widgets/full_screen_loader.dart';
import 'package:appimotion_plus/ui/widgets/plance_list_tile_generic.dart';
import 'package:appimotion_plus/utils/helpers/hours_centralizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart' show SvgPicture;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:appimotion_plus/ui/providers/navigation/passenger_navigation_provider.dart';

/// Clase `ReservationCarpoolingDetails`.
///
/// Este widget muestra los detalles de las reservas de viajes compartidos realizadas por el usuario.
///
/// ### Características:
/// - Lista de reservas activas con detalles como conductor, vehículo y ruta.
/// - Permite iniciar un viaje en curso si ya ha comenzado.
/// - Permite cancelar una reserva.
/// - Muestra un indicador de carga mientras se obtienen los datos.
///
/// ### Ejemplo de uso:
/// ```dart
/// ReservationCarpoolingDetails();
/// ```
class ReservationCarpoolingDetails extends ConsumerStatefulWidget {
  /// Constructor de la clase `ReservationCarpoolingDetails`.
  const ReservationCarpoolingDetails({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _ReservationCarpoolingDetailsState();
}

class _ReservationCarpoolingDetailsState
    extends ConsumerState<ReservationCarpoolingDetails> {
  /// Lista de reservas activas.
  List<TripDetails> reserves = [];

  /// Lista de tarjetas personalizadas para mostrar las reservas.
  List<CustomCardReservationDetails> customCards2 = [];

  /// Indicador de carga.
  bool isLoading = true;

  /// Preferencias del usuario.
  final userDataPrefs = UserDataPrefs();

  /// Controlador de viajes compartidos.
  late SharedTripController _tripSharedController;

  /// Controlador de notificaciones.
  late final NotificationsController _notificationController;

  @override
  void initState() {
    super.initState();
    _notificationController = ref.read(notificationsControllerProvider);
    _tripSharedController = ref.read(sharedTripControllerProvider);
    loadReservations();
  }

  void resetWidget() {
    setState(() {
      reserves.clear();
      customCards2.clear();
      isLoading = true;
    });
    loadReservations();
  }

  Future<void> loadReservations() async {
    final CustomDialogs dialogs = CustomDialogs(context: context);
    try {
      var reservations = await _notificationController.getAllTripDetails();
      if (reservations.isNotEmpty) {
        setState(() {
          reserves.addAll(reservations);
          for (var reserve in reserves) {
            CustomCardReservationDetails customCardWidget =
                CustomCardReservationDetails(
              resetView: () => resetWidget(),
              onPress: () {
                if (reserve.tripDetailsStarted) {
                  ref
                      .watch(passengerNavigationProvider.notifier)
                      .setDestination(
                          LatLng(reserve.currentDetailsLocation.latitude,
                              reserve.currentDetailsLocation.longitude),
                          LatLng(
                            reserve.finalDetailsLocation.latitude,
                            reserve.finalDetailsLocation.longitude,
                          ),
                          ref);
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => OnGoingTripPassenger(
                              tripSharedId: reserve.tripDetailsSharedId,
                              nameTransport: reserve.vehicle.typeVehicle,
                              vehicleTypeId: reserve.vehicle.vehicleTypeId,
                              driverName: reserve.userName,
                              detailsCarDriver:
                                  "${reserve.vehicle.brand} ${reserve.vehicle.color} - ${reserve.vehicle.plate}",
                              phoneNumberDriver: reserve.phoneNumber,
                              direccionOrigen:
                                  reserve.currentDetailsLocation.address,
                              latitudOrigen:
                                  reserve.currentDetailsLocation.latitude,
                              longitudOrigen:
                                  reserve.currentDetailsLocation.longitude,
                              direccionDestino:
                                  reserve.finalDetailsLocation.address,
                              latitudDestino:
                                  reserve.finalDetailsLocation.latitude,
                              longitudDestino:
                                  reserve.finalDetailsLocation.longitude)));
                } else {
                  dialogs.errorAlert(
                    title: "¡Ups!",
                    description: AppLocalizations.of(context)!.notyetstarted,
                  );
                }
              },
              onDelete: () async {
                final success = await _tripSharedController
                    .userCancelRequestController(reserve.tripDetailsSharedId);
                if (success) {
                  resetWidget();
                }
              },
              reserveid: reserve.tripDetailsSharedId,
              endDate: "",
              header: PlanceListTileGeneric(
                mainText: reserve.userName,
                sizeTitle: 2,
                leadingIcon: SizedBox(
                  width: 20,
                  height: 20,
                  child: SvgPicture.asset(
                    "assets/icons/carpooling_L.svg",
                    colorFilter: const ColorFilter.mode(
                        Color(0xFF003087), BlendMode.srcIn),
                    fit: BoxFit.fill,
                  ),
                ),
                trailingIcon: CustomIconButtonImg(
                  onPressed: () {
                    //print("Botón presionado");
                  },
                  svgPath: 'assets/icons/Go_small.svg',
                  iconColor: const Color.fromARGB(255, 254, 133, 78),
                  size: 45,
                ),
              ),
              body: Custom_body_card_reservation_details(
                routeName: AppLocalizations.of(context)!
                    .pending_trips_view_subtitle_text(
                        reserve.currentDetailsLocation.address,
                        reserve.finalDetailsLocation.address),
                date: HoursCentralization.getDateOnly(reserve.dateTimeStart),
                hora:
                    HoursCentralization.changeFormatTime(reserve.dateTimeStart),
              ),
              showDetails: false,
            );
            customCards2.add(customCardWidget);
          }
          isLoading = false;
        });
      } else {
        setState(() {
          isLoading = false;
        });
      }
    } catch (e) {
      debugPrint("Error al cargar las reservas: $e");
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: isLoading
                ? const Center(child: FullScreenLoader())
                : reserves.isEmpty
                    ? Center(
                        child: CustomText(
                          text: AppLocalizations.of(context)!
                              .therearenoreservationsavailable,
                          fontSize: 1.8,
                          textColor: Colors.blue,
                        ),
                      )
                    : RefreshIndicator(
                        onRefresh: () async {
                          resetWidget();
                        },
                        child: ListView(
                          shrinkWrap: true,
                          children: customCards2,
                        ),
                      ),
          ),
        ],
      ),
    );
  }
}
