import 'dart:io';
import 'package:appimotion_plus/controllers/controllers.dart';
import 'package:appimotion_plus/models/routes/bussines_route.dart';
import 'package:appimotion_plus/ui/widgets/custom_icon_button_img.dart';
import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';
import 'package:appimotion_plus/utils/responsive.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Clase `CustomCardReservationDetails`.
///
/// Este widget personalizado representa una tarjeta de detalles de reserva.
/// Es útil para mostrar información estructurada sobre una reserva, incluyendo detalles adicionales y acciones relacionadas.
///
/// ### Características:
/// - Muestra un encabezado (`header`), un cuerpo (`body`) y detalles adicionales (`details`).
/// - Incluye botones para confirmar o eliminar la reserva.
/// - Admite la expansión para mostrar detalles adicionales.
/// - Utiliza un diseño limpio y estilizado con bordes redondeados.
///
/// ### Parámetros:
/// - **`reserveid`**: Identificador único de la reserva (obligatorio).
/// - **`endDate`**: Fecha de finalización de la reserva (obligatorio).
/// - **`resetView`**: Acción que se ejecutará para restablecer la vista (opcional).
/// - **`onPress`**: Acción que se ejecutará al confirmar la reserva (obligatorio).
/// - **`onDelete`**: Acción que se ejecutará al eliminar la reserva (obligatorio).
/// - **`body`**: Contenido principal de la tarjeta (opcional, por defecto un `Text` vacío).
/// - **`header`**: Encabezado de la tarjeta (opcional, por defecto un `Text` vacío).
/// - **`details`**: Detalles adicionales que se mostrarán al expandir la tarjeta (opcional, por defecto un `Text` vacío).
/// - **`detailsSize`**: Tamaño de los detalles (opcional).
/// - **`locationsPointsStopsRoutes`**: Lista de ubicaciones y paradas de la ruta (opcional).
/// - **`locationOrigin`**: Ubicación de origen de la reserva (opcional).
/// - **`locationDestination`**: Ubicación de destino de la reserva (opcional).
/// - **`showDetails`**: Indica si se deben mostrar los detalles adicionales (opcional, por defecto `true`).
class CustomCardReservationDetails extends ConsumerStatefulWidget {
  /// Identificador único de la reserva.
  final String reserveid;

  /// Fecha de finalización de la reserva.
  final String endDate;

  /// Acción que se ejecutará para restablecer la vista.
  final VoidCallback? resetView;

  /// Acción que se ejecutará al confirmar la reserva.
  final VoidCallback onPress;

  /// Acción que se ejecutará al eliminar la reserva.
  final VoidCallback onDelete;

  /// Contenido principal de la tarjeta.
  final Widget? body;

  /// Encabezado de la tarjeta.
  final Widget header;

  /// Detalles adicionales que se mostrarán al expandir la tarjeta.
  final Widget? details;

  /// Tamaño de los detalles.
  final int? detailsSize;

  /// Lista de ubicaciones y paradas de la ruta.
  final List<LocationsPointsStopsRoute>? locationsPointsStopsRoutes;

  /// Ubicación de origen de la reserva.
  final RelevantLocation? locationOrigin;

  /// Ubicación de destino de la reserva.
  final RelevantLocation? locationDestination;

  /// Indica si se deben mostrar los detalles adicionales.
  final bool? showDetails;

  /// Constructor de la clase `CustomCardReservationDetails`.
  ///
  /// ### Parámetros:
  /// - **`reserveid`**: Identificador único de la reserva (obligatorio).
  /// - **`endDate`**: Fecha de finalización de la reserva (obligatorio).
  /// - **`resetView`**: Acción para restablecer la vista (opcional).
  /// - **`onPress`**: Acción al confirmar la reserva (obligatorio).
  /// - **`onDelete`**: Acción al eliminar la reserva (obligatorio).
  /// - **`body`**: Contenido principal (opcional).
  /// - **`header`**: Encabezado (opcional).
  /// - **`details`**: Detalles adicionales (opcional).
  /// - **`detailsSize`**: Tamaño de los detalles (opcional).
  /// - **`locationsPointsStopsRoutes`**: Lista de ubicaciones y paradas (opcional).
  /// - **`locationOrigin`**: Ubicación de origen (opcional).
  /// - **`locationDestination`**: Ubicación de destino (opcional).
  /// - **`showDetails`**: Indica si se deben mostrar los detalles (opcional).
  const CustomCardReservationDetails(
      {Key? key,
      this.locationsPointsStopsRoutes,
      this.locationOrigin,
      this.locationDestination,
      required this.reserveid,
      required this.endDate,
      this.header = const Text(""),
      this.body = const Text(""),
      this.details = const Text(""),
      this.detailsSize,
      this.resetView,
      required this.onPress,
      required this.onDelete,
      this.showDetails = true})
      : super(key: key);

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _CustomCardReservationDetailsState();
}

class _CustomCardReservationDetailsState
    extends ConsumerState<CustomCardReservationDetails> {
  bool isExpanded = false;

  @override
  Widget build(BuildContext context) {
    final Responsive responsive = Responsive.fromContext(context);

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Card(
          shape: RoundedRectangleBorder(
            side: const BorderSide(color: Colors.blue, width: 1),
            borderRadius: BorderRadius.circular(45),
          ),
          elevation: 6,
          child: Container(
            width: Platform.isIOS ? 380 : 410,
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: Colors.blue, width: 1),
              borderRadius: BorderRadius.circular(45),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                widget.header,
                widget.body!,
                const SizedBox(height: 10),
                Visibility(
                  visible: widget.showDetails!,
                  child: Column(
                    children: [
                      GestureDetector(
                        key: const Key('expandDetailsGesture'),
                        onTap: () {
                          setState(() {
                            isExpanded = !isExpanded;
                          });
                        },
                        child: Row(
                          children: [
                            SizedBox(width: responsive.wp(10)),
                            Expanded(
                              child: CustomText(
                                text: AppLocalizations.of(context)!
                                    .detailsforyourreservation,
                                fontSize: 1.8,
                                textColor:
                                    const Color.fromARGB(255, 254, 80, 0),
                              ),
                            ),
                            Icon(
                              isExpanded
                                  ? Icons.arrow_drop_up
                                  : Icons.arrow_drop_down,
                              color: const Color.fromARGB(255, 254, 80, 0),
                            ),
                          ],
                        ),
                      ),
                      if (isExpanded) const SizedBox(height: 10),
                      if (isExpanded) widget.details!,
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      // Botón eliminar reserva
                      CustomIconButtonImg(
                        onPressed: widget.onDelete,
                        size: 70,
                        svgPath: 'assets/icons/Line_delete_40.svg',
                      ),
                      // Botón confirmar reserva
                      CustomIconButtonImg(
                        onPressed: widget.onPress,
                        svgPath: 'assets/icons/Solid_check_55.svg',
                        size: 68,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
