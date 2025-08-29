import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';
import 'package:flutter/material.dart';

/// Clase `CustomColumnWithRows`.
///
/// Este widget personalizado representa una estructura de columnas y filas que muestra pares de textos.
/// Es útil para mostrar información organizada en dos columnas, como etiquetas y valores asociados.
///
/// ### Características:
/// - Muestra dos columnas: una con textos en color azul oscuro y otra con textos en color azul.
/// - Los textos son personalizables y admiten estilos como negrita y truncamiento.
/// - Totalmente adaptable a diferentes tamaños de contenido.
///
/// ### Parámetros:
/// - **`text1`**: Texto que se mostrará en la primera fila de la primera columna (obligatorio).
/// - **`text2`**: Texto que se mostrará en la segunda fila de la primera columna (obligatorio).
/// - **`text3`**: Texto que se mostrará en la tercera fila de la primera columna (obligatorio).
/// - **`text4`**: Texto que se mostrará en la cuarta fila de la primera columna (obligatorio).
/// - **`text5`**: Texto que se mostrará en la primera fila de la segunda columna (obligatorio).
/// - **`text6`**: Texto que se mostrará en la segunda fila de la segunda columna (obligatorio).
/// - **`text7`**: Texto que se mostrará en la tercera fila de la segunda columna (obligatorio).
/// - **`text8`**: Texto que se mostrará en la cuarta fila de la segunda columna (obligatorio).
class CustomColumnWithRows extends StatelessWidget {
  /// Texto que se mostrará en la primera fila de la primera columna.
  final String text1;

  /// Texto que se mostrará en la segunda fila de la primera columna.
  final String text2;

  /// Texto que se mostrará en la tercera fila de la primera columna.
  final String text3;

  /// Texto que se mostrará en la cuarta fila de la primera columna.
  final String text4;

  /// Texto que se mostrará en la primera fila de la segunda columna.
  final String text5;

  /// Texto que se mostrará en la segunda fila de la segunda columna.
  final String text6;

  /// Texto que se mostrará en la tercera fila de la segunda columna.
  final String text7;

  /// Texto que se mostrará en la cuarta fila de la segunda columna.
  final String text8;

  /// Constructor de la clase `CustomColumnWithRows`.
  ///
  /// ### Parámetros:
  /// - **`text1`**, **`text2`**, **`text3`**, **`text4`**: Textos de la primera columna (obligatorios).
  /// - **`text5`**, **`text6`**, **`text7`**, **`text8`**: Textos de la segunda columna (obligatorios).
  const CustomColumnWithRows({
    super.key,
    required this.text1,
    required this.text2,
    required this.text3,
    required this.text4,
    required this.text5,
    required this.text6,
    required this.text7,
    required this.text8,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(
                text: text1,
                fontSize: 1.6,
                isBold: true,
                textColor: const Color(0xFF003087),
              ),
              CustomText(
                text: text2,
                fontSize: 1.6,
                isBold: true,
                textColor: const Color(0xFF003087),
              ),
              CustomText(
                text: text3,
                fontSize: 1.6,
                isBold: true,
                textColor: const Color(0xFF003087),
              ),
              CustomText(
                text: text4,
                fontSize: 1.6,
                isBold: true,
                maxLines: 2,
                textColor: const Color(0xFF003087),
              ),
            ],
          ),
          const SizedBox(width: 5),
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: text5,
                  fontSize: 1.6,
                  isBold: true,
                  maxLines: 2,
                  textColor: Colors.blue,
                ),
                CustomText(
                  text: text6,
                  fontSize: 1.6,
                  isBold: true,
                  maxLines: 2,
                  textColor: Colors.blue,
                ),
                Flexible(
                  child: CustomText(
                    text: text7,
                    fontSize: 1.6,
                    isBold: true,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    textColor: Colors.blue,
                  ),
                ),
                Flexible(
                  child: CustomText(
                    text: text8,
                    fontSize: 1.6,
                    isBold: true,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    textColor: Colors.blue,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
