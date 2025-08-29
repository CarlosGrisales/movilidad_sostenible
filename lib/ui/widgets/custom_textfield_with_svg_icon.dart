import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_svg/flutter_svg.dart' show SvgPicture;

import '../../utils/responsive.dart';
import 'custom_text_style.dart';

/// Clase `CustomTextFieldSvgIcon`.
///
/// Este widget personalizado representa un campo de texto con un ícono SVG y opciones de personalización.
/// Es útil para formularios o interfaces donde se requiere ingresar texto con un diseño estilizado.
///
/// ### Características:
/// - Muestra una etiqueta (`label`) con un asterisco opcional.
/// - Incluye un campo de texto con bordes redondeados y un ícono SVG.
/// - Admite personalización del color del ícono, el texto y el fondo.
/// - Totalmente adaptable a diferentes tamaños de pantalla mediante el uso de un diseño responsivo.
///
/// ### Parámetros:
/// - **`label`**: Etiqueta que se mostrará encima del campo de texto (obligatorio).
/// - **`labelColor`**: Color de la etiqueta (obligatorio).
/// - **`iconColor`**: Color del ícono SVG (obligatorio).
/// - **`hintText`**: Texto sugerido que se mostrará dentro del campo de texto (obligatorio).
/// - **`keyboardType`**: Tipo de teclado que se mostrará al interactuar con el campo (obligatorio).
/// - **`obscureText`**: Indica si el texto debe estar oculto (por ejemplo, para contraseñas) (obligatorio).
/// - **`fillColor`**: Color de fondo del campo de texto (opcional, por defecto `Colors.white12`).
/// - **`iconData`**: Ruta del archivo SVG que se mostrará como ícono (obligatorio).
/// - **`action`**: Acción que se ejecutará al presionar el ícono (opcional).
/// - **`onChanged`**: Función que se ejecutará al cambiar el texto del campo (opcional).
/// - **`controller`**: Controlador del campo de texto para manejar su contenido (obligatorio).
/// - **`showAsterisk`**: Indica si se debe mostrar un asterisco rojo al lado de la etiqueta (opcional, por defecto `false`).
class CustomTextFieldSvgIcon extends StatelessWidget {
  /// Etiqueta que se mostrará encima del campo de texto.
  final String label;

  /// Color de la etiqueta.
  final Color labelColor;

  /// Color del ícono SVG.
  final Color iconColor;

  /// Texto sugerido que se mostrará dentro del campo de texto.
  final String hintText;

  /// Tipo de teclado que se mostrará al interactuar con el campo.
  final TextInputType keyboardType;

  /// Indica si el texto debe estar oculto.
  final bool obscureText;

  /// Color de fondo del campo de texto.
  final Color? fillColor;

  /// Ruta del archivo SVG que se mostrará como ícono.
  final String iconData;

  /// Acción que se ejecutará al presionar el ícono.
  final VoidCallback? action;

  /// Función que se ejecutará al cambiar el texto del campo.
  final Function(String)? onChanged;

  /// Controlador del campo de texto para manejar su contenido.
  final TextEditingController controller;

  /// Indica si se debe mostrar un asterisco rojo al lado de la etiqueta.
  final bool showAsterisk;

  /// Constructor de la clase `CustomTextFieldSvgIcon`.
  ///
  /// ### Parámetros:
  /// - **`label`**: Etiqueta que se mostrará encima del campo de texto (obligatorio).
  /// - **`labelColor`**: Color de la etiqueta (obligatorio).
  /// - **`iconColor`**: Color del ícono SVG (obligatorio).
  /// - **`hintText`**: Texto sugerido dentro del campo de texto (obligatorio).
  /// - **`keyboardType`**: Tipo de teclado (obligatorio).
  /// - **`obscureText`**: Indica si el texto debe estar oculto (obligatorio).
  /// - **`fillColor`**: Color de fondo del campo (opcional).
  /// - **`iconData`**: Ruta del ícono SVG (obligatorio).
  /// - **`action`**: Acción al presionar el ícono (opcional).
  /// - **`onChanged`**: Función al cambiar el texto (opcional).
  /// - **`controller`**: Controlador del campo de texto (obligatorio).
  /// - **`showAsterisk`**: Indica si se debe mostrar un asterisco rojo (opcional).
  const CustomTextFieldSvgIcon({
    Key? key,
    required this.label,
    required this.labelColor,
    required this.keyboardType,
    required this.obscureText,
    this.fillColor = Colors.white12,
    this.onChanged,
    required this.controller,
    required this.hintText,
    required this.iconData,
    this.action,
    this.showAsterisk = false,
    required this.iconColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final Responsive responsive = Responsive.fromContext(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(3.0),
          child: Row(
            children: [
              CustomText(
                text: label,
                fontSize: 1.7,
                textColor: labelColor,
              ),
              if (showAsterisk)
                const Text(
                  '*',
                  style: TextStyle(
                    color: Colors.red,
                  ),
                ),
            ],
          ),
        ),
        SizedBox(
          width: double.infinity,
          child: TextFormField(
            keyboardType: keyboardType,
            obscureText: obscureText,
            decoration: InputDecoration(
              hintText: hintText,
              hintStyle: TextStyle(color: Colors.black.withOpacity(0.3)),
              enabledBorder: OutlineInputBorder(
                borderSide: const BorderSide(
                  color: Color(0xFF003087),
                ),
                borderRadius: BorderRadius.circular(25.0),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: const BorderSide(
                  color: Colors.blue,
                ),
                borderRadius: BorderRadius.circular(25.0),
              ),
              filled: true,
              fillColor: fillColor,
              contentPadding:
                  const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
              suffixIcon: IconButton(
                icon: SvgPicture.asset(
                  iconData,
                  colorFilter: ColorFilter.mode(
                    iconColor,
                    BlendMode.srcIn,
                  ),
                ),
                onPressed: action,
              ),
            ),
            style: GoogleFonts.nunito(
              textStyle: Theme.of(context).textTheme.headlineMedium,
              fontSize: responsive.dp(1.6),
              color: Colors.black87,
              fontStyle: FontStyle.normal,
            ),
            onChanged: onChanged,
            controller: controller,
          ),
        ),
      ],
    );
  }
}
