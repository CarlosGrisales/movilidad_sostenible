import 'package:appimotion_plus/config/l10n/app_localizations.dart';
import 'package:appimotion_plus/ui/views/telecommuting/widgets/custom_gradient.dart';
import 'package:appimotion_plus/ui/views/telecommuting/widgets/custom_modifiable_svg.dart';
import 'package:appimotion_plus/ui/views/telecommuting/widgets/custom_pop_up_dialog.dart';
import 'package:appimotion_plus/ui/views/telecommuting/widgets/custom_telework_report.dart';
import 'package:flutter/material.dart';

/// Clase `DialogsTelecommuting`.
///
/// Esta clase proporciona un diálogo personalizado para reportar teletrabajo, mostrando información como la hora actual y los horarios de inicio y fin seleccionados.
///
/// ### Características:
/// - Muestra un diálogo con un encabezado, cuerpo y detalles.
/// - Permite formatear y mostrar las horas seleccionadas.
/// - Incluye un botón para cerrar el diálogo.
///
/// ### Ejemplo de uso:
/// ```dart
/// DialogsTelecommuting(context).showTelecommutingCreate(
///   currentTime: "10:00 AM",
///   startTime: TimeOfDay(hour: 9, minute: 0),
///   endTime: TimeOfDay(hour: 17, minute: 0),
/// );
/// ```

class DialogsTelecommuting {
  /// Contexto de la aplicación.
  final BuildContext context;

  /// Constructor de la clase `DialogsTelecommuting`.
  DialogsTelecommuting(this.context);

  /// Muestra un diálogo para crear un reporte de teletrabajo.
  ///
  /// - [currentTime]: Hora actual en formato de texto.
  /// - [startTime]: Hora de inicio seleccionada.
  /// - [endTime]: Hora de fin seleccionada.
  void showTelecommutingCreate(
      String currentTime, TimeOfDay? startTime, TimeOfDay? endTime) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return RoundPopupDialog(
          header: TeleworkReportWidget(
            todayText: AppLocalizations.of(context)!.today,
            dynamicText: currentTime,
          ),
          body: ModifiableSVGWidget(
            svgPath1: 'assets/icons/Telecommuting.svg',
            svgPath2: 'assets/icons/Telecommuting.svg',
            text1: AppLocalizations.of(context)!.begin,
            text2: AppLocalizations.of(context)!.finish,
            text3: startTime != null ? _formatTime(startTime) : "",
            text4: endTime != null ? _formatTime(endTime) : "",
            isRequiredDates: true,
          ),
          details: const GradientContainer(
            height: 4,
            width: 136,
          ),
          onPressed: () {
            Navigator.pop(context);
            Navigator.pop(context);
          },
        );
      },
    );
  }

  /// Formatea un objeto `TimeOfDay` en una cadena legible.
  ///
  /// - [time]: Hora a formatear.
  /// - Devuelve la hora en formato `hh:mm AM/PM`.
  String _formatTime(TimeOfDay time) {
    String period = 'AM';
    int hour = time.hourOfPeriod;
    if (time.period == DayPeriod.pm) {
      period = 'PM';
    }
    if (hour == 0) {
      hour = 12;
    }
    return "$hour:${time.minute.toString().padLeft(2, '0')} $period";
  }
}
