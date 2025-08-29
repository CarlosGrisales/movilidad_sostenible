import 'package:flutter/material.dart';
import 'package:appimotion_plus/config/l10n/app_localizations.dart';

/// Clase `RestHoursFormField`.
///
/// Este widget representa un campo de formulario para ingresar las horas de descanso.
///
/// ### Características:
/// - Permite al usuario ingresar un número que representa las horas de descanso.
/// - Notifica los cambios en el valor ingresado mediante un callback.
/// - Ajusta dinámicamente el ancho del campo de texto según el tamaño del contenedor.
///
class RestHoursFormField extends StatelessWidget {
  final int restHours;
  final ValueChanged<int> onChanged;

  const RestHoursFormField({
    Key? key,
    required this.restHours,
    required this.onChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final textFieldWidth = constraints.maxWidth * 0.7;

        return SizedBox(
          width: textFieldWidth,
          child: TextFormField(
            decoration: InputDecoration(
              labelText: AppLocalizations.of(context)!.hoursofrest,
              contentPadding: const EdgeInsets.symmetric(horizontal: 1.0),
            ),
            keyboardType: TextInputType.number,
            onChanged: (value) {
              final parsedValue = int.tryParse(value) ?? 0;
              onChanged(parsedValue);
            },
          ),
        );
      },
    );
  }
}
