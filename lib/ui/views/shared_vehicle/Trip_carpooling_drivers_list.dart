import 'package:appimotion_plus/controllers/controllers.dart';
import 'package:appimotion_plus/controllers/routes/trip_shared_controller.dart';
import 'package:appimotion_plus/models/trips/trip_zone_model.dart';
import 'package:appimotion_plus/ui/providers/navigation/show_route_to_passenger_provider.dart';
import 'package:appimotion_plus/ui/views/shared_vehicle/show_trip_driver_to_passenger.dart';
import 'package:appimotion_plus/ui/views/shared_vehicle/widgets/custom_column_header.dart';
import 'package:appimotion_plus/ui/widgets/custom_card_widget_passenger.dart';
import 'package:appimotion_plus/ui/widgets/custom_column_body.dart';
import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';
import 'package:appimotion_plus/ui/widgets/custom_textfield.dart';
import 'package:appimotion_plus/ui/widgets/custom_textfield_with_svg_icon.dart';
import 'package:appimotion_plus/utils/helpers/geocoding_google.dart';
import 'package:appimotion_plus/utils/helpers/hours_centralizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

/// Clase `TripCarpoolingDriversList`.
///
/// Este widget muestra una lista de conductores disponibles para viajes compartidos, permitiendo al usuario filtrar y seleccionar un viaje.
///
/// ### Características:
/// - Muestra una lista de conductores con información como espacios disponibles, hora de salida, y direcciones de origen y destino.
/// - Permite filtrar los viajes por fecha y nombre del conductor.
/// - Integra un botón para abrir opciones de filtro.
/// - Navega a la vista de detalles del viaje seleccionado.
///
/// ### Parámetros:
/// - **`direccionOrigen`**: Dirección de origen del viaje.
/// - **`direccionDestino`**: Dirección de destino del viaje.
/// - **`latitudOrigen`**: Latitud del origen.
/// - **`latitudDestino`**: Latitud del destino.
/// - **`longitudOrigen`**: Longitud del origen.
/// - **`longitudDestino`**: Longitud del destino.
///
/// ### Ejemplo de uso:
/// ```dart
/// TripCarpoolingDriversList(
///   direccionOrigen: "Calle 123",
///   direccionDestino: "Avenida 456",
///   latitudOrigen: 4.12345,
///   latitudDestino: 4.54321,
///   longitudOrigen: -74.12345,
///   longitudDestino: -74.54321,
/// )
/// ```

class TripCarpoolingDriversList extends ConsumerStatefulWidget {
  final String direccionOrigen;
  final String direccionDestino;
  final double latitudOrigen;
  final double latitudDestino;
  final double longitudOrigen;
  final double longitudDestino;
  const TripCarpoolingDriversList(
      {Key? key,
      required this.direccionOrigen,
      required this.direccionDestino,
      required this.latitudOrigen,
      required this.latitudDestino,
      required this.longitudOrigen,
      required this.longitudDestino})
      : super(key: key);

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _TripCarpoolingDriversListState();
}

class _TripCarpoolingDriversListState
    extends ConsumerState<TripCarpoolingDriversList> {
  String? token;
  final userDataPrefs = UserDataPrefs();
  late SharedTripController _tripController;
  late final Geocoding _geocodingHelper;
  late TripZone finalZone;
  List<TripSharedUser> _listTripShared = [];
  DateTime? filterDate = DateTime.now();
  String? filterDriverName;

  @override
  void initState() {
    super.initState();
    _geocodingHelper = ref.read(geocodinProvider);
    _tripController = ref.read(sharedTripControllerProvider);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _fetchTripSharedUsers();
    });
  }

  Future<void> _fetchTripSharedUsers() async {
    try {
      finalZone = await _geocodingHelper.getZoneForDestination(
        LatLng(widget.latitudDestino, widget.longitudDestino),
      );

      List<TripSharedUser> users =
          await _tripController.getTripSharedController(
        filterDriverName,
        filterDate,
        finalZone,
      );

      setState(() {
        _listTripShared = users;
      });
    } catch (e) {
      log('Error al obtener usuarios compartidos del viaje: $e');
    }
  }

  void _openFilterOptions(BuildContext context) {
    showModalBottomSheet(
        context: context,
        builder: (BuildContext context) {
          return FilterOptions(
            onApply: (DateTime date, String driverName) {
              setState(() {
                filterDate = date;
                filterDriverName = driverName;
              });
              //Navigator.pop(context);
              _fetchTripSharedUsers();
            },
            onClear: () {
              setState(() {
                filterDate = null;
                filterDriverName = null;
              });
              _fetchTripSharedUsers();
            },
          );
        });
  }

  @override
  Widget build(BuildContext context) {
    final localization = AppLocalizations.of(context)!.localeName;
    filterDate = filterDate == null
        ? DateTime.now()
        : DateTime(filterDate!.year, filterDate!.month, filterDate!.day);
    String filterDateFormatted =
        DateFormat('yyyy-MM-dd HH:mm:ss').format(filterDate!);
    String filterDateString = HoursCentralization.formatDateWithDayAndMonth(
        filterDateFormatted, true,
        deviceLanguage: localization);
    return Scaffold(
      appBar: AppBar(
        title: CustomText(
          text: AppLocalizations.of(context)!
              .trip_carpooling_driver_list_title_text,
          fontSize: 2.5,
          isBold: true,
          textAlign: TextAlign.center,
        ),
        centerTitle: true,
        foregroundColor: const Color(0xFF003087),
        leading: IconButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          icon: const Icon(
            Icons.arrow_back,
          ),
        ),
        actions: [
          IconButton(
              onPressed: () {
                _openFilterOptions(context);
              },
              icon: const Icon(Icons.filter_alt_outlined))
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
              child: CustomText(
                text: AppLocalizations.of(context)!
                    .trip_carpooling_driver_list_subtitle_text(
                        filterDateString),
                fontSize: 1.7,
                maxLines: 3,
                textColor: const Color.fromARGB(255, 57, 56, 56),
                textAlign: TextAlign.center,
              ),
            ),
          ),
          Expanded(
              child: ListView.builder(
                  itemCount: _listTripShared.length,
                  itemBuilder: (context, index) {
                    final tripShared = _listTripShared[index];
                    return SingleChildScrollView(
                      child: Column(
                        children: [
                          CustomCardWidgetPassenger(
                              headerwidth: 300,
                              header: CustomInfoCard(
                                cantidad: tripShared.availableSpaces ??
                                    0, // Corrección aquí
                                text: tripShared.userName ??
                                    AppLocalizations.of(context)!
                                        .trip_carpooling_driver_body_name_text,
                                subText: AppLocalizations.of(context)!
                                    .trip_carpooling_driver_body_available_slots_text,
                              ),
                              bodywidth: 290,
                              bodyheight: 135,
                              body: CustomColumnWithRows(
                                text1: AppLocalizations.of(context)!
                                    .trip_carpooling_driver_body_departure_time_text,
                                text2: AppLocalizations.of(context)!
                                    .trip_carpooling_driver_body_departure_date_text,
                                text3: AppLocalizations.of(context)!
                                    .trip_carpooling_driver_body_origin_text,
                                text4: AppLocalizations.of(context)!
                                    .trip_carpooling_driver_body_destination_text, // Convertir la hora de salida de UTC a hora local
                                text5: tripShared.departureTime != null
                                    ? HoursCentralization.convertTimeTo12Hours(
                                        tripShared.departureTime!)
                                    : "",
                                text6: tripShared.scheduledDate!,
                                text7: tripShared.currentTripLocation!.adress,
                                text8: tripShared.finalTripLocation!.adress,
                              ),
                              onPressed: () {
                                final origin = LatLng(
                                  tripShared.currentTripLocation!.latitude,
                                  tripShared.currentTripLocation!.longitude,
                                );
                                final destination = LatLng(
                                  tripShared.finalTripLocation!.latitude,
                                  tripShared.finalTripLocation!.longitude,
                                );
                                // Configurar destino y ruta en el provider
                                ref
                                    .watch(
                                        showRouteToPassengerProvider.notifier)
                                    .setDestination(
                                        origin, destination, context, ref);

                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        ShowTripDriverToPassenger(
                                      tripId: tripShared.tripSharedId!,
                                      nameDriver: tripShared.userName!,
                                      direccionOrigen: tripShared
                                          .currentTripLocation!.adress,
                                      direccionDestino:
                                          tripShared.finalTripLocation!.adress,
                                      latitudOrigen: origin.latitude,
                                      longitudOrigen: origin.longitude,
                                      latitudDestino: destination.latitude,
                                      longitudDestino: destination.longitude,
                                    ),
                                  ),
                                );
                              }),
                        ],
                      ),
                    );
                  })),
        ],
      ),
    );
  }
}

class FilterOptions extends StatefulWidget {
  final Function(DateTime, String) onApply;
  final Function onClear;

  const FilterOptions(
      {super.key, required this.onApply, required this.onClear});

  @override
  FilterOptionsState createState() => FilterOptionsState();
}

class FilterOptionsState extends State<FilterOptions> {
  TextEditingController dateController = TextEditingController();
  TextEditingController driverNameController = TextEditingController();
  TextEditingController destinationController = TextEditingController();
  DateTime? date;

  @override
  void initState() {
    super.initState();
    dateController.text = DateFormat('dd-MM-yyyy')
        .format(DateTime.now())
        .split('/')
        .map((e) => e.padLeft(2, '0'))
        .join('/');
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 15, right: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          IconButton(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.close)),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            mainAxisSize: MainAxisSize.max,
            children: [
              CustomText(
                text: AppLocalizations.of(context)!
                    .trip_carpooling_driver_list_filter_title_text,
                fontSize: 2.0,
                textColor: const Color.fromARGB(255, 57, 56, 56),
                textAlign: TextAlign.center,
                isBold: true,
              ),
              TextButton(
                  onPressed: () {
                    dateController.text = DateFormat('dd-MM-yyyy')
                        .format(DateTime.now())
                        .split('/')
                        .map((e) => e.padLeft(2, '0'))
                        .join('/');
                    driverNameController.clear();
                    widget.onClear();
                  },
                  child: CustomText(
                    text: AppLocalizations.of(context)!
                        .trip_carpooling_driver_list_filter_clear_text,
                    isUnderlined: true,
                    fontSize: 1.5,
                    textColor: const Color.fromARGB(255, 57, 56, 56),
                    textAlign: TextAlign.center,
                  )),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(
                height: 20,
              ),
              CustomTextFieldSvgIcon(
                iconColor: const Color(0xFF003087),
                showAsterisk: false,
                label: AppLocalizations.of(context)!
                    .trip_carpooling_driver_list_filter_date_text,
                keyboardType: TextInputType.name,
                hintText: "10/10/2023",
                labelColor: const Color.fromARGB(255, 57, 56, 56),
                obscureText: false,
                iconData: 'assets/icons/Calendar.svg',
                controller: dateController,
                action: () {
                  showDatePicker(
                    context: context,
                    initialDate: DateTime.now(),
                    firstDate: DateTime.now(),
                    lastDate: DateTime.now().add(const Duration(days: 5)),
                  ).then((selectedDate) {
                    // Llamar a la función de callback cuando se seleccione una fecha
                    if (selectedDate != null) {
                      dateController.text = DateFormat('dd-MM-yyyy')
                          .format(selectedDate)
                          .split('/')
                          .map((e) => e.padLeft(2, '0'))
                          .join('/');
                      date = selectedDate;
                    }
                  });
                },
              ),
              const SizedBox(
                height: 20,
              ),
              CustomTextField(
                  showAsterisk: false,
                  label: AppLocalizations.of(context)!
                      .trip_carpooling_driver_list_filter_name_text,
                  keyboardType: TextInputType.text,
                  hintText: "",
                  labelColor: const Color.fromARGB(255, 57, 56, 56),
                  obscureText: false,
                  controller: driverNameController,
                  onChanged: (t) {}),
            ],
          ),
          const SizedBox(
            height: 30,
          ),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: () {
                widget.onApply(date!, driverNameController.text);
                Navigator.pop(context);
              },
              child: Text(AppLocalizations.of(context)!
                  .trip_carpooling_driver_list_filter_button_apply_text),
            ),
          ),
        ],
      ),
    );
  }
}
