import 'dart:async';
import 'dart:io';
import 'package:appimotion_plus/config/l10n/app_localizations.dart';
import 'package:appimotion_plus/controllers/routes/trip_business_controller.dart';
import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Clase `CustomCardBusList`.
///
/// Este widget personalizado representa una tarjeta de lista de autobuses con opciones de personalización.
/// Es útil para mostrar información estructurada sobre rutas de autobuses, detalles y acciones relacionadas.
///
/// ### Características:
/// - Muestra un encabezado (`header`), un cuerpo (`body`) y detalles adicionales (`details`).
/// - Incluye un botón para mostrar la ruta y otro para realizar una reserva.
/// - Admite la expansión para mostrar detalles adicionales.
/// - Utiliza un diseño limpio y estilizado con bordes redondeados.
///
/// ### Parámetros:
/// - **`onPressedReserve`**: Acción que se ejecutará al presionar el botón de reservar (opcional).
/// - **`onPressedShowRoute`**: Acción que se ejecutará al presionar el botón de mostrar ruta (obligatorio).
/// - **`dialogData`**: Datos adicionales para el diálogo (opcional).
/// - **`body`**: Contenido principal de la tarjeta (opcional, por defecto un `Text` vacío).
/// - **`header`**: Encabezado de la tarjeta (opcional, por defecto un `Text` vacío).
/// - **`details`**: Detalles adicionales que se mostrarán al expandir la tarjeta (opcional, por defecto un `Text` vacío).
/// - **`detailsSize`**: Tamaño de los detalles (obligatorio).
/// - **`reservationId`**: Identificador de la reserva (obligatorio).
class CustomCardBusList extends ConsumerStatefulWidget {
  /// Acción que se ejecutará al presionar el botón de reservar.
  final VoidCallback? onPressedReserve;

  /// Acción que se ejecutará al presionar el botón de mostrar ruta.
  final VoidCallback onPressedShowRoute;

  /// Datos adicionales para el diálogo.
  final Map<String, dynamic>? dialogData;

  /// Contenido principal de la tarjeta.
  final Widget body;

  /// Encabezado de la tarjeta.
  final Widget header;

  /// Detalles adicionales que se mostrarán al expandir la tarjeta.
  final Widget details;

  /// Tamaño de los detalles.
  final int detailsSize;

  /// Identificador de la reserva.
  final String reservationId;

  /// Constructor de la clase `CustomCardBusList`.
  ///
  /// ### Parámetros:
  /// - **`onPressedReserve`**: Acción al presionar el botón de reservar (opcional).
  /// - **`onPressedShowRoute`**: Acción al presionar el botón de mostrar ruta (obligatorio).
  /// - **`dialogData`**: Datos adicionales para el diálogo (opcional).
  /// - **`body`**: Contenido principal (opcional).
  /// - **`header`**: Encabezado (opcional).
  /// - **`details`**: Detalles adicionales (opcional).
  /// - **`detailsSize`**: Tamaño de los detalles (obligatorio).
  /// - **`reservationId`**: Identificador de la reserva (obligatorio).
  const CustomCardBusList({
    super.key,
    this.onPressedReserve,
    required this.onPressedShowRoute,
    this.header = const Text(""),
    this.body = const Text(""),
    this.details = const Text(""),
    required this.detailsSize,
    this.dialogData,
    required this.reservationId,
  });

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _CustomCardBusListState();
}

class _CustomCardBusListState extends ConsumerState<CustomCardBusList> {
  /// Indica si los detalles están expandidos.
  bool isExpanded = false;
  Timer? _timer;

  /// Controlador de rutas de negocios.
  late final BussinesTripController _businessController;

  @override
  void initState() {
    super.initState();
    _businessController = ref.read(businnesTripControllerProvider);
  }

  @override
  void dispose() {
    _timer?.cancel(); // Cancela el Timer si está activo
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
          child: Card(
            shape: RoundedRectangleBorder(
              side: const BorderSide(color: Colors.blue, width: 1),
              borderRadius: BorderRadius.circular(45),
            ),
            elevation: 6,
            child: Container(
              width: Platform.isIOS ? 380 : 400,
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: Colors.blue, width: 1),
                borderRadius: BorderRadius.circular(45),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  widget.header,
                  widget.body,
                  const SizedBox(height: 10),
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        isExpanded = !isExpanded;
                      });
                    },
                    child: Row(
                      children: [
                        const SizedBox(width: 50),
                        CustomText(
                          text: AppLocalizations.of(context)!.tripDetails,
                          fontSize: 2.0,
                          textColor: const Color.fromARGB(255, 254, 80, 0),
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
                  const SizedBox(height: 20),
                  FutureBuilder(
                    future: _createFuture(),
                    builder: (context, snapshot) => isExpanded
                        ? SizedBox(child: widget.details)
                        : const SizedBox(),
                  ),
                  if (widget.onPressedReserve != null)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        OutlinedButton(
                          onPressed: widget.onPressedShowRoute,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                          ),
                          child: CustomText(
                            text: AppLocalizations.of(context)!
                                .custom_card_bus_list_view_route_text,
                            fontSize: 2,
                            textColor: const Color.fromRGBO(0, 48, 135, 1),
                          ),
                        ),
                        ElevatedButton(
                          onPressed: () async {
                            bool response = await _businessController
                                .reserveBussinesRouteController(
                                    widget.reservationId);
                            if (response == true) {
                              widget.onPressedReserve!();
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor:
                                const Color.fromRGBO(0, 48, 135, 1),
                          ),
                          child: CustomText(
                            text: AppLocalizations.of(context)!.reserve,
                            fontSize: 2,
                            textColor: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  const SizedBox(height: 12),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Future<void> _createFuture() {
    _timer = Timer(const Duration(milliseconds: 30), () {});
    return Future.delayed(const Duration(milliseconds: 30));
  }
}
