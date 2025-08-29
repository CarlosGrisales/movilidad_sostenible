import 'package:appimotion_plus/config/routers/app_router.dart';
import 'package:appimotion_plus/controllers/notification/notification_contoller.dart';
import 'package:appimotion_plus/controllers/preferences/user_data_prefs.dart';
import 'package:appimotion_plus/controllers/routes/trip_shared_controller.dart';
import 'package:appimotion_plus/models/notification/pending_carpooling_trips.dart';
import 'package:appimotion_plus/models/trips/validate_user_in_trip.dart';
import 'package:appimotion_plus/ui/providers/navigation/navigation_provider.dart';
import 'package:appimotion_plus/ui/views/menu/widgets/custom_card_pending_trips.dart';
import 'package:appimotion_plus/ui/views/shared_vehicle/on_going_trip_view_shared_vehicle.dart';
import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';
import 'package:appimotion_plus/utils/helpers/hours_centralizations.dart';
import 'package:appimotion_plus/utils/responsive.dart';
import 'package:appimotion_plus/ui/widgets/dialogs/custom_dialogs.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:appimotion_plus/config/l10n/app_localizations.dart';
import 'package:flutter_timezone/flutter_timezone.dart';

/// Clase `PendingTripsView`.
///
/// Este widget muestra una lista de viajes pendientes para el usuario.
/// Permite iniciar o cancelar viajes compartidos desde la interfaz.
///
/// ### Características:
/// - Recupera los viajes pendientes desde un controlador.
/// - Muestra información detallada de cada viaje pendiente.
/// - Permite iniciar un viaje compartido si está habilitado.
/// - Permite cancelar un viaje compartido.
/// - Integra un diseño responsivo para adaptarse a diferentes tamaños de pantalla.
///
/// ### Métodos principales:
/// - **`initState`**: Inicializa los controladores y recupera los viajes pendientes.
/// - **`_getTripPending`**: Recupera la lista de viajes pendientes desde el controlador.
/// - **`build`**: Construye la interfaz de usuario con una lista de tarjetas de viajes pendientes.
///
/// ### Parámetros:
/// - Este widget no recibe parámetros adicionales.
class PendingTripsView extends ConsumerStatefulWidget {
  /// Constructor de la clase `PendingTripsView`.
  const PendingTripsView({
    Key? key,
  }) : super(key: key);

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _PendingTripsView();
}

class _PendingTripsView extends ConsumerState<PendingTripsView> {
  /// Preferencias de datos del usuario.
  final userDataPrefs = UserDataPrefs();

  /// Controlador para manejar los viajes compartidos.
  late final SharedTripController _tripController;

  /// Controlador para manejar las notificaciones.
  late final NotificationsController _notificationController;

  /// Lista de viajes pendientes.
  List<Datum> pendingTrips = [];

  /// Diálogos personalizados para mostrar alertas.
  late final CustomDialogs dialogs;

  /// Navegador personalizado para manejar la navegación.
  late final CustomNavigator customNavigator;

  @override
  void initState() {
    super.initState();
    _tripController = ref.read(sharedTripControllerProvider);
    _notificationController = ref.read(notificationsControllerProvider);
    dialogs = CustomDialogs(context: context);
    customNavigator = CustomNavigator(context);
    _getTripPending();
  }

  Future<void> _getTripPending() async {
    final List<Datum> response =
        await _notificationController.getAllTripsPending(context: context);
    setState(() {
      pendingTrips = response;
    });
  }

  @override
  Widget build(BuildContext context) {
    final Responsive responsive = Responsive.fromContext(context);
    return Scaffold(
      appBar: AppBar(
        foregroundColor: Colors.white,
        backgroundColor: Colors.white,
        shadowColor: Colors.white,
        surfaceTintColor: Colors.white,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(35.0),
            bottomRight: Radius.circular(35.0),
          ),
        ),
        centerTitle: true,
        title: CustomText(
          text: AppLocalizations.of(context)!.pending_trips_view_title_text,
          fontSize: 2.1,
          isBold: true,
        ),
        leading: IconButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          icon: SvgPicture.asset(
            'assets/icons/Arrow_back.svg',
            colorFilter:
                const ColorFilter.mode(Color(0xFF003087), BlendMode.srcIn),
            height: 15,
          ),
        ),
      ),
      body: ListView.builder(
        shrinkWrap: true,
        physics: const AlwaysScrollableScrollPhysics(),
        itemCount: pendingTrips.length,
        itemBuilder: (context, index) {
          final Datum trip = pendingTrips[index];
          return SingleChildScrollView(
            child: Column(
              children: [
                const SizedBox(height: 25),
                CustomCardPendingTrips(
                  width: responsive.wp(90),
                  height: responsive.hp(35),
                  iconLending: true,
                  mainTitle: trip.userName,
                  subtitle: AppLocalizations.of(context)!
                      .pending_trips_view_subtitle_text(
                    trip.currentTripLocation.adress,
                    trip.finalTripLocation.adress,
                  ),
                  address:
                      '${AppLocalizations.of(context)!.pending_trips_view_address_text} ${HoursCentralization.convertTimeTo12Hours(trip.departureTime)}',
                  date:
                      '${AppLocalizations.of(context)!.pending_trips_view_date_text} ${trip.scheduledDate}',
                  //boton de iniciar viaje carro compartido
                  onStart: () async {
                    if (trip.canStart) {
                      String timeZone =
                          await FlutterTimezone.getLocalTimezone();
                      await ref
                          .watch(navigationProvider.notifier)
                          .setDestination(
                            TripLocationLatLong(
                                adress: trip.finalTripLocation.adress,
                                latitude: trip.finalTripLocation.latitude,
                                longitude: trip.finalTripLocation.longitude),
                            "Vehículo a Gasolina",
                          );
                      try {
                        await _tripController.startCarpoolingTripController(
                            tripSharedId: trip.tripSharedId,
                            timeZone: timeZone);
                      } catch (e) {
                        return;
                      }
                      customNavigator
                          .pushReplacement(OngoingTripViewSharedVehicle(
                        tripSharedId: trip.tripSharedId,
                        vehicleId: trip.transportationName,
                        latOrigen: trip.currentTripLocation.latitude,
                        longOrigen: trip.currentTripLocation.longitude,
                      ));
                    } else {
                      dialogs.errorAlert(
                        title: "¡Ups!",
                        description: AppLocalizations.of(context)!
                            .pending_trips_view_error_start_trip_text,
                      );
                    }
                  },
                  //boton cancelar viaje carro compartido.
                  onDelete: () async {
                    await _tripController.cancelCarpoolingTripController(
                        tripSharedId: trip.tripSharedId);
                    await _getTripPending();
                  },
                  key: Key('startButton_${trip.tripSharedId}'),
                  // Agregar un IconButton para eliminar la notificación
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
