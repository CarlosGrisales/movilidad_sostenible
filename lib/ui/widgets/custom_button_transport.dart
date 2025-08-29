import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart' show SvgPicture;
import 'custom_text_style.dart';

/// Clase `CustomButtonTransport`.
///
/// Este widget personalizado representa un botón estilizado que incluye un texto, un ícono y un botón de acción.
/// Es útil para mostrar opciones relacionadas con el transporte o categorías seleccionables.
///
/// ### Características:
/// - Muestra un botón con un borde redondeado y colores personalizables.
/// - Incluye un ícono circular, texto principal y un botón de acción.
/// - Personalizable con estilos visuales y acciones específicas.
class CustomButtonTransport extends StatelessWidget {
  /// Texto que se mostrará en el botón.
  final String buttonText;

  /// Acción que se ejecutará al presionar el botón de acción.
  final VoidCallback? onPressed;

  /// Ruta del ícono que se mostrará en el botón.
  final String iconData;

  /// Indica si el botón está seleccionado (cambia el estilo visual).
  final bool isSelected;

  /// Indica si el botón es una sugerencia (cambia el estilo visual).
  final bool? isSuggested;

  /// Constructor de la clase `CustomButtonTransport`.
  ///
  /// ### Parámetros:
  /// - **`buttonText`**: Texto que se mostrará en el botón (obligatorio).
  /// - **`onPressed`**: Acción que se ejecutará al presionar el botón de acción (opcional).
  /// - **`iconData`**: Ruta del ícono que se mostrará en el botón (obligatorio).
  /// - **`isSelected`**: Indica si el botón está seleccionado (opcional, por defecto `false`).
  /// - **`isSuggested`**: Indica si el botón es una sugerencia (opcional, por defecto `false`).
  const CustomButtonTransport({
    Key? key,
    required this.buttonText,
    this.onPressed,
    required this.iconData,
    this.isSelected = false,
    this.isSuggested = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return SizedBox(
      width: double.infinity, // El botón ocupa todo el ancho disponible.
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
        width: size.width * 0.8,
        decoration: BoxDecoration(
          border: Border.all(
            color: isSuggested!
                ? const Color(0xFF003087) // Color para sugerencias.
                : const Color(0xFF0099FF), // Color predeterminado.
            width: 1.0,
          ),
          borderRadius: BorderRadius.circular(50.0), // Bordes redondeados.
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isSelected
                        ? Colors.white // Fondo blanco si está seleccionado.
                        : isSuggested!
                            ? const Color(0xFF003087) // Fondo para sugerencias.
                            : const Color(0xFF0099FF), // Fondo predeterminado.
                  ),
                  child: SvgPicture.asset(
                    iconData,
                    height: 20,
                    colorFilter: ColorFilter.mode(
                      isSelected ? Colors.white : const Color(0xFF0099FF),
                      BlendMode.srcIn,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: CustomText(
                    text: buttonText,
                    fontSize: 1.6,
                    isBold: true,
                    textColor: isSelected
                        ? Colors.white // Texto blanco si está seleccionado.
                        : isSuggested!
                            ? const Color(0xFF003087) // Texto para sugerencias.
                            : const Color(0xFF0099FF), // Texto predeterminado.
                  ),
                ),
              ],
            ),
            const SizedBox(),
            IconButton(
              icon: SvgPicture.asset(
                'assets/icons/Go_small.svg',
                colorFilter: ColorFilter.mode(
                  isSelected ? Colors.white : const Color(0xFFFE5000),
                  BlendMode.srcIn,
                ),
              ),
              onPressed: onPressed,
            ),
          ],
        ),
      ),
    );
  }
}
