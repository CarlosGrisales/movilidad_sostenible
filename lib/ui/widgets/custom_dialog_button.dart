import 'package:appimotion_plus/config/l10n/app_localizations.dart';
import 'package:appimotion_plus/ui/widgets/custom_icon_button_img.dart';
import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';
import 'package:appimotion_plus/utils/responsive.dart';
import 'package:flutter/material.dart';

/// Clase `CustomDialogButton`.
///
/// Este widget personalizado representa un conjunto de botones estilizados que se utilizan en diálogos personalizados.
/// Es útil para mostrar opciones de confirmación, como "Sí" y "No", con íconos asociados.
///
/// ### Características:
/// - Muestra dos botones con texto e íconos personalizados.
/// - Totalmente adaptable a diferentes tamaños de pantalla mediante el uso de un diseño responsivo.
///
/// ### Parámetros:
/// - **`onFirstButtonPressed`**: Acción que se ejecutará al presionar el primer botón (opcional).
/// - **`onSecondButtonPressed`**: Acción que se ejecutará al presionar el segundo botón (opcional).
class CustomDialogButton extends StatelessWidget {
  /// Acción que se ejecutará al presionar el primer botón.
  final VoidCallback? onFirstButtonPressed;

  /// Acción que se ejecutará al presionar el segundo botón.
  final VoidCallback? onSecondButtonPressed;

  /// Constructor de la clase `CustomDialogButton`.
  ///
  /// ### Parámetros:
  /// - **`onFirstButtonPressed`**: Acción que se ejecutará al presionar el primer botón (opcional).
  /// - **`onSecondButtonPressed`**: Acción que se ejecutará al presionar el segundo botón (opcional).
  const CustomDialogButton({
    super.key,
    this.onFirstButtonPressed,
    this.onSecondButtonPressed,
  });

  @override
  Widget build(BuildContext context) {
    final Responsive responsive = Responsive.fromContext(context);
    return Stack(
      alignment: Alignment.center,
      children: <Widget>[
        Positioned(
          top: responsive.wp(90),
          left: responsive.hp(8.5),
          child: const CustomText(
            isBold: true,
            text: 'No',
            fontSize: 1.5,
            textColor: Color.fromARGB(255, 148, 150, 149),
            textAlign: TextAlign.center,
          ),
        ),
        Positioned(
          top: responsive.wp(92),
          right: responsive.wp(40),
          child: CustomIconButtonImg(
            size: responsive.wp(20),
            onPressed: onFirstButtonPressed,
            svgPath: 'assets/icons/Solid_cancel_55.svg',
          ),
        ),
        Positioned(
          top: responsive.wp(90),
          right: responsive.hp(8.5),
          child: CustomText(
            isBold: true,
            text: AppLocalizations.of(context)!.yes,
            fontSize: 1.5,
            textColor: const Color.fromARGB(255, 148, 150, 149),
            textAlign: TextAlign.center,
          ),
        ),
        Positioned(
          top: responsive.wp(92),
          left: responsive.wp(42),
          child: CustomIconButtonImg(
            size: responsive.wp(20),
            onPressed: onSecondButtonPressed,
            svgPath: 'assets/icons/Solid_check_55.svg',
          ),
        ),
      ],
    );
  }
}
