import 'package:appimotion_plus/controllers/routes/trip_shared_controller.dart';
import 'package:appimotion_plus/models/trips/tripshared_users_applicants_model.dart';
import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';
import 'package:appimotion_plus/utils/responsive.dart';
import 'package:flutter/material.dart';
import 'package:appimotion_plus/config/l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../shared_vehicle/widgets/custom_cardwith_buttons.dart';

/// Clase `MyRequests`.
///
/// Este widget muestra una lista de solicitudes de viajes compartidos realizadas por el usuario.
/// Permite visualizar las solicitudes activas y filtrar las solicitudes aceptadas o rechazadas.
///
/// ### Características:
/// - Recupera las solicitudes de viajes compartidos desde un controlador.
/// - Muestra las solicitudes activas en una lista.
/// - Permite filtrar solicitudes aceptadas y rechazadas.
/// - Integra un diseño responsivo para adaptarse a diferentes tamaños de pantalla.
///
/// ### Métodos principales:
/// - **`initState`**: Inicializa el controlador y recupera las solicitudes.
/// - **`_getMyRequest`**: Recupera las solicitudes de viajes compartidos desde el controlador.
/// - **`build`**: Construye la interfaz de usuario con una lista de solicitudes.
///
/// ### Parámetros:
/// - Este widget no recibe parámetros adicionales.
class MyRequests extends ConsumerStatefulWidget {
  /// Constructor de la clase `MyRequests`.
  const MyRequests({Key? key}) : super(key: key);

  @override
  ConsumerState<MyRequests> createState() => _MyRequestsState();
}

class _MyRequestsState extends ConsumerState<MyRequests> {
  /// Controlador para manejar las solicitudes de viajes compartidos.
  late final SharedTripController _tripController;

  /// Lista de solicitudes de viajes compartidos.
  List<TripsharedUsersApplicants> data = [];

  @override
  void initState() {
    super.initState();
    _tripController = ref.read(sharedTripControllerProvider);
    _getMyRequest();
  }

  /// Recupera las solicitudes de viajes compartidos desde el controlador.
  Future<void> _getMyRequest() async {
    final List<TripsharedUsersApplicants> response =
        await _tripController.getTripSharedUsersApplicantsController();
    setState(() {
      data = response;
    });
  }

  @override
  Widget build(BuildContext context) {
    final Responsive responsive = Responsive.fromContext(context);
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.only(top: 50),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  onPressed: () {
                    Navigator.of(context).pop(true);
                  },
                  icon: const Icon(
                    Icons.arrow_back,
                    color: Color(0xFF003087),
                  ),
                ),
                CustomText(
                  text: AppLocalizations.of(context)!.myrequests,
                  fontSize: 2.7,
                  isBold: true,
                  textColor: const Color(0xFF003087),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(width: 48),
              ],
            ),
          ),
          Flexible(
            child: ListView.builder(
              itemCount: data.length,
              itemBuilder: (BuildContext context, int index) {
                final userTrip = data[index];
                return Visibility(
                    visible: userTrip.state != "Cancelada",
                    child: CustomCardWithButtons(
                      width: responsive.wp(90),
                      height: responsive.hp(26.5),
                      iconLending: true,
                      mainTitle: userTrip.userName,
                      subtitle: AppLocalizations.of(context)!.route,
                      addres:
                          "Desde: ${userTrip.currentAddress}\nHasta: ${userTrip.finalAddress}",
                      userId: userTrip.userId,
                      tripSharedId: userTrip.tripSharedId,
                      state: userTrip.state,
                    ));
              },
            ),
          ),
        ],
      ),
    );
  }
}

class MyRequestBody extends StatelessWidget {
  const MyRequestBody({
    super.key,
    required this.data,
  });

  final List<TripsharedUsersApplicants> data;

  @override
  Widget build(BuildContext context) {
    final Responsive responsive = Responsive.fromContext(context);
    return Column(
      children: [
        Row(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Align(
              alignment: Alignment.center,
              child: TextButton(
                onPressed: () {},
                child: CustomText(
                  text: '${AppLocalizations.of(context)!.accepted}(0)',
                  fontSize: responsive.hp(0.25),
                  textColor: const Color.fromARGB(255, 57, 56, 56),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
            SizedBox(
              height: responsive.hp(3),
              child: Align(
                alignment: Alignment.center,
                child: CustomText(
                  text: '|',
                  fontSize: responsive.hp(0.25),
                  textColor: const Color.fromARGB(255, 57, 56, 56),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
            Align(
              alignment: Alignment.center,
              child: TextButton(
                onPressed: () {},
                child: CustomText(
                  text: '${AppLocalizations.of(context)!.rejected}(0)',
                  fontSize: responsive.hp(0.25),
                  textColor: const Color.fromARGB(255, 57, 56, 56),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ],
        ),
        Flexible(
          child: ListView.builder(
            itemCount: data.length,
            itemBuilder: (BuildContext context, int index) {
              final userTrip = data[index];
              return CustomCardWithButtons(
                width: responsive.wp(70),
                height: responsive.hp(26.5),
                iconLending: true,
                mainTitle: userTrip.userName,
                subtitle: AppLocalizations.of(context)!.meetingpoint,
                addres: userTrip.meetingPoint.adress,
                userId: userTrip.userId,
                tripSharedId: userTrip.tripSharedId,
              );
            },
          ),
        ),
      ],
    );
  }
}
