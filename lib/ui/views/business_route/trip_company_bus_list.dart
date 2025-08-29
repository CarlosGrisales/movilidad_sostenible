import 'package:appimotion_plus/controllers/controllers.dart';
import 'package:appimotion_plus/controllers/routes/trip_business_controller.dart';
import 'package:appimotion_plus/ui/providers/navigation/show_business_route_to_passenger_provider.dart';
import 'package:appimotion_plus/ui/views/business_route/show_business_route_to_passenger.dart';
import 'package:appimotion_plus/ui/views/business_route/widgets/custom_body_card_bus_list.dart';
import 'package:appimotion_plus/ui/views/business_route/widgets/custom_card_bus_list.dart';
import 'package:appimotion_plus/ui/views/business_route/widgets/custom_reservation_dialog.dart';
import 'package:appimotion_plus/ui/views/business_route/widgets/custom_route_tracking.dart';
import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';

import 'package:appimotion_plus/ui/widgets/full_screen_loader.dart';
import 'package:appimotion_plus/ui/widgets/plance_list_tile_generic.dart';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart' show SvgPicture;

import '../../../utils/helpers/hours_centralizations.dart';

/// Clase `BusList`.
///
/// Este widget muestra una lista de rutas empresariales disponibles para los usuarios.
/// Permite a los usuarios ver detalles de las rutas, reservarlas o visualizar el mapa interactivo de la ruta.
///
/// ### Características:
/// - Muestra una lista de rutas empresariales con detalles como puntos de parada, horarios y disponibilidad.
/// - Permite reservar una ruta empresarial.
/// - Incluye un botón para visualizar el mapa interactivo de la ruta.
/// - Utiliza un diseño limpio y estilizado con tarjetas personalizadas.
///
/// ### Métodos principales:
/// - **`getListBus`**: Carga las rutas empresariales disponibles desde el controlador.
///
/// ### Parámetros:
/// - Este widget no recibe parámetros externos.
class BusList extends ConsumerStatefulWidget {
  const BusList({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => BusListState();
}

class BusListState extends ConsumerState<BusList> {
  /// Controlador de viajes empresariales.
  late final BussinesTripController _businessController;

  /// Lista de tarjetas personalizadas para mostrar las rutas empresariales.
  List<CustomCardBusList> customCards = [];

  /// Indica si los datos están cargando.
  bool isLoading = true;

  /// Listas auxiliares para los datos de las rutas.
  List<LocationsPointsStopsRoute> dataList = [];
  List<RelevantLocation> pointsLocations = [];
  List<String> timeForTravel = [];

  @override
  void initState() {
    super.initState();
    _businessController = ref.read(businnesTripControllerProvider);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      getListBus();
    });
  }

  void getListBus() async {
    List<BusinessRoute> reserves =
        await _businessController.getReservationOfClientController();

    if (reserves.isNotEmpty) {
      for (var reserve in reserves) {
        // Estas listas ahora son locales al ciclo
        List<LocationsPointsStopsRoute> localDataList = [];
        List<RelevantLocation> localPointsLocations = [];
        List<String> localTimeForTravel = [];

        if (reserve.locationsPointsStopsRoutes.isNotEmpty) {
          localDataList.addAll(reserve.locationsPointsStopsRoutes);
        }

        localPointsLocations.add(reserve.locationOrigin);
        localPointsLocations.add(reserve.locationDestination);
        localTimeForTravel.add(reserve.startTime);
        localTimeForTravel.add(reserve.endTime);

        CustomCardBusList customCardWidget = CustomCardBusList(
          //boton de reservar ruta
          onPressedReserve: () => customDialogReservationDetails(
            context,
            nameRoute: reserve.name,
            timeEnd: HoursCentralization.changeFormatTime(reserve.endTime),
            initialRouteName: localPointsLocations.first.address,
            finishRouteName: localPointsLocations.last.address,
            initialRouteTime:
                HoursCentralization.changeFormatTime(reserve.startTime),
            finishRouteTime:
                HoursCentralization.changeFormatTime(reserve.endTime),
          ),
          //boton de ver ruta
          onPressedShowRoute: () {
            ref
                .watch(showBusinessRouteToPassengerProvider.notifier)
                .setDestination(
                    reserve.locationOrigin,
                    reserve.locationDestination,
                    reserve.tracedRoute,
                    context,
                    reserve.locationsPointsStopsRoutes,
                    ref);
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ShowBusinessRouteToPassenger(
                  route: reserve,
                ),
              ),
            );
          },
          header: PlanceListTileGeneric(
            mainText: reserve.name,
            address: "",
            leadingIcon: Container(
              padding: const EdgeInsets.all(10),
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.blue,
              ),
              child: SvgPicture.asset(
                "assets/icons/bussinesRoute.svg",
                color: Colors.white,
                height: 20,
              ),
            ),
            trailingIcon: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CustomText(
                  text: "+ ${reserve.businessPoint.toString()}",
                  fontSize: 2.0,
                  textColor: Colors.black87,
                  isBold: true,
                ),
                CustomText(
                  text: AppLocalizations.of(context)!.global_points_text,
                  fontSize: 1.3,
                  textColor: Colors.black87,
                ),
              ],
            ),
          ),
          body: Column(
            children: [
              CustomBodyCardBusList(
                typeStation: reserve.locationOrigin.address,
                departureTime:
                    HoursCentralization.changeFormatTime(reserve.startTime),
                carQuota: reserve.spaceAvailable.toString(),
              ),
            ],
          ),
          details: CustomRouteTracking(
            dataList: localDataList,
            pointsLocation: localPointsLocations,
            timeForTravel: localTimeForTravel,
          ),
          detailsSize: localDataList.isEmpty
              ? localPointsLocations.length
              : localDataList.length + localPointsLocations.length,
          reservationId: reserve.id,
        );

        customCards.add(customCardWidget);
      }

      setState(() {
        isLoading = false;
      });
    } else {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: isLoading
          ? const Center(child: FullScreenLoader())
          : ListView(
              padding: EdgeInsets.only(top: MediaQuery.of(context).padding.top),
              children: [
                // Botón de regreso dentro del ListView
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.black),
                      tooltip: AppLocalizations.of(context)!.back,
                      onPressed: () {
                        Navigator.pop(context);
                      },
                    ),
                    const SizedBox(width: 60),
                    // Aquí puedes poner un título si quieres
                  ],
                ),
                const SizedBox(height: 10),

                //  Contenido según si hay rutas o no
                if (customCards.isEmpty)
                  Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 100),
                      child: CustomText(
                        text: AppLocalizations.of(context)!.there_are_no_routes,
                        fontSize: 2,
                        textColor: Colors.blue,
                      ),
                    ),
                  )
                else
                  ...customCards, // agrega las tarjetas directamente
              ],
            ),
    );
  }
}
