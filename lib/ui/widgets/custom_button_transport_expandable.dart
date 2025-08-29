import 'package:appimotion_plus/models/manegement/category_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart' show SvgPicture;
import 'custom_text_style.dart';

/// Clase `ExpandableButton`.
///
/// Este widget personalizado representa un botón expandible que puede mostrar contenido adicional.
/// Es útil para mostrar opciones relacionadas con un elemento principal, como tipos de transporte
/// o categorías adicionales.
///
/// ### Características:
/// - Muestra un botón principal con un ícono y texto.
/// - Permite expandir o contraer contenido adicional.
/// - Personalizable con colores y acciones específicas.
class ExpandableButton extends StatefulWidget {
  /// Texto que se mostrará en el botón principal.
  final String buttonText;

  /// Contenido adicional que se mostrará al expandir el botón.
  final CategoryClaimsModel? additionalContent;

  /// Acción que se ejecutará al seleccionar un elemento del contenido adicional.
  final Function(int) onPressed;

  /// Ruta del ícono que se mostrará en el botón principal.
  final String iconData;

  /// ID del elemento seleccionado actualmente (opcional).
  final String? selectedId;

  /// Indica si el botón es una sugerencia (cambia el estilo visual).
  final bool isSuggested;

  /// Constructor de la clase `ExpandableButton`.
  ///
  /// ### Parámetros:
  /// - **`buttonText`**: Texto que se mostrará en el botón principal (obligatorio).
  /// - **`additionalContent`**: Contenido adicional que se mostrará al expandir el botón (opcional).
  /// - **`onPressed`**: Acción que se ejecutará al seleccionar un elemento del contenido adicional (obligatorio).
  /// - **`iconData`**: Ruta del ícono que se mostrará en el botón principal (obligatorio).
  /// - **`selectedId`**: ID del elemento seleccionado actualmente (opcional).
  /// - **`isSuggested`**: Indica si el botón es una sugerencia (opcional, por defecto `false`).
  const ExpandableButton({
    Key? key,
    required this.buttonText,
    required this.additionalContent,
    required this.onPressed,
    required this.iconData,
    this.isSuggested = false,
    this.selectedId,
  }) : super(key: key);

  @override
  State<ExpandableButton> createState() => _ExpandableButtonState();
}

class _ExpandableButtonState extends State<ExpandableButton> {
  /// Indica si el contenido adicional está expandido.
  bool _isExpanded = false;

  /// Lista para manejar la selección de elementos (inicializada dinámicamente).
  late List<bool> isSelectedList;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return SizedBox(
      width: double.infinity, // El botón ocupa todo el ancho disponible.
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 0.5, horizontal: 15),
        width: size.width * 0.8,
        decoration: BoxDecoration(
          border: Border.all(
            color: widget.isSuggested
                ? const Color(0xFF003087) // Color para sugerencias.
                : const Color(0xFF0099FF), // Color predeterminado.
          ),
          borderRadius: BorderRadius.circular(50.0), // Bordes redondeados.
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: ListTile(
                leading: Container(
                  width: 35,
                  height: 35,
                  decoration: BoxDecoration(
                    color: widget.isSuggested
                        ? const Color(0xFF003087)
                        : const Color(0xFF0099FF),
                    shape: BoxShape.circle,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(7),
                    child: SvgPicture.asset(
                      widget.iconData,
                      fit: BoxFit.contain,
                      colorFilter:
                          const ColorFilter.mode(Colors.white, BlendMode.srcIn),
                    ),
                  ),
                ),
                title: Row(
                  children: [
                    const SizedBox(width: 7),
                    CustomText(
                      text: widget.buttonText,
                      fontSize: 1.6,
                      isBold: true,
                      textColor: widget.isSuggested
                          ? const Color(0xFF003087)
                          : const Color(0xFF0099FF),
                    ),
                  ],
                ),
                trailing: Icon(
                  _isExpanded ? Icons.expand_less : Icons.expand_more,
                  color: const Color(0xFFFE5000),
                ),
                onTap: () {
                  setState(() {
                    _isExpanded = !_isExpanded;
                  });
                },
              ),
            ),
            AnimatedContainer(
              duration: const Duration(milliseconds: 50),
              child: _isExpanded &&
                      widget.additionalContent != null &&
                      widget.additionalContent!.vehicleTypes.isNotEmpty
                  ? Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: List.generate(
                          widget.additionalContent!.vehicleTypes.length,
                          (index) {
                            final isSelected = widget.selectedId ==
                                widget.additionalContent!.vehicleTypes
                                    .elementAt(index)
                                    .vehicleTypeId;
                            return Padding(
                              padding: const EdgeInsets.all(4.0),
                              child: GestureDetector(
                                onTap: () {
                                  setState(() {
                                    widget.onPressed(index);
                                  });
                                },
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: isSelected
                                        ? Colors.blue
                                        : Colors.transparent,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  padding: const EdgeInsets.all(3),
                                  child: Text(
                                    widget.additionalContent!.vehicleTypes
                                        .elementAt(index)
                                        .transportationName,
                                    style: TextStyle(
                                      color: isSelected
                                          ? Colors.white
                                          : Colors.black,
                                    ),
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    )
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}
