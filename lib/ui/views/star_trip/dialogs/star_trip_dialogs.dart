import 'package:appimotion_plus/ui/widgets/custom_dialog_button.dart';
import 'package:appimotion_plus/ui/widgets/custom_icon_button_img.dart';
import 'package:appimotion_plus/utils/responsive.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Función `customDialog`.
///
/// Esta función muestra un diálogo personalizado con uno o dos botones, diseñado para adaptarse a diferentes tamaños de pantalla.
///
/// ### Características:
/// - Muestra un diálogo con un título y contenido personalizados.
/// - Permite incluir uno o dos botones con acciones específicas.
/// - Personaliza el diseño del diálogo con bordes redondeados y colores específicos.
///
/// ### Parámetros:
/// - **`context`**: Contexto de la aplicación.
/// - **`sizeFound`**: Tamaño del texto del título y contenido.
/// - **`title`**: Título del diálogo.
/// - **`content`**: Contenido del diálogo.
/// - **`onFirstButtonPressed`**: Acción al presionar el primer botón.
/// - **`onSecondButtonPressed`** *(opcional)*: Acción al presionar el segundo botón.
/// - **`showTwoButtons`** *(opcional)*: Indica si se deben mostrar uno o dos botones (por defecto, `true`).
///
/// ### Ejemplo de uso:
/// ```dart
/// customDialog(
///   context,
///   sizeFound: 4.0,
///   title: "Confirmación",
///   content: "¿Estás seguro de continuar?",
///   onFirstButtonPressed: () {
///     print("Primera acción ejecutada");
///   },
///   onSecondButtonPressed: () {
///     print("Segunda acción ejecutada");
///   },
///   showTwoButtons: true,
/// );
/// ```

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
                                fontSize: responsive.hp(5),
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
                        const SizedBox(
                          height: 50,
                        )
                      ],
                    ),
                  )),
              if (showTwoButtons)
                CustomDialogButton(
                  onFirstButtonPressed: onFirstButtonPressed,
                  onSecondButtonPressed: onSecondButtonPressed,
                ),
              if (showTwoButtons != true)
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
                )
            ],
          ),
        ),
      );
    },
  );
}
