import 'package:appimotion_plus/models/trips/routes_model.dart';
import 'package:appimotion_plus/ui/views/shared_vehicle/trip_carpooling_detail.dart';
import 'package:appimotion_plus/ui/widgets/custom_icon_button_img.dart';
import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';
import 'package:appimotion_plus/ui/widgets/dialogs/custom_dialogs.dart';
import 'package:appimotion_plus/ui/widgets/plance_listtile_generic_jump.dart';
import 'package:appimotion_plus/utils/responsive.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:flutter_svg/svg.dart';
import 'package:appimotion_plus/config/l10n/app_localizations.dart';
import 'package:intl/intl.dart';

/// Función `showSimpleDialogStarRoute`.
///
/// Esta función muestra un diálogo personalizado para iniciar una ruta compartida.
///
/// ### Características:
/// - Permite seleccionar el número de asientos disponibles.
/// - Permite seleccionar la hora y la fecha de salida.
/// - Valida los datos ingresados antes de confirmar la ruta.
/// - Navega a la pantalla de detalles del viaje si los datos son válidos.
///
/// ### Parámetros:
/// - **`context`**: Contexto de la aplicación.
/// - **`routeInfo`**: Información de la ruta.
/// - **`brand`**: Marca del vehículo.
/// - **`plate`**: Placa del vehículo.
/// - **`color`**: Color del vehículo.
/// - **`tripDuration`**: Duración estimada del viaje en minutos.
/// - **`points`**: Puntos de la ruta.
/// - **`vehicleId`**: Identificador del vehículo.
/// - **`direccionOrigen`**: Dirección de origen.
/// - **`latitudOrigen`**: Latitud del origen.
/// - **`longitudOrigen`**: Longitud del origen.
/// - **`direccionDestino`**: Dirección de destino.
/// - **`latitudDestino`**: Latitud del destino.
/// - **`longitudDestino`**: Longitud del destino.
/// - **`slot`**: Número de asientos disponibles.
///
/// ### Ejemplo de uso:
/// ```dart
/// showSimpleDialogStarRoute(
///   context: context,
///   routeInfo: route,
///   brand: "Toyota",
///   plate: "ABC123",
///   color: "Rojo",
///   tripDuration: 60,
///   points: "Puntos de la ruta",
///   vehicleId: "12345",
///   direccionOrigen: "Calle 123",
///   latitudOrigen: 4.12345,
///   longitudOrigen: -74.12345,
///   direccionDestino: "Calle 456",
///   latitudDestino: 4.54321,
///   longitudDestino: -74.54321,
///   slot: 4,
/// );
/// ```
void showSimpleDialogStarRoute({
  required BuildContext context,
  required Routes? routeInfo,
  required String brand,
  required String plate,
  required String color,
  required int tripDuration,
  required String points,
  required String vehicleId,
  required String direccionOrigen,
  required double latitudOrigen,
  required double longitudOrigen,
  required String direccionDestino,
  required double latitudDestino,
  required double longitudDestino,
  required int slot,
}) {
  final Responsive responsive = Responsive.fromContext(context);
  DateTime? time;
  DateTime? time2;
  final CustomDialogs dialogs = CustomDialogs(context: context);
  String? otherTime;
  CalendarFormat calendarFormat = CalendarFormat.twoWeeks;
  //final HoursCentralizationUTC hoursCentralizationUTC = HoursCentralizationUTC();
  DateTime focusedDay = DateTime.now();
  List<DateTime> selectedDays = [DateTime.now()];
  final NumberListController numberListController = NumberListController();

  void addTimeToSelectedDays(List<DateTime> selectedDays, String time) {
    if (time.isEmpty) return;

    final parsedTime = DateFormat('HH:mm').parse(time);
    final List<DateTime> updatedSelectedDays = [];

    for (var day in selectedDays) {
      final updatedDay = DateTime(
        day.year,
        day.month,
        day.day,
        parsedTime.hour,
        parsedTime.minute,
      ).toLocal(); // Asegúrate de que la fecha esté en la zona horaria local

      // Calcula el offset
      final duration = updatedDay.timeZoneOffset;
      final hours = duration.inHours.abs().toString().padLeft(2, '0');
      final minutes =
          (duration.inMinutes.abs() % 60).toString().padLeft(2, '0');
      final sign = duration.isNegative ? '-' : '+';
      final offset = '$sign$hours:$minutes';

      // Formatea la fecha con el offset manualmente
      final formattedDate =
          DateFormat("yyyy-MM-dd'T'HH:mm:ss.SSS").format(updatedDay) + offset;

      updatedSelectedDays.add(DateTime.parse(formattedDate));
    }

    selectedDays.clear();
    selectedDays.addAll(updatedSelectedDays);
  }

  showDialog(
    //barrierColor: const Color.fromRGBO(0, 38, 108, 0.6),
    context: context,
    builder: (BuildContext context) {
      return Dialog(
        backgroundColor: Colors.transparent,
        child: ConstrainedBox(
            constraints: BoxConstraints(
              maxHeight: MediaQuery.of(context).size.height * 0.85,
              maxWidth: MediaQuery.of(context).size.width * 0.95,
            ),
            child: SingleChildScrollView(
              child: Card(
                shape: RoundedRectangleBorder(
                  side: const BorderSide(
                    color: Color.fromARGB(255, 35, 167, 255),
                    width: 2,
                  ),
                  borderRadius: BorderRadius.circular(45),
                ),
                elevation: 6,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: StatefulBuilder(
                      builder: (BuildContext context, StateSetter setState) {
                    return Column(
                      mainAxisSize: MainAxisSize.min, // Ajuste automático
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        PlanceListTileGenericJump(
                          colorText: const Color.fromARGB(255, 35, 167, 255),
                          sizeSubTitle: responsive.hp(0.2),
                          sizeTitle: responsive.hp(0.20),
                          mainText: '$brand $color',
                          plate: plate,
                          typeVehicule: "",
                          leadingIcon: CircleAvatar(
                            backgroundColor:
                                const Color.fromARGB(255, 35, 167, 255),
                            radius: responsive.wp(4),
                            child: Padding(
                              padding: const EdgeInsets.only(bottom: 5),
                              child: SvgPicture.asset(
                                'assets/icons/vehicle.svg',
                                color: Colors.white,
                                width: responsive.wp(4),
                              ),
                            ),
                          ),
                        ),

                        //seleccionar numero de asientos
                        ExpansionTile(
                          title: CustomText(
                            isBold: true,
                            text: AppLocalizations.of(context)!.availableslots,
                            fontSize: responsive.hp(0.18),
                          ),
                          subtitle: CustomText(
                            text:
                                "${numberListController.getSelectedNumber()} ${AppLocalizations.of(context)!.slots}",
                            textColor: Colors.blue,
                            fontSize: responsive.hp(0.18),
                          ),
                          initiallyExpanded: true,
                          children: [
                            Container(
                              alignment: Alignment.center,
                              padding:
                                  const EdgeInsets.only(left: 60, bottom: 5),
                              child: NumberListWidget(
                                availableItems: slot,
                                totalItems: slot,
                                controller:
                                    numberListController, // Pasar el controlador
                              ),
                            ),
                          ],
                        ),

                        //seleccionar hora
                        ExpansionTile(
                          title: CustomText(
                            isBold: true,
                            text: AppLocalizations.of(context)!.selectAnHour,
                            fontSize: responsive.hp(0.18),
                          ),
                          subtitle: Text(otherTime != null ? "$otherTime" : ""),
                          initiallyExpanded: true,
                          children: [
                            TimePicker(
                              label: '',
                              selectedDateTime: DateTime.now(),
                              onTimeSelected: (selectedDateTime) {
                                setState(() {
                                  time = selectedDateTime;
                                  time2 = time
                                      ?.add(Duration(minutes: tripDuration));
                                  otherTime = DateFormat('HH:mm').format(time!);
                                });
                              },
                            ),
                          ],
                        ),
                        //seleccionar fecha
                        ExpansionTile(
                          title: CustomText(
                              text: AppLocalizations.of(context)!
                                  .trip_carpooling_driver_body_departure_date_text,
                              fontSize: responsive.hp(0.18)),
                          subtitle: const Text(""),
                          initiallyExpanded: true,
                          children: [
                            TableCalendar(
                              firstDay: DateTime.now(),
                              lastDay:
                                  DateTime.now().add(const Duration(days: 30)),
                              focusedDay: focusedDay,
                              calendarFormat: calendarFormat,
                              selectedDayPredicate: (day) {
                                // Devuelve verdadero si el día está en la lista de días seleccionados
                                return selectedDays.any((selectedDay) =>
                                    isSameDay(selectedDay, day));
                              },
                              onDaySelected: (selectedDay, newFocusedDay) {
                                setState(() {
                                  if (selectedDays.any(
                                      (day) => isSameDay(day, selectedDay))) {
                                    selectedDays.removeWhere(
                                        (day) => isSameDay(day, selectedDay));
                                  } else {
                                    selectedDays.add(selectedDay);
                                  }
                                  focusedDay =
                                      newFocusedDay; // Actualiza la UI con el nuevo día enfocado
                                });
                              },
                              pageAnimationEnabled: false,
                            )
                          ],
                        ),
                        //boton de confirmar
                        CustomIconButtonImg(
                          size: responsive.wp(22),
                          onPressed: () {
                            if (time != null && time2 != null && true) {
                              final String formattedDateTimeStar =
                                  DateFormat("yyyy-MM-dd'T'HH:mm:ss.SSS")
                                      .format(time!);
                              final String formattedDateTimeEnd =
                                  DateFormat("yyyy-MM-dd'T'HH:mm:ss.SSS")
                                      .format(time2!);
                              final timeStarHour =
                                  DateFormat('HH:mm').format(time!);
                              final timeEndHour =
                                  DateFormat('HH:mm').format(time2!);
                              int selectedSlot =
                                  numberListController.getSelectedNumber();
                              addTimeToSelectedDays(selectedDays, timeStarHour);

                              if (selectedSlot > 0 &&
                                  selectedDays.isNotEmpty &&
                                  timeStarHour.isNotEmpty) {
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => TripCarpoolingDetail(
                                      routeInfo: routeInfo,
                                      vehicleModel: brand + "  " + color,
                                      tripDuration: tripDuration,
                                      points: points,
                                      starTrip: timeStarHour,
                                      endTrip: timeEndHour,
                                      starTripFormtTime: formattedDateTimeStar,
                                      endTripFormtTime: formattedDateTimeEnd,
                                      vehicleId: vehicleId,
                                      longitudOrigen: longitudOrigen,
                                      latitudOrigen: latitudOrigen,
                                      latitudDestino: latitudDestino,
                                      longitudDestino: longitudDestino,
                                      direccionDestino: direccionDestino,
                                      direccionOrigen: direccionOrigen,
                                      slot: selectedSlot,
                                      scheduleDates: selectedDays,
                                    ),
                                  ),
                                );
                              } else {
                                dialogs.errorAlert(
                                  title: "!Ups¡",
                                  description: AppLocalizations.of(context)!
                                      .custom_dialog_start_route_error_validation_text,
                                );
                              }
                            } else {
                              dialogs.errorAlert(
                                title: "!Ups¡",
                                description: AppLocalizations.of(context)!
                                    .custom_dialog_start_route_error_validation_text,
                              );
                            }
                          },
                          svgPath: 'assets/icons/Solid_completed_40.svg',
                        )
                      ],
                    );
                  }),
                ),
              ),
            )),
      );
    },
  );
}

class NumberListController {
  int selectedNumber = -1; // Número seleccionado inicialmente

  void setSelectedNumber(int number) {
    selectedNumber = number;
  }

  int getSelectedNumber() {
    if (selectedNumber == -1) {
      return 0;
    } else {
      return selectedNumber;
    }
  }
}

/// Widget `NumberListWidget`.
///
/// Este widget muestra una lista horizontal de números que permite al usuario seleccionar un número específico.
///
/// ### Características:
/// - Muestra una lista de números en un diseño horizontal.
/// - Permite seleccionar un número disponible.
/// - Cambia el color del número seleccionado.
/// - Utiliza un controlador personalizado para manejar el número seleccionado.
///
/// ### Parámetros:
/// - **`totalItems`**: Número total de elementos en la lista.
/// - **`availableItems`**: Número de elementos disponibles para seleccionar.
/// - **`controller`**: Controlador personalizado para manejar el número seleccionado.
///
/// ### Ejemplo de uso:
/// ```dart
/// NumberListWidget(
///   totalItems: 10,
///   availableItems: 5,
///   controller: NumberListController(),
/// )
/// ```
class NumberListWidget extends StatefulWidget {
  final int totalItems;
  final int availableItems;
  final NumberListController controller; // Controlador personalizado

  const NumberListWidget({
    super.key,
    required this.totalItems,
    required this.availableItems,
    required this.controller, // Pasar el controlador desde fuera
  });

  @override
  State<NumberListWidget> createState() => _NumberListWidgetState();
}

class _NumberListWidgetState extends State<NumberListWidget> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: widget.totalItems,
        itemBuilder: (context, index) {
          final number = index + 1;
          final isAvailable = number <= widget.availableItems;
          return GestureDetector(
            onTap: () {
              setState(() {
                widget.controller.setSelectedNumber(
                    number); // Actualizar número seleccionado en el controlador
              });
            },
            child: Container(
              margin: const EdgeInsets.all(5),
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: (number == widget.controller.getSelectedNumber() &&
                        isAvailable)
                    ? const Color.fromARGB(255, 35, 167, 255)
                    : Colors.transparent,
                border: Border.all(
                  color: const Color.fromARGB(255, 35, 167, 255),
                  width: 2,
                ),
              ),
              child: Center(
                child: Text(
                  number.toString(),
                  style: TextStyle(
                    color: (number == widget.controller.getSelectedNumber() &&
                            isAvailable)
                        ? Colors.white
                        : isAvailable
                            ? const Color.fromARGB(255, 0, 48, 135)
                            : Colors.grey,
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class TimePicker extends StatelessWidget {
  final String label;
  final DateTime? selectedDateTime;
  final void Function(DateTime) onTimeSelected;

  const TimePicker({
    Key? key,
    required this.label,
    required this.selectedDateTime,
    required this.onTimeSelected,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final initialDateTime = selectedDateTime ?? DateTime.now();
    final Responsive responsive = Responsive.fromContext(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: responsive.wp(20),
          child: CupertinoDatePicker(
            mode: CupertinoDatePickerMode.time,
            initialDateTime: initialDateTime,
            onDateTimeChanged: (DateTime newDateTime) {
              onTimeSelected(newDateTime);
            },
          ),
        ),
        const SizedBox(
          height: 10,
        )
      ],
    );
  }
}
