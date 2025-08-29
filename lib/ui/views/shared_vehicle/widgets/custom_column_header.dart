import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';
import 'package:flutter/material.dart';

/// Clase `CustomInfoCard`.
///
/// Este widget muestra una tarjeta de información personalizada con un texto principal, un número, un subtítulo y un ícono opcional.
///
/// ### Características:
/// - Muestra un texto principal con un estilo destacado.
/// - Incluye un número (`cantidad`) y un subtítulo (`subText`) en una fila.
/// - Admite la opción de mostrar un ícono circular al lado izquierdo.
/// - Diseño responsivo y adaptable.
///
/// ### Parámetros:
/// - **`text`**: Texto principal que se muestra en la tarjeta.
/// - **`cantidad`**: Número que se muestra junto al subtítulo.
/// - **`subText`**: Subtítulo que acompaña al número.
/// - **`isIcon`**: Indica si se debe mostrar un ícono circular (por defecto es `false`).
///
/// ### Ejemplo de uso:
/// ```dart
/// CustomInfoCard(
///   text: "Título principal",
///   cantidad: 5,
///   subText: "Subtítulo",
///   isIcon: true,
/// )
/// ```
class CustomInfoCard extends StatelessWidget {
  /// Texto principal de la tarjeta.
  final String text;

  /// Número que se muestra junto al subtítulo.
  final int cantidad;

  /// Subtítulo que acompaña al número.
  final String subText;

  /// Indica si se debe mostrar un ícono circular.
  final bool isIcon;

  /// Constructor de la clase `CustomInfoCard`.
  const CustomInfoCard({
    Key? key,
    this.isIcon = false,
    required this.text,
    required this.subText,
    required this.cantidad,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(right: 15.0),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(50),
              child: isIcon ? const Icon(Icons.circle) : null,
            ),
          ),
          Expanded(
            // Envolver el Row en Expanded
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(
                  height: 5,
                ),
                CustomText(
                  text: text.split(' ').take(3).join(' '),
                  fontSize: 2.4,
                  isBold: true,
                  textColor: const Color(0xFF003087),
                ),
                Row(
                  children: [
                    CustomText(
                      text: cantidad.toString(),
                      fontSize: 1.8,
                      isBold: true,
                      textColor: Colors.blue,
                    ),
                    const SizedBox(
                      width: 5,
                    ),
                    CustomText(
                      text: subText,
                      fontSize: 1.8,
                      isBold: true,
                      textColor: Colors.blue,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
