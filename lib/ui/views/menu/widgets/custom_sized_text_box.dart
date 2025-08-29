import 'package:appimotion_plus/config/l10n/app_localizations.dart';
import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';
import 'package:flutter/material.dart';

/// Clase `SizedTextBox`.
///
/// Este widget representa un cuadro de texto con un tamaño específico, bordes personalizados y texto centrado.
/// Es útil para mostrar información destacada como títulos, subtítulos y puntos acumulados.
///
/// ### Características:
/// - Permite personalizar el ancho, alto, color del texto, bordes y esquinas redondeadas.
/// - Muestra tres líneas de texto centradas vertical y horizontalmente.
/// - Diseño limpio y estilizado.
///
/// ### Parámetros:
/// - **`width`**: Ancho del cuadro de texto (obligatorio).
/// - **`height`**: Alto del cuadro de texto (obligatorio).
/// - **`text`**: Primera línea de texto (obligatorio).
/// - **`text2`**: Segunda línea de texto (obligatorio).
/// - **`textColor`**: Color del texto (obligatorio).
/// - **`borderWidth`**: Ancho del borde del cuadro (obligatorio).
/// - **`borderColor`**: Color del borde del cuadro (obligatorio).
/// - **`borderRadius`**: Radio de las esquinas del cuadro (obligatorio).
class SizedTextBox extends StatelessWidget {
  /// Ancho del cuadro de texto.
  final double width;

  /// Alto del cuadro de texto.
  final double height;

  /// Primera línea de texto.
  final String text;

  /// Segunda línea de texto.
  final String text2;

  /// Color del texto.
  final Color textColor;

  /// Ancho del borde del cuadro.
  final double borderWidth;

  /// Color del borde del cuadro.
  final Color borderColor;

  /// Radio de las esquinas del cuadro.
  final double borderRadius;

  /// Constructor de la clase `SizedTextBox`.
  ///
  /// ### Parámetros:
  /// - **`width`**: Ancho del cuadro de texto (obligatorio).
  /// - **`height`**: Alto del cuadro de texto (obligatorio).
  /// - **`text`**: Primera línea de texto (obligatorio).
  /// - **`text2`**: Segunda línea de texto (obligatorio).
  /// - **`textColor`**: Color del texto (obligatorio).
  /// - **`borderWidth`**: Ancho del borde del cuadro (obligatorio).
  /// - **`borderColor`**: Color del borde del cuadro (obligatorio).
  /// - **`borderRadius`**: Radio de las esquinas del cuadro (obligatorio).
  const SizedTextBox({
    super.key,
    required this.width,
    required this.height,
    required this.text,
    required this.text2,
    required this.textColor,
    required this.borderWidth,
    required this.borderColor,
    required this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        border: Border.all(
          color: borderColor,
          width: borderWidth,
        ),
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomText(
              text: text,
              fontSize: 2.0,
              isBold: true,
              textColor: const Color(0xFF003087),
              textAlign: TextAlign.center,
            ),
            CustomText(
              text: text2,
              fontSize: 1.7,
              isBold: true,
              textColor: const Color(0xFF003087),
              textAlign: TextAlign.center,
            ),
            CustomText(
              text: AppLocalizations.of(context)!.points,
              fontSize: 1.2,
              isBold: true,
              textColor: const Color(0xFF003087),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
