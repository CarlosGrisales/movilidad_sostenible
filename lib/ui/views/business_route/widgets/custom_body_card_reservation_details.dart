import 'package:flutter/material.dart';
import '../../../widgets/custom_text_style.dart';

/// Clase `Custom_body_card_reservation_details`.
///
/// Este widget personalizado representa el cuerpo de una tarjeta de detalles de reserva.
/// Es útil para mostrar información estructurada sobre una ruta, fecha y hora de reserva.
///
/// ### Características:
/// - Muestra el nombre de la ruta (`routeName`) con un estilo destacado.
/// - Incluye la fecha (`date`) y la hora (`hora`) de la reserva.
/// - Utiliza un diseño limpio y estilizado con columnas y filas.
///
/// ### Parámetros:
/// - **`routeName`**: Nombre de la ruta que se mostrará (obligatorio).
/// - **`date`**: Fecha de la reserva que se mostrará (obligatorio).
/// - **`hora`**: Hora de la reserva que se mostrará (obligatorio).
class Custom_body_card_reservation_details extends StatelessWidget {
  /// Nombre de la ruta que se mostrará.
  final String routeName;

  /// Fecha de la reserva que se mostrará.
  final String date;

  /// Hora de la reserva que se mostrará.
  final String hora;

  /// Constructor de la clase `Custom_body_card_reservation_details`.
  ///
  /// ### Parámetros:
  /// - **`routeName`**: Nombre de la ruta (obligatorio).
  /// - **`date`**: Fecha de la reserva (obligatorio).
  /// - **`hora`**: Hora de la reserva (obligatorio).
  const Custom_body_card_reservation_details({
    required this.routeName,
    required this.date,
    required this.hora,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 10, right: 10, top: 5),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    maxLines: 2,
                    text: routeName,
                    fontSize: 1.5,
                    textColor: Colors.blue,
                  ),
                  CustomText(
                    text: date,
                    fontSize: 1.4,
                    textColor: Colors.grey,
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  CustomText(
                    text: hora,
                    fontSize: 1.8,
                    textColor: Colors.blue,
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
