import 'package:flutter/material.dart';
import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:appimotion_plus/config/l10n/app_localizations.dart';

/// Clase `TeleworkReportWidget`.
///
/// Este widget muestra un diseño personalizado para reportar teletrabajo, incluyendo un mensaje, un ícono y detalles como la fecha actual.
///
/// ### Características:
/// - Muestra un mensaje de confirmación de reporte de teletrabajo.
/// - Incluye un ícono representativo de teletrabajo.
/// - Presenta la fecha actual y un texto dinámico.
///

class TeleworkReportWidget extends StatelessWidget {
  final String todayText;
  final String dynamicText;

  const TeleworkReportWidget({
    Key? key,
    required this.todayText,
    required this.dynamicText,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Center(
          child: CustomText(
            text: "¡${AppLocalizations.of(context)!.youreportedremotework}!",
            fontSize: 2.4,
            isBold: true,
            textColor: const Color(0xFF0099FF),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(left: 12, right: 12, top: 8),
          child: Container(
            width: 44,
            height: 44,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.blue,
            ),
            child: Center(
              child: SvgPicture.asset(
                'assets/icons/Telecommuting.svg',
                width: 23,
                height: 22,
                colorFilter: const ColorFilter.mode(
                  Colors.white,
                  BlendMode.srcIn,
                ),
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(left: 12, right: 12, top: 8),
          child: CustomText(
            text: AppLocalizations.of(context)!.today,
            fontSize: 2.0,
            textColor: Colors.blue,
            isBold: true,
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(left: 12, right: 12, top: 8),
          child: CustomText(
            text: dynamicText,
            fontSize: 1.5,
            textColor: const Color.fromARGB(148, 150, 149, 1),
            textAlign: TextAlign.justify,
            isBold: true,
          ),
        ),
      ],
    );
  }
}
