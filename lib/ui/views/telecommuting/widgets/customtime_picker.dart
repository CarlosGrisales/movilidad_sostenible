import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

/// Clase `CustomTimePicker`.
///
/// Este widget permite al usuario seleccionar una hora utilizando un `CupertinoDatePicker`.
///
/// ### Características:
/// - Muestra un título personalizado.
/// - Permite seleccionar una hora con intervalos de 5 minutos.
/// - Puede habilitarse o deshabilitarse según la necesidad.
///

class CustomTimePicker extends StatelessWidget {
  final String label;
  final TimeOfDay? selectedTime;
  final void Function(TimeOfDay) onTimeSelected;
  final bool enabled;

  const CustomTimePicker({
    super.key,
    required this.label,
    required this.selectedTime,
    required this.onTimeSelected,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    final currentTime = TimeOfDay.now();
    final initialTime = selectedTime ?? currentTime;
    final adjustedMinutes =
        (initialTime.minute / 5).round() * 5; // Redondear a múltiplo de 5

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Center(
          child: CustomText(
            text: label,
            fontSize: 2.0,
            isBold: true,
            textColor: const Color(0xFF003087),
          ),
        ),
        const SizedBox(height: 5),
        AbsorbPointer(
          absorbing: !enabled, // Deshabilitar interacción si `enabled` es false
          child: Opacity(
            opacity:
                enabled ? 1.0 : 0.5, // Reducir opacidad si está deshabilitado
            child: SizedBox(
              height: 100,
              child: CupertinoDatePicker(
                mode: CupertinoDatePickerMode.time,
                initialDateTime: DateTime(
                  DateTime.now().year,
                  DateTime.now().month,
                  DateTime.now().day,
                  initialTime.hour,
                  adjustedMinutes,
                ),
                minuteInterval: 5, // Intervalo de minutos
                onDateTimeChanged: (DateTime newDateTime) {
                  if (enabled) {
                    onTimeSelected(TimeOfDay.fromDateTime(newDateTime));
                  }
                },
              ),
            ),
          ),
        ),
      ],
    );
  }
}
