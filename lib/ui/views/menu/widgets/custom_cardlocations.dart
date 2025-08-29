import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';
import 'package:appimotion_plus/utils/responsive.dart';
import 'package:flutter/material.dart';

/// Clase `CustomCardlocations`.
///
/// Este widget representa una tarjeta personalizada para mostrar información de ubicaciones.
/// Incluye un ícono de ubicación, un título (`ruta`) y una dirección (`adress`).
///
/// ### Características:
/// - Muestra un diseño limpio y estilizado con un `Card`.
/// - Incluye un ícono de ubicación y texto con estilo.
/// - Utiliza un diseño responsivo para adaptarse a diferentes tamaños de pantalla.
///
/// ### Parámetros:
/// - **`ruta`**: Nombre de la ruta o ubicación (obligatorio).
/// - **`adress`**: Dirección asociada a la ubicación (obligatorio).
class CustomCardlocations extends StatefulWidget {
  /// Nombre de la ruta o ubicación.
  final String ruta;

  /// Dirección asociada a la ubicación.
  final String adress;

  /// Constructor de la clase `CustomCardlocations`.
  ///
  /// ### Parámetros:
  /// - **`ruta`**: Nombre de la ruta o ubicación (obligatorio).
  /// - **`adress`**: Dirección asociada a la ubicación (obligatorio).
  const CustomCardlocations(
      {Key? key, required this.ruta, required this.adress})
      : super(key: key);

  @override
  _CustomCardlocationsState createState() => _CustomCardlocationsState();
}

class _CustomCardlocationsState extends State<CustomCardlocations> {
  @override
  Widget build(BuildContext context) {
    final Responsive responsive = Responsive.fromContext(context);
    return Center(
      child: SizedBox(
        width: 400,
        height: responsive.wp(17),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Card(
              shape: RoundedRectangleBorder(
                side: const BorderSide(color: Colors.blue, width: 1),
                borderRadius: BorderRadius.circular(40),
              ),
              child: Container(
                width: 380,
                height: responsive.wp(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: Colors.blue, width: 1),
                  borderRadius: BorderRadius.circular(40),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(height: responsive.wp(1)),
                    Row(
                      children: [
                        SizedBox(width: responsive.wp(2)),
                        Icon(
                          Icons.location_on,
                          color: Colors.blue,
                          size: responsive.wp(7.5),
                        ),
                        const SizedBox(width: 5),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CustomText(
                                text: widget.ruta,
                                fontSize: responsive.wp(0.35),
                                isBold: true,
                                textColor: const Color(0xFF003087),
                                textAlign: TextAlign.start,
                              ),
                              const SizedBox(width: 20),
                              CustomText(
                                text: widget.adress,
                                fontSize: responsive.wp(0.35),
                                isBold: true,
                                textColor: Colors.blue,
                                textAlign: TextAlign.start,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
