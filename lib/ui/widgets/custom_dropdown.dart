import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../utils/responsive.dart';

/// Clase `CustomDropdown`.
///
/// Este widget personalizado representa un menú desplegable estilizado que permite seleccionar un elemento
/// de una lista de opciones. Es útil para formularios o interfaces donde se requiere una selección de opciones.
///
/// ### Características:
/// - Muestra un menú desplegable con bordes redondeados y un diseño limpio.
/// - Permite personalizar el texto de las opciones mediante una función de mapeo.
/// - Totalmente adaptable a diferentes tamaños de pantalla.
///
/// ### Parámetros:
/// - **`value`**: Valor seleccionado actualmente (opcional).
/// - **`hintText`**: Texto que se mostrará como sugerencia cuando no haya un valor seleccionado (obligatorio).
/// - **`items`**: Lista de elementos que se mostrarán en el menú desplegable (obligatorio).
/// - **`itemLabel`**: Función que define cómo se mostrará el texto de cada elemento (opcional).
/// - **`onChanged`**: Acción que se ejecutará al seleccionar un elemento (opcional).
class CustomDropdown<T> extends StatelessWidget {
  /// Valor seleccionado actualmente.
  final T? value;

  /// Texto que se mostrará como sugerencia cuando no haya un valor seleccionado.
  final String hintText;

  /// Lista de elementos que se mostrarán en el menú desplegable.
  final List<T> items;

  /// Función que define cómo se mostrará el texto de cada elemento.
  final String Function(T)? itemLabel;

  /// Acción que se ejecutará al seleccionar un elemento.
  final void Function(T?)? onChanged;

  /// Constructor de la clase `CustomDropdown`.
  ///
  /// ### Parámetros:
  /// - **`value`**: Valor seleccionado actualmente (opcional).
  /// - **`hintText`**: Texto que se mostrará como sugerencia (obligatorio).
  /// - **`items`**: Lista de elementos del menú desplegable (obligatorio).
  /// - **`itemLabel`**: Función para personalizar el texto de los elementos (opcional).
  /// - **`onChanged`**: Acción al seleccionar un elemento (opcional).
  const CustomDropdown({
    Key? key,
    required this.value,
    required this.hintText,
    required this.items,
    this.itemLabel,
    this.onChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final Responsive responsive = Responsive.fromContext(context);
    return Container(
      width: double.infinity, // El dropdown ocupa todo el ancho disponible.
      decoration: BoxDecoration(
        border:
            Border.all(color: const Color(0xFF003087)), // Borde azul oscuro.
        borderRadius: BorderRadius.circular(30.0), // Bordes redondeados.
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: DropdownButtonFormField<T>(
          value: value,
          onChanged: onChanged,
          isExpanded: true, // Expande el menú desplegable para evitar recortes.
          items: items.map((item) {
            // Obtiene el texto del elemento usando la función `itemLabel` o su representación en texto.
            final String labelText =
                itemLabel != null ? itemLabel!(item) : item.toString();

            return DropdownMenuItem<T>(
              value: item,
              child: Text(
                labelText, // Muestra el texto del elemento.
                style: GoogleFonts.nunito(
                  textStyle: Theme.of(context).textTheme.titleLarge,
                  fontSize: responsive.dp(1.6), // Tamaño de fuente responsivo.
                  color: Colors.black87,
                  fontStyle: FontStyle.normal,
                ),
              ),
            );
          }).toList(),
          decoration: InputDecoration(
            hintText: hintText, // Texto sugerido cuando no hay selección.
            border: InputBorder.none, // Sin borde adicional.
            isDense: true, // Reduce el espacio vertical.
          ),
        ),
      ),
    );
  }
}
