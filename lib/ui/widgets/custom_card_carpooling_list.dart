import 'package:appimotion_plus/ui/widgets/custom_icon_button_img.dart';
import 'package:appimotion_plus/utils/responsive.dart';
import 'package:flutter/material.dart';

/// Clase `CustomCarCarpoolingList`.
///
/// Este widget personalizado representa una tarjeta estilizada que se utiliza para mostrar información
/// relacionada con el carpooling. Incluye un encabezado, un cuerpo y botones de acción opcionales.
///
/// ### Características:
/// - Muestra una tarjeta con bordes redondeados y un diseño limpio.
/// - Incluye un encabezado y un cuerpo personalizables.
/// - Proporciona botones de acción opcionales para editar, eliminar, chatear o llamar.
/// - Totalmente adaptable a diferentes tamaños de pantalla.
///
/// ### Parámetros:
/// - **`onPressedPri`**: Acción que se ejecutará al presionar el primer botón (opcional).
/// - **`onPressedSec`**: Acción que se ejecutará al presionar el segundo botón (opcional).
/// - **`opcionBotton`**: Indica si se deben mostrar los botones de acción (por defecto `true`).
/// - **`header`**: Widget que se mostrará como encabezado de la tarjeta (opcional, por defecto un texto vacío).
/// - **`body`**: Widget que se mostrará como contenido principal de la tarjeta (opcional, por defecto un texto vacío).
/// - **`width`**: Ancho de la tarjeta en porcentaje de la pantalla (por defecto `83`).
/// - **`height`**: Altura de la tarjeta en porcentaje de la pantalla (por defecto `25`).
/// - **`widthMax`**: Ancho máximo del contenedor que envuelve la tarjeta (por defecto `20`).
/// - **`heightMax`**: Altura máxima del contenedor que envuelve la tarjeta (por defecto `32`).
class CustomCarCarpoolingList extends StatelessWidget {
  /// Acción que se ejecutará al presionar el primer botón.
  final VoidCallback? onPressedPri;

  /// Acción que se ejecutará al presionar el segundo botón.
  final VoidCallback? onPressedSec;

  /// Indica si se deben mostrar los botones de acción.
  final bool opcionBotton;

  /// Widget que se mostrará como contenido principal de la tarjeta.
  final Widget body;

  /// Widget que se mostrará como encabezado de la tarjeta.
  final Widget header;

  /// Ancho de la tarjeta en porcentaje de la pantalla.
  final double width;

  /// Altura de la tarjeta en porcentaje de la pantalla.
  final double height;

  /// Ancho máximo del contenedor que envuelve la tarjeta.
  final double widthMax;

  /// Altura máxima del contenedor que envuelve la tarjeta.
  final double heightMax;

  /// Constructor de la clase `CustomCarCarpoolingList`.
  const CustomCarCarpoolingList({
    super.key,
    this.opcionBotton = true,
    this.onPressedPri,
    this.onPressedSec,
    this.header = const Text(""),
    this.body = const Text(""),
    this.width = 83,
    this.height = 25,
    this.widthMax = 20,
    this.heightMax = 32,
  });

  @override
  Widget build(BuildContext context) {
    final Responsive responsive = Responsive.fromContext(context);
    return SizedBox(
      width: responsive.wp(widthMax),
      height: responsive.hp(heightMax),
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
              width: responsive.wp(width),
              height: responsive.hp(height),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: Colors.blue, width: 1),
                borderRadius: BorderRadius.circular(45),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [header, body],
              ),
            ),
          ),
          if (opcionBotton)
            Positioned(
              top: responsive.hp(23.5),
              left: responsive.wp(53.5),
              child: CustomIconButtonImg(
                onPressed: onPressedPri ?? () {},
                svgPath: 'assets/icons/Line_delete_40.svg',
              ),
            ),
          if (opcionBotton)
            Positioned(
              top: responsive.hp(23.5),
              left: responsive.wp(70.5),
              child: CustomIconButtonImg(
                onPressed: onPressedSec ?? () {},
                svgPath: 'assets/icons/Line_edit_40.svg',
              ),
            ),
          if (!opcionBotton)
            Positioned(
              top: responsive.hp(16.5),
              left: responsive.wp(45.5),
              child: CustomIconButtonImg(
                size: responsive.wp(10),
                onPressed: onPressedPri ?? () {},
                svgPath: 'assets/icons/Solid_chat_40.svg',
              ),
            ),
          if (!opcionBotton)
            Positioned(
              top: responsive.hp(16.5),
              left: responsive.wp(60),
              child: CustomIconButtonImg(
                size: responsive.wp(10),
                onPressed: onPressedSec ?? () {},
                svgPath: 'assets/icons/Solid_call_40.svg',
              ),
            ),
        ],
      ),
    );
  }
}
