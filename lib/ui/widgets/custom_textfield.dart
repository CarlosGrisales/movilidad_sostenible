import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../utils/responsive.dart';
import 'custom_text_style.dart';

/// Clase `CustomTextField`.
///
/// Este widget personalizado representa un campo de texto con opciones de personalización.
/// Es útil para formularios o interfaces donde se requiere ingresar texto con un diseño estilizado.
///
/// ### Características:
/// - Muestra una etiqueta (`label`) con un asterisco opcional.
/// - Incluye un campo de texto con bordes redondeados.
/// - Admite personalización del color del texto, el fondo y el ícono.
/// - Permite definir validaciones y acciones al interactuar con el campo.
/// - Totalmente adaptable a diferentes tamaños de pantalla mediante el uso de un diseño responsivo.
///
/// ### Parámetros:
/// - **`label`**: Etiqueta que se mostrará encima del campo de texto (obligatorio).
/// - **`labelColor`**: Color de la etiqueta (obligatorio).
/// - **`hintText`**: Texto sugerido que se mostrará dentro del campo de texto (obligatorio).
/// - **`keyboardType`**: Tipo de teclado que se mostrará al interactuar con el campo (obligatorio).
/// - **`obscureText`**: Indica si el texto debe estar oculto (por ejemplo, para contraseñas) (obligatorio).
/// - **`fillColor`**: Color de fondo del campo de texto (opcional, por defecto `Colors.white12`).
/// - **`readOnly`**: Indica si el campo debe ser de solo lectura (opcional, por defecto `false`).
/// - **`iconData`**: Ícono que se mostrará al final del campo de texto (opcional).
/// - **`action`**: Acción que se ejecutará al presionar el ícono (opcional).
/// - **`onChanged`**: Función que se ejecutará al cambiar el texto del campo (opcional).
/// - **`controller`**: Controlador del campo de texto para manejar su contenido (obligatorio).
/// - **`showAsterisk`**: Indica si se debe mostrar un asterisco rojo al lado de la etiqueta (opcional, por defecto `false`).
/// - **`validator`**: Función de validación para el contenido del campo (opcional).
class CustomTextField extends StatelessWidget {
  // Propiedades del widget
  final String label;
  final Color labelColor;
  final String hintText;
  final TextInputType keyboardType;
  final bool obscureText;
  final Color? fillColor;
  final bool readOnly;
  final IconData? iconData;
  final VoidCallback? action;
  final Function(String)? onChanged;
  final TextEditingController controller;
  final bool showAsterisk;
  final String? Function(String?)? validator;

  const CustomTextField({
    Key? key,
    required this.label,
    required this.labelColor,
    required this.keyboardType,
    required this.obscureText,
    this.fillColor = Colors.white12,
    this.onChanged,
    required this.controller,
    required this.hintText,
    this.iconData,
    this.action,
    this.readOnly = false,
    this.showAsterisk = false,
    this.validator,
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
              Expanded(
                child: CustomText(
                  text: label,
                  fontSize: 1.7,
                  textColor: labelColor,
                ),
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
          child: Row(
            children: [
              Expanded(
                child: TextFormField(
                  keyboardType: keyboardType,
                  obscureText: obscureText,
                  readOnly: readOnly,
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
                    contentPadding: const EdgeInsets.symmetric(
                        vertical: 10, horizontal: 16),
                    suffixIcon: iconData != null
                        ? IconButton(
                            icon: Icon(
                              iconData,
                              color: const Color(0xFF003087),
                            ),
                            onPressed: action,
                          )
                        : null,
                  ),
                  style: GoogleFonts.nunito(
                    textStyle: Theme.of(context).textTheme.headlineMedium,
                    fontSize: responsive.dp(1.6),
                    color: Colors.black87,
                    fontStyle: FontStyle.normal,
                  ),
                  onChanged: onChanged,
                  controller: controller,
                  validator: validator,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
