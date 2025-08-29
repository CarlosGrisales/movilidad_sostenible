import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Clase `CustomButtonForm`.
///
/// Este widget personalizado representa un botón estilizado que se puede reutilizar en formularios
/// o cualquier parte de la aplicación. Proporciona opciones para personalizar el texto, colores y tamaño de fuente.
class CustomButtonForm extends StatelessWidget {
  /// Texto que se mostrará en el botón.
  final String buttonText;

  /// Acción que se ejecutará al presionar el botón.
  final VoidCallback onPressed;

  /// Color del texto del botón.
  final Color colorText;

  /// Color de fondo del botón.
  final Color colorButton;

  /// Tamaño de la fuente del texto del botón.
  final double fontSize;

  /// Constructor de la clase `CustomButtonForm`.
  ///
  /// ### Parámetros:
  /// - **`buttonText`**: Texto que se mostrará en el botón (obligatorio).
  /// - **`onPressed`**: Acción que se ejecutará al presionar el botón (obligatorio).
  /// - **`colorText`**: Color del texto del botón (obligatorio).
  /// - **`colorButton`**: Color de fondo del botón (obligatorio).
  /// - **`fontSize`**: Tamaño de la fuente del texto del botón (obligatorio).
  const CustomButtonForm({
    super.key,
    required this.buttonText,
    required this.onPressed,
    required this.colorText,
    required this.colorButton,
    required this.fontSize,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity, // El botón ocupa todo el ancho disponible.
      child: FilledButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: colorButton, // Color de fondo del botón.
          padding: const EdgeInsets.symmetric(
              vertical: 15), // Espaciado interno vertical.
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30.0), // Bordes redondeados.
          ),
        ),
        child: Text(
          buttonText,
          style: GoogleFonts.nunito(
            color: colorText, // Color del texto.
            fontSize: fontSize, // Tamaño de la fuente.
            fontWeight: FontWeight.bold, // Texto en negrita.
          ),
        ),
      ),
    );
  }
}
