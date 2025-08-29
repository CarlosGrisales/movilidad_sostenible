import 'package:appimotion_plus/controllers/controllers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart' show SvgPicture;
import 'custom_text_style.dart';

/// Clase `CustomButtonSelected`.
///
/// Este widget personalizado representa un botón estilizado que incluye un texto, un ícono y puntos asociados.
/// Es útil para mostrar opciones seleccionables con información adicional, como puntos de recompensa.
///
/// ### Características:
/// - Muestra un botón con un borde azul y bordes redondeados.
/// - Incluye un ícono circular, texto principal y puntos asociados.
/// - Personalizable con una acción al presionar el botón.
class CustomButtonSelected extends StatelessWidget {
  /// Texto que se mostrará en el botón.
  final String buttonText;

  /// Acción que se ejecutará al presionar el botón.
  final VoidCallback? onPressed;

  /// Puntos asociados al vehículo o elemento representado por el botón.
  final double vehiclePoints;

  /// Constructor de la clase `CustomButtonSelected`.
  ///
  /// ### Parámetros:
  /// - **`buttonText`**: Texto que se mostrará en el botón (obligatorio).
  /// - **`onPressed`**: Acción que se ejecutará al presionar el botón (opcional).
  /// - **`vehiclePoints`**: Puntos asociados al vehículo o elemento (obligatorio).
  const CustomButtonSelected({
    Key? key,
    required this.buttonText,
    this.onPressed,
    required this.vehiclePoints,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0),
      child: SizedBox(
        width: double.infinity, // El botón ocupa todo el ancho disponible.
        child: Container(
          decoration: BoxDecoration(
            border: Border.all(color: const Color(0xFF0099FF)), // Borde azul.
            borderRadius: BorderRadius.circular(50.0), // Bordes redondeados.
          ),
          child: OutlinedButton(
            onPressed: onPressed,
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 10),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(50.0),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.blue, // Fondo azul del ícono.
                          ),
                          child: SvgPicture.asset(
                            'assets/icons/camino.svg',
                            fit: BoxFit.contain,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: CustomText(
                            key: const Key('buttonText'),
                            text: buttonText,
                            fontSize: 1.9,
                            textColor: Colors.blue,
                            maxLines: 3,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Column(
                    children: [
                      Row(
                        children: [
                          const CustomText(
                            key: Key('plusText'),
                            text: '+',
                            fontSize: 2.0,
                            isBold: true,
                            textColor: Colors.black,
                          ),
                          CustomText(
                            key: const Key('vehiclePointsText'),
                            text: vehiclePoints.toString(),
                            fontSize: 2.0,
                            isBold: true,
                            textColor: Colors.black,
                          ),
                        ],
                      ),
                      CustomText(
                        key: const Key('pointsText'),
                        text: AppLocalizations.of(context)!.points,
                        fontSize: 1.0,
                        textColor: Colors.black,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
