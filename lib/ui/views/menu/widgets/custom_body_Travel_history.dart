import 'package:appimotion_plus/config/l10n/app_localizations.dart';
import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';
import 'package:appimotion_plus/utils/responsive.dart';
import 'package:flutter/material.dart';

/// Clase `Custom_body_Travel_history`.
///
/// Este widget representa un diseño personalizado para mostrar el historial de viajes, incluyendo las fechas de inicio y fin.
///
/// ### Características:
/// - Muestra las fechas de inicio y fin de un viaje.
/// - Utiliza un diseño limpio y estilizado con columnas y filas.
///
/// ### Parámetros:
/// - **`date`**: Fecha de inicio del viaje (obligatorio).
/// - **`date2`**: Fecha de fin del viaje (obligatorio).
class Custom_body_Travel_history extends StatelessWidget {
  /// Fecha de inicio del viaje.
  final String date;

  /// Fecha de fin del viaje.
  final String date2;

  /// Constructor de la clase `Custom_body_Travel_history`.
  ///
  /// ### Parámetros:
  /// - **`date`**: Fecha de inicio (obligatorio).
  /// - **`date2`**: Fecha de fin (obligatorio).
  const Custom_body_Travel_history({required this.date, required this.date2});

  @override
  Widget build(BuildContext context) {
    final Responsive responsive = Responsive.fromContext(context);
    return Padding(
      padding: EdgeInsets.all(responsive.hp(1)),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  CustomText(
                    text: AppLocalizations.of(context)!.startdate,
                    fontSize: 1.5,
                    textColor: Colors.black,
                  ),
                  SizedBox(width: responsive.wp(1)),
                  CustomText(
                    text: date,
                    fontSize: 1.4,
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  CustomText(
                    text: AppLocalizations.of(context)!.enddate,
                    fontSize: 1.5,
                    textColor: Colors.black,
                  ),
                  CustomText(
                    text: date2,
                    fontSize: 1.4,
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
