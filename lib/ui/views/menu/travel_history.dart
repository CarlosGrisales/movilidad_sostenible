import 'dart:io';
import 'package:appimotion_plus/controllers/routes/trip_controller.dart';
import 'package:appimotion_plus/utils/helpers/hours_centralizations.dart';
import 'package:flutter/material.dart';
import 'package:appimotion_plus/controllers/preferences/user_data_prefs.dart';
import 'package:appimotion_plus/models/routes/travelhistory.dart';
import 'package:appimotion_plus/ui/views/menu/widgets/custom_details_travel_history.dart';
import 'package:appimotion_plus/ui/views/menu/widgets/custom_body_travel_history.dart';
import 'package:appimotion_plus/ui/views/menu/widgets/custom_card_travel_history.dart';
import 'package:appimotion_plus/ui/views/menu/widgets/custom_header_travel_history.dart';
import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';
import 'package:appimotion_plus/config/l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Clase `TravelHistory`.
///
/// Este widget muestra el historial de viajes realizados por el usuario, incluyendo detalles como tipo de viaje, vehículo utilizado, puntos obtenidos, y métricas ambientales.
///
/// ### Características:
/// - Recupera el historial de viajes desde un controlador.
/// - Muestra una lista de viajes con detalles como fechas, direcciones, y métricas ambientales.
/// - Muestra un mensaje si no hay historial de viajes disponible.
/// - Diseño responsivo para adaptarse a diferentes tamaños de pantalla.
///
/// ### Métodos principales:
/// - **`initState`**: Inicializa el controlador y recupera el historial de viajes.
/// - **`_getTripHistories`**: Recupera el historial de viajes desde el controlador.
/// - **`build`**: Construye la interfaz de usuario con una lista de tarjetas de historial de viajes.
///
/// ### Parámetros:
/// - Este widget no recibe parámetros adicionales.
class TravelHistory extends ConsumerStatefulWidget {
  /// Constructor de la clase `TravelHistory`.
  const TravelHistory({
    Key? key,
  }) : super(key: key);

  @override
  ConsumerState<TravelHistory> createState() => _TravelHistoryState();
}

class _TravelHistoryState extends ConsumerState<TravelHistory> {
  /// Preferencias de datos del usuario.
  final userDataPrefs = UserDataPrefs();

  /// Controlador para manejar los viajes regulares.
  late RegularTripController _trip;

  /// Lista de historial de viajes.
  List<TravelHistoryModel> _listTravelHistory = [];

  /// Lista de ubicaciones de los viajes.
  List<TripLocationH> dataList = [];

  @override
  void initState() {
    super.initState();
    _trip = ref.read(regularTripControllerProvider);
    WidgetsBinding.instance.addPostFrameCallback((_) => _getTripHistories());
  }

  /// Recupera el historial de viajes desde el controlador.
  void _getTripHistories() async {
    List<TravelHistoryModel> users = await _trip.getTripHistoryController();
    setState(() {
      _listTravelHistory = users;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: CustomText(
          text: AppLocalizations.of(context)!.travelhistory,
          fontSize: 2.5,
          isBold: true,
          textAlign: TextAlign.center,
        ),
        centerTitle: true,
        foregroundColor: const Color(0xFF003087),
        leading: IconButton(
          onPressed: () async {
            Navigator.of(context).pop(true);
          },
          icon: const Icon(
            Icons.arrow_back,
          ),
        ),
      ),
      body: _listTravelHistory.isEmpty
          ? Center(
              child: CustomText(
                text: AppLocalizations.of(context)!.noTravelHistory,
                fontSize: 1.8,
                textColor: Colors.blue,
              ),
            )
          : ListView.builder(
              itemCount: _listTravelHistory.length,
              itemBuilder: (context, index) {
                final TravelHistoryModel travelHistory =
                    _listTravelHistory[index];

                return CustomCardTravelHistory(
                  detailsSize: Platform.isIOS ? 5 : 5,
                  //detailsSize: dataList.length,
                  header: HeaderTravelHistory(
                    titul: travelHistory.tripType == "Teletrabajo"
                        ? AppLocalizations.of(context)!
                            .global_telecommuting_text
                        : travelHistory.tripType == "BusinessRoute"
                            ? AppLocalizations.of(context)!.companybus
                            : travelHistory.tripType == "Carpooling"
                                ? AppLocalizations.of(context)!.carpooling
                                : "Regular",
                    vehicle: travelHistory.transportationName ?? "Vehículo",
                    points: travelHistory.points!,
                    //estado: travelHistory.tripValidated!,
                  ),
                  body: Custom_body_Travel_history(
                    date: HoursCentralization.getDateOnly(
                        travelHistory.dateTimeStart!),
                    date2: HoursCentralization.getDateOnly(
                        travelHistory.dateTimeEnd!),
                  ),
                  details: CustomDetailsTravelHistory(
                    estado: travelHistory.tripValidated!,
                    fuel: travelHistory.fuel!,
                    kilometres: travelHistory.kilometres!,
                    direccion1:
                        travelHistory.currentTripLocation?.adress ?? '...',
                    direccion2:
                        travelHistory.finalTripLocation?.adress ?? '...',
                    hora1: HoursCentralization.changeFormatTime(
                        travelHistory.dateTimeStart!),
                    hora2: HoursCentralization.changeFormatTime(
                        travelHistory.dateTimeEnd!),
                    nox: travelHistory.nox!,
                    pm25: travelHistory.pm25!,
                    co2: travelHistory.co2!,
                  ),
                );
              },
            ),
    );
  }
}
