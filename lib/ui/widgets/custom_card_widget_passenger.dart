import 'package:flutter/material.dart';
import 'package:appimotion_plus/config/l10n/app_localizations.dart';

/// Clase `CustomCardWidgetPassenger`.
///
/// Este widget personalizado representa una tarjeta estilizada que se utiliza para mostrar información
/// relacionada con un pasajero. Incluye un encabezado, un cuerpo y detalles adicionales, junto con un botón de acción.
///
/// ### Características:
/// - Muestra una tarjeta con bordes redondeados y un diseño limpio.
/// - Incluye un encabezado, un cuerpo y una sección de detalles personalizables.
/// - Proporciona un botón de acción en la parte inferior.
/// - Totalmente adaptable a diferentes tamaños de contenido.
///
/// ### Parámetros:
/// - **`header`**: Widget que se mostrará como encabezado de la tarjeta (opcional).
/// - **`headerheight`**: Altura del encabezado (opcional).
/// - **`headerwidth`**: Ancho del encabezado (opcional).
/// - **`body`**: Widget que se mostrará como contenido principal de la tarjeta (opcional).
/// - **`bodyheight`**: Altura del cuerpo (opcional).
/// - **`bodywidth`**: Ancho del cuerpo (opcional).
/// - **`details`**: Widget que se mostrará como detalles adicionales de la tarjeta (opcional).
/// - **`detailsheight`**: Altura de la sección de detalles (opcional).
/// - **`detailswidth`**: Ancho de la sección de detalles (opcional).
/// - **`onPressed`**: Acción que se ejecutará al presionar el botón de acción (obligatorio).
class CustomCardWidgetPassenger extends StatelessWidget {
  /// Widget que se mostrará como encabezado de la tarjeta.
  final Widget? header;

  /// Altura del encabezado.
  final double? headerheight;

  /// Ancho del encabezado.
  final double? headerwidth;

  /// Widget que se mostrará como contenido principal de la tarjeta.
  final Widget? body;

  /// Altura del cuerpo.
  final double? bodyheight;

  /// Ancho del cuerpo.
  final double? bodywidth;

  /// Widget que se mostrará como detalles adicionales de la tarjeta.
  final Widget? details;

  /// Altura de la sección de detalles.
  final double? detailsheight;

  /// Ancho de la sección de detalles.
  final double? detailswidth;

  /// Acción que se ejecutará al presionar el botón de acción.
  final VoidCallback onPressed;

  /// Constructor de la clase `CustomCardWidgetPassenger`.
  const CustomCardWidgetPassenger({
    Key? key,
    this.header,
    this.headerheight,
    this.headerwidth,
    this.body,
    this.bodyheight,
    this.bodywidth,
    this.details,
    this.detailsheight,
    this.detailswidth,
    required this.onPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 400,
      height: 300,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Card(
            shape: RoundedRectangleBorder(
              side: const BorderSide(color: Colors.blue, width: 1),
              borderRadius: BorderRadius.circular(45),
            ),
            elevation: 6,
            child: Container(
              height: 245,
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: Colors.blue, width: 1),
                borderRadius: BorderRadius.circular(45),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 15, top: 8),
                        child: ClipOval(
                          child: Image.asset(
                            "assets/images/perfil.png",
                            width: 60,
                            height: 60,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      Expanded(
                        child: SizedBox(
                          height: headerheight,
                          width: headerwidth,
                          child: header,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: bodyheight,
                    width: bodywidth,
                    child: body,
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    height: detailsheight,
                    width: detailswidth,
                    child: details,
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            right: 35,
            bottom: 10,
            child: CustomButtonForm(
              height: 30,
              width: 136,
              colorButton: const Color(0xFF003087),
              buttonText: AppLocalizations.of(context)!
                  .custom_card_bus_list_view_route_text,
              textColor: Colors.white,
              onPressed: onPressed,
            ),
          ),
        ],
      ),
    );
  }
}

/// Clase `CustomButtonForm`.
///
/// Este widget personalizado representa un botón estilizado que se utiliza dentro de la tarjeta.
/// Es útil para proporcionar una acción específica, como navegar o confirmar.
///
/// ### Parámetros:
/// - **`height`**: Altura del botón (obligatorio).
/// - **`width`**: Ancho del botón (obligatorio).
/// - **`colorButton`**: Color de fondo del botón (obligatorio).
/// - **`buttonText`**: Texto que se mostrará en el botón (obligatorio).
/// - **`textColor`**: Color del texto del botón (obligatorio).
/// - **`onPressed`**: Acción que se ejecutará al presionar el botón (opcional).
class CustomButtonForm extends StatelessWidget {
  /// Altura del botón.
  final double height;

  /// Ancho del botón.
  final double width;

  /// Color de fondo del botón.
  final Color colorButton;

  /// Texto que se mostrará en el botón.
  final String buttonText;

  /// Color del texto del botón.
  final Color textColor;

  /// Acción que se ejecutará al presionar el botón.
  final VoidCallback? onPressed;

  /// Constructor de la clase `CustomButtonForm`.
  const CustomButtonForm({
    Key? key,
    required this.height,
    required this.width,
    required this.colorButton,
    required this.buttonText,
    required this.textColor,
    this.onPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: width,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: colorButton,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
        child: Text(
          buttonText,
          style: TextStyle(
            color: textColor,
          ),
        ),
      ),
    );
  }
}
