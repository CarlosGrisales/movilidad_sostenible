// ignore_for_file: non_constant_identifier_names, depend_on_referenced_packages

import 'package:appimotion_plus/config/l10n/app_localizations.dart';
import 'package:appimotion_plus/ui/widgets/custom_icon_button_img.dart';
import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';
import 'package:appimotion_plus/utils/responsive.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/material.dart';

/// Función `CustomDialog`.
///
/// Muestra un diálogo personalizado con uno o dos botones y contenido estilizado.
///
/// ### Parámetros:
/// - **`context`**: Contexto de la aplicación.
/// - **`sizeFound`**: Tamaño del texto en el diálogo.
/// - **`title`**: Título del diálogo.
/// - **`content`**: Contenido del diálogo.
/// - **`onFirstButtonPressed`**: Acción al presionar el primer botón.
/// - **`onSecondButtonPressed`**: Acción al presionar el segundo botón (opcional).
/// - **`showTwoButtons`**: Indica si se deben mostrar dos botones (por defecto `true`).
CustomDialog(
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
    barrierColor: const Color.fromRGBO(0, 38, 108, 0.6),
    context: context,
    builder: (BuildContext context) {
      return Dialog(
        backgroundColor: Colors.transparent,
        child: SizedBox(
          width: responsive.wp(70),
          height: responsive.hp(70),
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
                  width: responsive.wp(75),
                  height: responsive.hp(35),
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
                      RichText(
                        textAlign: TextAlign.center,
                        text: TextSpan(
                          style: TextStyle(
                              fontSize: responsive.hp(5), color: Colors.black),
                          children: [
                            TextSpan(
                              text: '$title\n',
                              style: GoogleFonts.nunito(
                                  fontWeight: FontWeight.w600,
                                  textStyle: Theme.of(context)
                                      .textTheme
                                      .headlineMedium,
                                  fontSize: responsive.hp(sizeFound),
                                  color: const Color.fromARGB(255, 0, 48, 135)),
                            ),
                            TextSpan(
                              text: content,
                              style: GoogleFonts.nunito(
                                fontWeight: FontWeight.w600,
                                textStyle:
                                    Theme.of(context).textTheme.headlineMedium,
                                fontSize: responsive.hp(sizeFound),
                                color: const Color.fromARGB(255, 35, 167, 255),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 50),
                    ],
                  ),
                ),
              ),
              if (showTwoButtons)
                buttonBody_2(
                  onFirstButtonPressed: onFirstButtonPressed,
                  onSecondButtonPressed: onSecondButtonPressed,
                  context: context,
                ),
              if (!showTwoButtons)
                buttonBody_1(
                  onFirstButtonPressed: onFirstButtonPressed,
                  context: context,
                ),
            ],
          ),
        ),
      );
    },
  );
}

/// Función `buttonBody_2`.
///
/// Muestra dos botones ("Sí" y "No") en el diálogo.
///
/// ### Parámetros:
/// - **`onFirstButtonPressed`**: Acción al presionar el botón "No".
/// - **`onSecondButtonPressed`**: Acción al presionar el botón "Sí".
/// - **`context`**: Contexto de la aplicación.
Widget buttonBody_2({
  required VoidCallback onFirstButtonPressed,
  required VoidCallback? onSecondButtonPressed,
  required BuildContext context,
}) {
  final Responsive responsive = Responsive.fromContext(context);

  return Stack(
    alignment: Alignment.center,
    children: <Widget>[
      Positioned(
        top: responsive.hp(48),
        left: responsive.wp(20),
        child: const CustomText(
          isBold: true,
          text: 'No',
          fontSize: 1.5,
          textColor: Color.fromARGB(255, 148, 150, 149),
          textAlign: TextAlign.center,
        ),
      ),
      Positioned(
        top: responsive.hp(49),
        left: responsive.wp(13),
        child: CustomIconButtonImg(
          size: responsive.wp(20),
          onPressed: onFirstButtonPressed,
          svgPath: 'assets/icons/Solid_cancel_55.svg',
        ),
      ),
      Positioned(
        top: responsive.hp(48),
        right: responsive.wp(20),
        child: CustomText(
          isBold: true,
          text: AppLocalizations.of(context)!.yes,
          fontSize: 1.5,
          textColor: const Color.fromARGB(255, 148, 150, 149),
          textAlign: TextAlign.center,
        ),
      ),
      Positioned(
        top: responsive.hp(49),
        right: responsive.wp(11),
        child: CustomIconButtonImg(
          size: responsive.wp(20),
          onPressed: onSecondButtonPressed,
          svgPath: 'assets/icons/Solid_check_55.svg',
        ),
      ),
    ],
  );
}

/// Función `buttonBody_1`.
///
/// Muestra un único botón en el diálogo.
///
/// ### Parámetros:
/// - **`onFirstButtonPressed`**: Acción al presionar el botón.
/// - **`context`**: Contexto de la aplicación.
Widget buttonBody_1({
  required VoidCallback onFirstButtonPressed,
  required BuildContext context,
}) {
  final Responsive responsive = Responsive.fromContext(context);
  return Positioned(
    top: responsive.hp(47),
    child: CustomIconButtonImg(
      size: responsive.wp(20),
      onPressed: onFirstButtonPressed,
      svgPath: 'assets/icons/Solid_cancel_55.svg',
    ),
  );
}

/// Widget `buttonBodyCheck`.
///
/// Muestra un único botón de confirmación en el diálogo.
///
/// ### Parámetros:
/// - **`onFirstButtonPressed`**: Acción que se ejecutará al presionar el botón.
/// - **`context`**: Contexto de la aplicación.
Widget buttonBodyCheck({
  required VoidCallback onFirstButtonPressed,
  required BuildContext context,
}) {
  final Responsive responsive = Responsive.fromContext(context);
  return Stack(
    alignment: Alignment.center,
    children: <Widget>[
      Positioned(
        top: responsive.hp(50),
        child: CustomIconButtonImg(
          size: responsive.wp(20),
          onPressed: onFirstButtonPressed,
          svgPath: 'assets/icons/Solid_check_55.svg',
        ),
      ),
    ],
  );
}

/// Función `CustomDialogPermisos`.
///
/// Muestra un diálogo personalizado con un botón de confirmación y contenido estilizado.
///
/// ### Parámetros:
/// - **`context`**: Contexto de la aplicación.
/// - **`sizeFound`**: Tamaño del texto en el diálogo.
/// - **`title`**: Título del diálogo.
/// - **`content`**: Contenido del diálogo.
/// - **`onFirstButtonPressed`**: Acción al presionar el botón de confirmación.
/// - **`onSecondButtonPressed`**: Acción al presionar un segundo botón (opcional).
/// - **`showTwoButtons`**: Indica si se deben mostrar dos botones (por defecto `true`).
void CustomDialogPermisos(
  BuildContext context, {
  required double sizeFound,
  required String title,
  required String content,
  required VoidCallback onFirstButtonPressed,
  VoidCallback? onSecondButtonPressed,
  bool showTwoButtons = true,
}) {
  final Responsive responsive = Responsive.fromContext(context);
  showDialog(
    barrierColor: const Color.fromRGBO(0, 38, 108, 0.6),
    context: context,
    builder: (BuildContext context) {
      return Dialog(
        backgroundColor: Colors.transparent,
        child: SizedBox(
          width: responsive.wp(70),
          height: responsive.hp(70),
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
                  width: responsive.wp(75),
                  height: responsive.hp(55),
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
                      SingleChildScrollView(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: RichText(
                            textAlign: TextAlign.center,
                            text: TextSpan(
                              style: TextStyle(
                                  fontSize: responsive.hp(5),
                                  color: Colors.black),
                              children: [
                                TextSpan(
                                  text: '$title\n',
                                  style: GoogleFonts.nunito(
                                    fontWeight: FontWeight.bold,
                                    textStyle: Theme.of(context)
                                        .textTheme
                                        .headlineMedium,
                                    fontSize: responsive.hp(sizeFound),
                                    color:
                                        const Color.fromARGB(255, 0, 48, 135),
                                  ),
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
                                        const Color.fromARGB(255, 0, 48, 135),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 60),
                    ],
                  ),
                ),
              ),
              buttonBodyCheck(
                onFirstButtonPressed: onFirstButtonPressed,
                context: context,
              ),
            ],
          ),
        ),
      );
    },
  );
}
