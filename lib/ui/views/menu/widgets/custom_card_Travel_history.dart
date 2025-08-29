import 'package:appimotion_plus/config/l10n/app_localizations.dart';
import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';
import 'package:appimotion_plus/utils/responsive.dart';
import 'package:flutter/material.dart';

/// Clase `CustomCardTravelHistory`.
///
/// Este widget representa una tarjeta personalizada para mostrar el historial de viajes.
/// Incluye un encabezado, un cuerpo y detalles adicionales que se pueden expandir o contraer.
///
/// ### Características:
/// - Muestra información del historial de viajes, como encabezado, cuerpo y detalles.
/// - Permite expandir o contraer los detalles del viaje.
/// - Utiliza un diseño limpio y estilizado con un `Card`.
///
/// ### Parámetros:
/// - **`reserveid`**: Identificador de la reserva (opcional).
/// - **`token`**: Token asociado al viaje (opcional).
/// - **`endDate`**: Fecha de finalización del viaje (opcional).
/// - **`resetView`**: Función para restablecer la vista (opcional).
/// - **`body`**: Contenido principal del cuerpo de la tarjeta (opcional, por defecto un `Text` vacío).
/// - **`header`**: Encabezado de la tarjeta (opcional, por defecto un `Text` vacío).
/// - **`details`**: Detalles adicionales del viaje (opcional, por defecto un `Text` vacío).
/// - **`detailsSize`**: Tamaño de los detalles (opcional).
class CustomCardTravelHistory extends StatefulWidget {
  /// Identificador de la reserva.
  final String? reserveid;

  /// Token asociado al viaje.
  final String? token;

  /// Fecha de finalización del viaje.
  final String? endDate;

  /// Función para restablecer la vista.
  final VoidCallback? resetView;

  /// Contenido principal del cuerpo de la tarjeta.
  final Widget? body;

  /// Encabezado de la tarjeta.
  final Widget? header;

  /// Detalles adicionales del viaje.
  final Widget? details;

  /// Tamaño de los detalles.
  final int? detailsSize;

  /// Constructor de la clase `CustomCardTravelHistory`.
  ///
  /// ### Parámetros:
  /// - **`reserveid`**: Identificador de la reserva (opcional).
  /// - **`token`**: Token asociado al viaje (opcional).
  /// - **`endDate`**: Fecha de finalización del viaje (opcional).
  /// - **`resetView`**: Función para restablecer la vista (opcional).
  /// - **`body`**: Contenido principal del cuerpo de la tarjeta (opcional, por defecto un `Text` vacío).
  /// - **`header`**: Encabezado de la tarjeta (opcional, por defecto un `Text` vacío).
  /// - **`details`**: Detalles adicionales del viaje (opcional, por defecto un `Text` vacío).
  /// - **`detailsSize`**: Tamaño de los detalles (opcional).
  const CustomCardTravelHistory({
    Key? key,
    this.reserveid,
    this.token,
    this.endDate,
    this.header = const Text(""),
    this.body = const Text(""),
    this.details = const Text(""),
    this.detailsSize,
    this.resetView,
  }) : super(key: key);

  @override
  State<CustomCardTravelHistory> createState() =>
      _CustomCardTravelHistoryState();
}

class _CustomCardTravelHistoryState extends State<CustomCardTravelHistory> {
  bool isExpanded = false;

  @override
  Widget build(BuildContext context) {
    final Responsive responsive = Responsive.fromContext(context);

    return Padding(
      padding: const EdgeInsets.all(14.0),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 450),
          child: Card(
            shape: RoundedRectangleBorder(
              side: const BorderSide(color: Colors.blue, width: 1),
              borderRadius: BorderRadius.circular(30),
            ),
            elevation: 4,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: Colors.blue, width: 1),
                borderRadius: BorderRadius.circular(30),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(height: responsive.wp(1)),
                  widget.header!,
                  widget.body!,
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        isExpanded = !isExpanded;
                      });
                    },
                    child: Row(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CustomText(
                          text: AppLocalizations.of(context)!.tripDetails,
                          fontSize: 1.7,
                          textColor: Colors.deepOrange,
                          isBold: true,
                        ),
                        Icon(
                          isExpanded
                              ? Icons.keyboard_arrow_up_rounded
                              : Icons.keyboard_arrow_down_rounded,
                          color: const Color.fromARGB(255, 254, 80, 0),
                        ),
                      ],
                    ),
                  ),
                  if (isExpanded) ...[
                    const SizedBox(height: 8),
                    widget.details!,
                  ]
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
