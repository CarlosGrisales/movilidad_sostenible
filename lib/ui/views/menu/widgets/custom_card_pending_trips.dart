import 'package:appimotion_plus/config/l10n/app_localizations.dart';
import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';
import 'package:appimotion_plus/utils/responsive.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart' show SvgPicture;

/// Clase `CustomCardPendingTrips`.
///
/// Este widget representa una tarjeta personalizada para mostrar viajes pendientes.
/// Incluye botones para aceptar o rechazar un viaje, junto con información relevante como título, dirección y fecha.
///
/// ### Características:
/// - Muestra información del viaje pendiente, como título, subtítulo, dirección y fecha.
/// - Incluye botones para aceptar (iniciar) o rechazar (cancelar) el viaje.
/// - Utiliza un diseño limpio y estilizado con un `Card` y elementos interactivos.
///
/// ### Parámetros:
/// - **`mainTitle`**: Título principal del viaje (obligatorio).
/// - **`subtitle`**: Subtítulo del viaje (obligatorio).
/// - **`address`**: Dirección del viaje (obligatorio).
/// - **`date`**: Fecha del viaje (obligatorio).
/// - **`buttontype`**: Tipo de botón (opcional, por defecto `3`).
/// - **`width`**: Ancho de la tarjeta (opcional, por defecto `300`).
/// - **`height`**: Altura de la tarjeta (opcional, por defecto `290`).
/// - **`fontSizeSub`**: Tamaño de fuente del subtítulo (opcional, por defecto `1.5`).
/// - **`colorIcon`**: Color del ícono (opcional, por defecto `Colors.grey`).
/// - **`iconLending`**: Indica si se muestra un ícono de préstamo (obligatorio).
/// - **`onStart`**: Función que se ejecuta al aceptar el viaje (obligatorio).
/// - **`onDelete`**: Función que se ejecuta al rechazar el viaje (obligatorio).
class CustomCardPendingTrips extends StatefulWidget {
  final int buttontype;
  final double width;
  final double height;
  final bool iconLending;
  final double fontSizeSub;
  final String mainTitle;
  final String subtitle;
  final String address;
  final String date;
  final Color colorIcon;

  final Function onStart;
  final Function onDelete;

  /// Constructor de la clase `CustomCardPendingTrips`.
  ///
  /// ### Parámetros:
  /// - **`mainTitle`**: Título principal del viaje (obligatorio).
  /// - **`subtitle`**: Subtítulo del viaje (obligatorio).
  /// - **`address`**: Dirección del viaje (obligatorio).
  /// - **`date`**: Fecha del viaje (obligatorio).
  /// - **`buttontype`**: Tipo de botón (opcional, por defecto `3`).
  /// - **`width`**: Ancho de la tarjeta (opcional, por defecto `300`).
  /// - **`height`**: Altura de la tarjeta (opcional, por defecto `290`).
  /// - **`fontSizeSub`**: Tamaño de fuente del subtítulo (opcional, por defecto `1.5`).
  /// - **`colorIcon`**: Color del ícono (opcional, por defecto `Colors.grey`).
  /// - **`iconLending`**: Indica si se muestra un ícono de préstamo (obligatorio).
  /// - **`onStart`**: Función que se ejecuta al aceptar el viaje (obligatorio).
  /// - **`onDelete`**: Función que se ejecuta al rechazar el viaje (obligatorio).
  const CustomCardPendingTrips(
      {Key? key,
      required this.mainTitle,
      required this.subtitle,
      required this.address,
      required this.date,
      this.buttontype = 3,
      this.width = 300,
      this.height = 290,
      this.fontSizeSub = 1.5,
      this.colorIcon = Colors.grey,
      required this.iconLending,
      required this.onStart,
      required this.onDelete})
      : super(key: key);

  @override
  State<CustomCardPendingTrips> createState() => _CustomCardPendingTripsState();
}

class _CustomCardPendingTripsState extends State<CustomCardPendingTrips> {
  @override
  Widget build(BuildContext context) {
    final Responsive responsive = Responsive.fromContext(context);
    /*final TripSharedUsersController _tripSharedController =
        TripSharedUsersController();*/

    double buttonTop = responsive.hp(20);
    double textTop = responsive.hp(19);
    double buttonLeft = responsive.wp(12);
    double buttonRight = responsive.wp(12);
    double texLeft = responsive.wp(15);
    double textRight = responsive.wp(19);

    // Calcula la posición del botón de rechazar
    /// double rejectButtonTop = responsive.hp(12); se comenta ya que se valida que no se esta usando

    return SizedBox(
      width: widget.width,
      height: widget.height,
      child: Stack(
        alignment: Alignment.topCenter,
        children: [
          Card(
            margin: const EdgeInsets.only(bottom: 60),
            shape: RoundedRectangleBorder(
              side: const BorderSide(color: Colors.blue, width: 1),
              borderRadius: BorderRadius.circular(45),
            ),
            elevation: 6,
            child: Container(
              alignment: Alignment.topLeft,
              width: widget.width,
              height: widget.height,
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: Colors.blue, width: 1),
                borderRadius: BorderRadius.circular(45),
              ),
              child: Container(
                height: 170,
                width: double.infinity,
                margin: const EdgeInsets.only(left: 5),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Icono de usuario
                      ClipOval(
                        child: Image.asset(
                          "assets/images/perfil.png",
                          width: 60,
                          height: 60,
                          fit: BoxFit.cover,
                        ),
                      ),

                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomText(
                              text: widget.mainTitle,
                              isBold: true,
                              fontSize: 2.6,
                              textAlign: TextAlign.left,
                            ),
                            CustomText(
                              text: widget.subtitle,
                              fontSize: widget.fontSizeSub,
                              textAlign: TextAlign.start,
                              maxLines: null,
                              // Espacio entre líneas
                            ),
                            CustomText(
                              text: widget.address,
                              fontSize: widget.fontSizeSub,
                              textAlign: TextAlign.start,
                            ),
                            CustomText(
                              text: widget.date,
                              fontSize: widget.fontSizeSub,
                              textAlign: TextAlign.start,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          Stack(
            alignment: Alignment.center,
            children: <Widget>[
              // Botón de rechazar
              Positioned(
                top: textTop,
                left: texLeft,
                child: CustomText(
                  isBold: true,
                  text: AppLocalizations.of(context)!.cancel,
                  fontSize: 1.5,
                  textColor: const Color.fromARGB(255, 57, 56, 56),
                  textAlign: TextAlign.center,
                ),
              ),
              Positioned(
                  top: buttonTop,
                  left: buttonLeft,
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        widget.onDelete();
                      });
                    },
                    child: SizedBox(
                      width: responsive.wp(22),
                      height: responsive.wp(22),
                      child: SvgPicture.asset(
                        'assets/icons/Solid_cancel_55.svg',
                        fit: BoxFit.cover,
                      ),
                    ),
                  )),
              // Botón de aceptar
              Positioned(
                top: textTop,
                right: textRight,
                child: CustomText(
                  isBold: true,
                  text: AppLocalizations.of(context)!.start,
                  fontSize: 1.5,
                  textColor: const Color.fromARGB(255, 57, 56, 56),
                  textAlign: TextAlign.center,
                ),
              ),
              Positioned(
                  top: buttonTop,
                  right: buttonRight,
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        widget.onStart();
                      });
                    },
                    child: SizedBox(
                      width: responsive.wp(22),
                      height: responsive.wp(22),
                      child: SvgPicture.asset(
                        'assets/icons/Solid_check_55.svg',
                        fit: BoxFit.cover,
                      ),
                    ),
                  )),
            ],
          )
        ],
      ),
    );
  }
}
