import 'package:appimotion_plus/config/l10n/app_localizations.dart';
import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';
import 'package:flutter/material.dart';

/// Clase `SearchPlaceTextField`.
///
/// Este widget personalizado representa un campo de texto con un botón asociado para buscar ubicaciones.
/// Es útil para interfaces donde se requiere ingresar texto y ejecutar una acción basada en el contenido.
///
/// ### Características:
/// - Campo de texto con diseño estilizado y bordes redondeados.
/// - Botón que se muestra dinámicamente solo cuando hay contenido en el campo de texto.
/// - Totalmente adaptable al ancho del contenedor.
///
/// ### Parámetros:
/// - **`controller`**: Controlador del campo de texto para manejar su contenido (obligatorio).
/// - **`onPressed`**: Acción que se ejecutará al presionar el botón (obligatorio).
/// - **`hintText`**: Texto sugerido que se mostrará en el campo de texto cuando esté vacío (opcional).
class SearchPlaceTextField extends StatefulWidget {
  /// Controlador del campo de texto para manejar su contenido.
  final TextEditingController controller;

  /// Acción que se ejecutará al presionar el botón.
  final void Function(String) onPressed;

  /// Texto sugerido que se mostrará en el campo de texto cuando esté vacío.
  final String? hintText;

  /// Constructor de la clase `SearchPlaceTextField`.
  ///
  /// ### Parámetros:
  /// - **`controller`**: Controlador del campo de texto (obligatorio).
  /// - **`onPressed`**: Acción al presionar el botón (obligatorio).
  /// - **`hintText`**: Texto sugerido en el campo de texto (opcional).
  const SearchPlaceTextField({
    super.key,
    required this.controller,
    required this.onPressed,
    this.hintText,
  });

  @override
  State<SearchPlaceTextField> createState() => _SearchPlaceTextFieldState();
}

class _SearchPlaceTextFieldState extends State<SearchPlaceTextField> {
  /// Indica si se debe mostrar el botón basado en el contenido del campo de texto.
  bool showButton = false;

  @override
  void initState() {
    super.initState();

    // Escuchar cambios en el contenido del TextField.
    widget.controller.addListener(_handleTextChange);
  }

  /// Método para manejar los cambios en el contenido del TextField.
  void _handleTextChange() {
    if (mounted) {
      setState(() {
        showButton = widget.controller.text.isNotEmpty;
      });
    }
  }

  @override
  void dispose() {
    // Eliminar el Listener del controlador para evitar errores.
    widget.controller.removeListener(_handleTextChange);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min, // Ajusta el tamaño al contenido.
      crossAxisAlignment:
          CrossAxisAlignment.stretch, // Botón ocupa todo el ancho.
      children: [
        TextField(
          controller: widget.controller,
          decoration: InputDecoration(
            hintText: widget.hintText ?? "Buscar ubicación",
            hintStyle: const TextStyle(color: Colors.grey),
            enabledBorder: OutlineInputBorder(
              borderSide: const BorderSide(color: Color(0xFF949695)),
              borderRadius: BorderRadius.circular(25.0),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: const BorderSide(color: Color(0xFF949695)),
              borderRadius: BorderRadius.circular(25.0),
            ),
            filled: true,
            fillColor: Colors.white,
            contentPadding:
                const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
            suffixIcon: const Icon(Icons.search, color: Color(0xFF949695)),
          ),
        ),
        const SizedBox(
            height: 20), // Espaciado entre el campo de texto y el botón.
        if (showButton) // Mostrar el botón solo si hay contenido en el TextField.
          ElevatedButton(
            onPressed: () {
              widget.onPressed(widget
                  .controller.text); // Ejecutar acción con el texto actual.
            },
            style: ButtonStyle(
              backgroundColor:
                  WidgetStateProperty.all<Color>(const Color(0xFF003087)),
              shape: WidgetStateProperty.all<RoundedRectangleBorder>(
                RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25.0),
                ),
              ),
            ),
            child: CustomText(
              text: AppLocalizations.of(context)!.search,
              fontSize: 1.6,
              textColor: Colors.white,
            ),
          ),
      ],
    );
  }
}
