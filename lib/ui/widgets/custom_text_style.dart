import 'package:appimotion_plus/utils/responsive.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Clase `CustomText`.
///
/// Este widget personalizado representa un texto estilizado con opciones de personalización.
/// Es útil para mostrar texto con diferentes estilos, alineaciones y decoraciones.
///
/// ### Características:
/// - Permite personalizar el tamaño, color, alineación y estilo del texto.
/// - Admite subrayado y un asterisco opcional al final del texto.
/// - Totalmente adaptable a diferentes tamaños de pantalla mediante el uso de un diseño responsivo.
///
/// ### Parámetros:
/// - **`text`**: Texto que se mostrará (obligatorio).
/// - **`fontSize`**: Tamaño de la fuente (obligatorio).
/// - **`textColor`**: Color del texto (opcional, por defecto azul oscuro).
/// - **`isBold`**: Indica si el texto debe ser negrita (opcional, por defecto `false`).
/// - **`textAlign`**: Alineación del texto (opcional, por defecto `TextAlign.start`).
/// - **`isUnderlined`**: Indica si el texto debe estar subrayado (opcional, por defecto `false`).
/// - **`maxLines`**: Número máximo de líneas que puede ocupar el texto (opcional, por defecto `1`).
/// - **`overflow`**: Comportamiento del texto cuando excede el espacio disponible (opcional).
/// - **`showAsterisk`**: Indica si se debe mostrar un asterisco rojo al final del texto (opcional, por defecto `false`).
class CustomText extends StatelessWidget {
  /// Texto que se mostrará.
  final String text;

  /// Tamaño de la fuente.
  final double fontSize;

  /// Color del texto.
  final Color? textColor;

  /// Indica si el texto debe ser negrita.
  final bool isBold;

  /// Alineación del texto.
  final TextAlign? textAlign;

  /// Indica si el texto debe estar subrayado.
  final bool isUnderlined;

  /// Número máximo de líneas que puede ocupar el texto.
  final int? maxLines;

  /// Comportamiento del texto cuando excede el espacio disponible.
  final TextOverflow? overflow;

  /// Indica si se debe mostrar un asterisco rojo al final del texto.
  final bool showAsterisk;

  /// Constructor de la clase `CustomText`.
  ///
  /// ### Parámetros:
  /// - **`text`**: Texto que se mostrará (obligatorio).
  /// - **`fontSize`**: Tamaño de la fuente (obligatorio).
  /// - **`textColor`**: Color del texto (opcional).
  /// - **`isBold`**: Indica si el texto debe ser negrita (opcional).
  /// - **`textAlign`**: Alineación del texto (opcional).
  /// - **`isUnderlined`**: Indica si el texto debe estar subrayado (opcional).
  /// - **`maxLines`**: Número máximo de líneas que puede ocupar el texto (opcional).
  /// - **`overflow`**: Comportamiento del texto cuando excede el espacio disponible (opcional).
  /// - **`showAsterisk`**: Indica si se debe mostrar un asterisco rojo al final del texto (opcional).
  const CustomText({
    Key? key,
    required this.text,
    required this.fontSize,
    this.textColor,
    this.isBold = false,
    this.textAlign,
    this.maxLines = 1,
    this.overflow,
    this.isUnderlined = false,
    this.showAsterisk = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final Responsive responsive = Responsive.fromContext(context);

    return RichText(
      textAlign: textAlign ?? TextAlign.start,
      maxLines: maxLines,
      text: TextSpan(
        style: GoogleFonts.nunito(
          textStyle: Theme.of(context).textTheme.headlineMedium,
          fontSize: responsive.dp(fontSize),
          color: textColor ?? const Color(0xFF003087),
          fontWeight: isBold ? FontWeight.bold : FontWeight.w600,
          decoration: isUnderlined ? TextDecoration.underline : null,
          decorationColor: textColor,
        ),
        children: [
          TextSpan(text: text),
          if (showAsterisk)
            const TextSpan(
              text: '*',
              style: TextStyle(
                color: Colors.red,
              ),
            ),
        ],
      ),
    );
  }
}
