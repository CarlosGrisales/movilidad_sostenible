import 'package:appimotion_plus/config/l10n/app_localizations.dart';
import 'package:appimotion_plus/ui/views/business_route/ongoing_trip_company_bus.dart';
import 'package:appimotion_plus/ui/widgets/dialogs/custom_dialogs.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart' show SvgPicture;

import 'package:appimotion_plus/controllers/preferences/user_data_prefs.dart';
import 'package:appimotion_plus/controllers/routes/trip_business_controller.dart';
import 'package:appimotion_plus/models/routes/bussines_route.dart';
import 'package:appimotion_plus/ui/views/business_route/widgets/custom_body_card_reservation_details.dart';
import 'package:appimotion_plus/ui/views/business_route/widgets/custom_card_reservation_details.dart';
import 'package:appimotion_plus/ui/views/business_route/widgets/custom_details_card_reservation_details.dart';
import 'package:appimotion_plus/ui/widgets/custom_icon_button_img.dart';
import 'package:appimotion_plus/ui/providers/navigation/bus_navigation_provider.dart';
import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';
import 'package:appimotion_plus/ui/widgets/plance_list_tile_generic.dart';
import 'package:appimotion_plus/utils/helpers/hours_centralizations.dart';

/// Clase `ReservationsDetails`.
///
/// Este widget representa la vista de detalles de reservas empresariales.
/// Es útil para mostrar una lista de reservas activas, con opciones para iniciar un viaje o cancelar una reserva.
///
/// ### Características:
/// - Muestra una lista de reservas empresariales con detalles.
/// - Permite iniciar un viaje empresarial desde una reserva.
/// - Incluye la opción de cancelar una reserva.
/// - Utiliza un diseño limpio y estilizado con tarjetas personalizadas.
///
/// ### Métodos principales:
/// - **`loadReservations`**: Carga las reservas del usuario desde el controlador.
/// - **`resetWidget`**: Restablece el estado del widget y recarga las reservas.
/// - **`_cancelReservation`**: Cancela una reserva específica.
///
/// ### Parámetros:
/// - Este widget no recibe parámetros externos.
class ReservationsDetails extends ConsumerStatefulWidget {
  const ReservationsDetails({
    super.key,
  });

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _ReservationsDetailsState();
}

class _ReservationsDetailsState extends ConsumerState<ReservationsDetails> {
  /// Controlador de viajes empresariales.
  late final BussinesTripController _businessController;

  /// Lista de reservas empresariales.
  List<BusinessRoute> reserves = [];

  /// Lista de tarjetas personalizadas para mostrar las reservas.
  List<CustomCardReservationDetails> customCards2 = [];

  /// Preferencias del usuario.
  final userDataPrefs = UserDataPrefs();

  /// Diálogos personalizados.
  late final CustomDialogs dialogs;

  @override
  void initState() {
    super.initState();
    _businessController = ref.read(businnesTripControllerProvider);
    dialogs = CustomDialogs(context: context);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      loadReservations();
    });
  }

  /// Restablece el estado del widget y recarga las reservas.
  void resetWidget() {
    setState(() {
      reserves.clear();
      customCards2.clear();
      loadReservations();
    });
  }

  /// Carga las reservas del usuario desde el controlador.
  Future<void> loadReservations() async {
    final reservations =
        await _businessController.getReservationOfUserController();
    if (reservations.isEmpty) return;
    reserves.addAll(reservations);
    for (var reserve in reserves) {
      List<LocationsPointsStopsRoute> dataList = [];
      List<RelevantLocation> pointsLocations = [];
      List<String> timeForTravel = [];

      if (reserve.locationsPointsStopsRoutes.isNotEmpty) {
        dataList.addAll(reserve.locationsPointsStopsRoutes);
      }

      pointsLocations.add(reserve.locationOrigin);
      pointsLocations.add(reserve.locationDestination);
      timeForTravel.add(reserve.startTime);
      timeForTravel.add(reserve.endTime);

      customCards2.add(CustomCardReservationDetails(
        resetView: () => resetWidget(),
        //boton check
        onPress: () async {
          bool canStart = reserve.canStart; //reserve.canStart;
          if (canStart) {
            ref.watch(busNavigationProvider.notifier).setDestination(
                reserve.locationOrigin!,
                reserve.locationDestination!,
                reserve.tracedRoute,
                reserve.locationsPointsStopsRoutes,
                ref);
            await Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => OngoingTripViewBusinessRoute(
                  reservationId: reserve.id,
                  nameRoute: reserve.name,
                  tripDuration: int.parse(reserve.durationMinutes),
                  vehicleTypeId: '65fa4db0756bc1dc6efea494',
                  vehiclePoints: reserve.businessPoint.toDouble(),
                  direccionOrigen: reserve.locationOrigin!.address,
                  latitudOrigen: reserve.locationOrigin!.latitude,
                  longitudOrigen: reserve.locationOrigin!.longitude,
                  direccionDestino: reserve.locationDestination!.address,
                  latitudDestino: reserve.locationDestination!.latitude,
                  longitudDestino: reserve.locationDestination!.longitude,
                ),
              ),
            );
          } else {
            dialogs.errorAlert(
              title: "¡Ups!",
              description: AppLocalizations.of(context)!
                  .pending_trips_view_error_start_trip_text,
            );
          }
        },
        reserveid: reserve.id,
        endDate: reserve.endTime,
        header: Padding(
          padding: const EdgeInsets.all(8.0),
          child: PlanceListTileGeneric(
            mainText: AppLocalizations.of(context)!
                .reservations_business_route_details_title_text,
            sizeTitle: 2,
            leadingIcon: SizedBox(
              width: 20,
              height: 20,
              child: SvgPicture.asset(
                "assets/icons/bussinesRoute.svg",
                color: const Color(0xFF003087),
                fit: BoxFit.fill,
              ),
            ),
            trailingIcon: CustomIconButtonImg(
              onPressed: () {},
              svgPath: 'assets/icons/Go_small.svg',
              iconColor: const Color.fromARGB(255, 254, 133, 78),
              size: 45,
            ),
          ),
        ),
        body: Custom_body_card_reservation_details(
          routeName: reserve.name,
          date: HoursCentralization.formatDateInDay(reserve.startTime,
              deviceLanguage: AppLocalizations.of(context)!.localeName),
          hora: HoursCentralization.transformDateAndHourToHourLocalTime(
              reserve.startTime),
        ),
        details: CustomDetailsCardReservationDetails(
          points: reserve.businessPoint.toString(),
          dataList: dataList,
          pointsLocation: pointsLocations,
          timeForTravel: timeForTravel,
        ),
        detailsSize: dataList.length,
        locationsPointsStopsRoutes: dataList,
        locationOrigin: reserve.locationOrigin,
        locationDestination: reserve.locationDestination,
        onDelete: () {
          _cancelReservation(reserve.id);
        },
      ));
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: reserves.isEmpty
                ? Center(
                    child: CustomText(
                      text: AppLocalizations.of(context)!
                          .therearenoreservationsavailable,
                      fontSize: 1.8,
                      textColor: Colors.blue,
                    ),
                  )
                : ListView(
                    shrinkWrap: true,
                    children: customCards2,
                  ),
          ),
        ],
      ),
    );
  }

  Future<void> _cancelReservation(String reserve) async {
    final success =
        await _businessController.cancelReservationController(reserve);
    if (success) {
      resetWidget();
    }
  }
}
