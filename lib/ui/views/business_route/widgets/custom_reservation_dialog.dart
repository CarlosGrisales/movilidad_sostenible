import 'package:appimotion_plus/config/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart' show SvgPicture;
import '../../../widgets/custom_text_style.dart';
import '../../telecommuting/widgets/custom_modifiable_svg.dart';
import 'custom_popup3.dart';

/// Función `customDialogReservationDetails`.
///
/// Muestra un cuadro de diálogo personalizado con detalles de una reserva de ruta.
///
/// ### Características:
/// - Muestra un encabezado con el título del diálogo.
/// - Incluye información sobre la ruta, como el nombre, horarios y paradas.
/// - Utiliza un diseño limpio y estilizado con íconos representativos.
///
/// ### Parámetros:
/// - **`context`**: Contexto de la aplicación.
/// - **`showTwoButtons`**: Indica si se deben mostrar dos botones (opcional, por defecto `true`).
/// - **`nameRoute`**: Nombre de la ruta (obligatorio).
/// - **`timeEnd`**: Hora de finalización de la ruta (obligatorio).
/// - **`initialRouteName`**: Nombre de la parada inicial (obligatorio).
/// - **`finishRouteName`**: Nombre de la parada final (obligatorio).
/// - **`initialRouteTime`**: Hora de inicio de la ruta (obligatorio).
/// - **`finishRouteTime`**: Hora de finalización de la ruta (obligatorio).
void customDialogReservationDetails(BuildContext context,
    {bool showTwoButtons = true,
    required String nameRoute,
    required String timeEnd,
    required String initialRouteName,
    required String finishRouteName,
    required String initialRouteTime,
    required String finishRouteTime}) {
  showDialog(
    barrierColor:
        const Color.fromRGBO(0, 38, 108, 0.6), // Fondo semitransparente.
    context: context,
    builder: (BuildContext context) {
      return RoundPopup3(
        header: CustomText(
          text: AppLocalizations.of(context)!
              .custom_reservation_dialog_title_text,
          fontSize: 2.5,
          textColor: const Color.fromARGB(255, 35, 167, 255),
        ),
        bodyheight: 220,
        bodywidth: 450,
        body: Column(
          children: [
            CustomText(
              text: AppLocalizations.of(context)!
                  .custom_reservation_dialog_subtitle_text,
              fontSize: 1.5,
              textColor: Colors.black,
            ),
            CustomText(
              text: initialRouteTime,
              fontSize: 2.0,
              textColor: Colors.black,
            ),
            Container(
              width: 50,
              height: 50,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.blue,
              ),
              child: Center(
                child: SvgPicture.asset(
                  "assets/icons/bussinesRoute.svg",
                  width: 30,
                  height: 30,
                  color: Colors.white,
                ),
              ),
            ),
            CustomText(
              text: nameRoute,
              fontSize: 2.0,
              textColor: const Color.fromARGB(255, 35, 167, 255),
            ),
            const SizedBox(height: 10),
            ModifiableSVGWidget(
              svgPath1: "assets/icons/bussinesRoute.svg",
              svgPath2: "assets/icons/bussinesRoute.svg",
              text1: initialRouteName,
              text2: finishRouteName,
              isRequiredDates: true,
              text3: initialRouteTime,
              text4: finishRouteTime,
            ),
          ],
        ),
        showExpanded: false,
      );
    },
  );
}
