import 'package:appimotion_plus/config/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart' show SvgPicture;
import '../../../widgets/custom_text_style.dart';

/// Clase `CustomBodyCardBusList`.
///
/// Este widget personalizado representa el cuerpo de una tarjeta de lista de autobuses.
/// Es útil para mostrar información estructurada sobre estaciones, horarios de salida y disponibilidad de asientos.
///
/// ### Características:
/// - Muestra el tipo de estación (`typeStation`) con un ícono representativo.
/// - Incluye la hora de salida (`departureTime`) alineada a la derecha.
/// - Muestra la disponibilidad de asientos (`carQuota`) con un ícono representativo.
/// - Utiliza un diseño limpio y estilizado con espaciado adecuado.
///
/// ### Parámetros:
/// - **`typeStation`**: Tipo de estación que se mostrará (obligatorio).
/// - **`departureTime`**: Hora de salida que se mostrará (obligatorio).
/// - **`carQuota`**: Número de asientos disponibles que se mostrará (obligatorio).
class CustomBodyCardBusList extends StatelessWidget {
  /// Tipo de estación que se mostrará.
  final String typeStation;

  /// Hora de salida que se mostrará.
  final String departureTime;

  /// Número de asientos disponibles que se mostrará.
  final String carQuota;

  /// Constructor de la clase `CustomBodyCardBusList`.
  ///
  /// ### Parámetros:
  /// - **`typeStation`**: Tipo de estación (obligatorio).
  /// - **`departureTime`**: Hora de salida (obligatorio).
  /// - **`carQuota`**: Número de asientos disponibles (obligatorio).
  const CustomBodyCardBusList({
    super.key,
    required this.typeStation,
    required this.departureTime,
    required this.carQuota,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            const SizedBox(width: 40),
            SizedBox(
              height: 15,
              width: 15,
              child: SvgPicture.asset(
                "assets/icons/bussinesRoute.svg",
                color: Colors.blue,
                fit: BoxFit.fill,
              ),
            ),
            const SizedBox(width: 20),
            CustomText(
              text: typeStation,
              fontSize: 1.7,
              textColor: const Color.fromRGBO(66, 66, 66, 1),
            ),
            const Spacer(),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: departureTime,
                  fontSize: 1.7,
                  textColor: Colors.blue,
                ),
              ],
            ),
            const SizedBox(width: 30),
          ],
        ),
        const SizedBox(height: 20),
        Row(
          children: [
            const SizedBox(width: 40),
            SizedBox(
              height: 15,
              width: 15,
              child: SvgPicture.asset(
                "assets/icons/available_seats_M.svg",
                color: Colors.blue,
                fit: BoxFit.fill,
              ),
            ),
            const SizedBox(width: 20),
            CustomText(
              text: AppLocalizations.of(context)!
                  .custom_body_card_bus_list_slots_available_text,
              fontSize: 1.7,
              textColor: const Color.fromRGBO(66, 66, 66, 1),
            ),
            const Spacer(),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: carQuota,
                  fontSize: 1.7,
                  textColor: Colors.blue,
                ),
              ],
            ),
            const SizedBox(width: 40),
          ],
        ),
      ],
    );
  }
}
