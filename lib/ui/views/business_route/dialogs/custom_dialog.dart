import 'package:flutter/material.dart';
import 'package:appimotion_plus/utils/responsive.dart';
import 'package:appimotion_plus/ui/widgets/custom_dialog_button.dart';
import 'package:appimotion_plus/ui/widgets/custom_icon_button_img.dart';
import 'package:google_fonts/google_fonts.dart';

/// Función `customDialog`.
///
/// Muestra un diálogo personalizado con uno o dos botones y contenido estilizado.
///
/// ### Características:
/// - Muestra un título y un contenido estilizado en el centro del diálogo.
/// - Admite uno o dos botones, dependiendo del valor de `showTwoButtons`.
/// - Personaliza el diseño del diálogo con bordes redondeados y colores específicos.
///
/// ### Parámetros:
/// - **`context`**: Contexto de la aplicación.
/// - **`sizeFound`**: Tamaño del texto en el diálogo.
/// - **`title`**: Título del diálogo (obligatorio).
/// - **`content`**: Contenido del diálogo (obligatorio).
/// - **`onFirstButtonPressed`**: Acción al presionar el primer botón (obligatorio).
/// - **`onSecondButtonPressed`**: Acción al presionar el segundo botón (opcional).
/// - **`showTwoButtons`**: Indica si se deben mostrar dos botones (por defecto `true`).
void customDialog(
  BuildContext context, {
  required sizeFound,
  required String title,
  required String content,
  required VoidCallback onFirstButtonPressed,
  VoidCallback? onSecondButtonPressed,
  bool showTwoButtons = true,
}) {
  final Responsive responsive = Responsive.fromContext(context);
  showDialog(
    barrierColor:
        const Color.fromRGBO(0, 38, 108, 0.6), // Fondo semitransparente.
    context: context,
    builder: (BuildContext context) {
      return Dialog(
        backgroundColor: Colors.transparent, // Fondo transparente del diálogo.
        child: SizedBox(
          width: responsive.wp(72),
          height: responsive.hp(74),
          child: Stack(
            alignment: Alignment.center,
            children: [
              Card(
                shape: RoundedRectangleBorder(
                  side: const BorderSide(
                      color: Color.fromARGB(255, 35, 167, 255), width: 2),
                  borderRadius: BorderRadius.circular(45),
                ),
                elevation: 6,
                child: Container(
                  width: responsive.wp(80),
                  height: responsive.hp(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(
                        color: const Color.fromARGB(255, 35, 167, 255),
                        width: 1),
                    borderRadius: BorderRadius.circular(45),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: RichText(
                          textAlign: TextAlign.center,
                          text: TextSpan(
                            style: TextStyle(
                                fontSize: responsive.hp(4),
                                color: Colors.black),
                            children: [
                              TextSpan(
                                text: '$title\n',
                                style: GoogleFonts.nunito(
                                    fontWeight: FontWeight.w600,
                                    textStyle: Theme.of(context)
                                        .textTheme
                                        .headlineMedium,
                                    fontSize: responsive.hp(sizeFound),
                                    color:
                                        const Color.fromARGB(255, 0, 48, 135)),
                              ),
                              TextSpan(
                                text: content,
                                style: GoogleFonts.nunito(
                                  fontWeight: FontWeight.w600,
                                  textStyle: Theme.of(context)
                                      .textTheme
                                      .headlineMedium,
                                  fontSize: responsive.hp(sizeFound),
                                  color:
                                      const Color.fromARGB(255, 35, 167, 255),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
              if (showTwoButtons)
                CustomDialogButton(
                  onFirstButtonPressed: onFirstButtonPressed,
                  onSecondButtonPressed: onSecondButtonPressed,
                ),
              if (!showTwoButtons)
                Stack(
                  alignment: Alignment.center,
                  children: <Widget>[
                    Positioned(
                      top: responsive.hp(47),
                      child: CustomIconButtonImg(
                        size: responsive.wp(20),
                        onPressed: onFirstButtonPressed,
                        svgPath: 'assets/icons/Solid_cancel_55.svg',
                      ),
                    ),
                  ],
                ),
            ],
          ),
        ),
      );
    },
  );
}
