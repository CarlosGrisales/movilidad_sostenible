import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';
import 'package:flutter/widgets.dart';

/// Clase `CustomTextfielInfo`.
///
/// Este widget personalizado representa un campo de texto informativo con un ícono, un título y un subtítulo.
/// Es útil para mostrar información estructurada con un diseño limpio y estilizado.
///
/// ### Características:
/// - Muestra un subtítulo en la parte superior del campo.
/// - Incluye un contenedor con bordes redondeados que contiene un ícono y un título.
/// - El título admite truncamiento con "..." si excede el espacio disponible.
///
/// ### Parámetros:
/// - **`iconData`**: Ruta del ícono que se mostrará en el campo (obligatorio).
/// - **`title`**: Título principal que se mostrará dentro del campo (obligatorio).
/// - **`subtitle`**: Subtítulo que se mostrará encima del campo (obligatorio).
class CustomTextfielInfo extends StatelessWidget {
  /// Ruta del ícono que se mostrará en el campo.
  final String iconData;

  /// Título principal que se mostrará dentro del campo.
  final String title;

  /// Subtítulo que se mostrará encima del campo.
  final String subtitle;

  /// Constructor de la clase `CustomTextfielInfo`.
  ///
  /// ### Parámetros:
  /// - **`iconData`**: Ruta del ícono (obligatorio).
  /// - **`title`**: Título principal (obligatorio).
  /// - **`subtitle`**: Subtítulo (obligatorio).
  const CustomTextfielInfo({
    super.key,
    required this.iconData,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomText(
          text: subtitle,
          fontSize: 1.6,
          isBold: true,
          textAlign: TextAlign.start,
        ),
        const SizedBox(height: 2),
        SizedBox(
          width: double.infinity,
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
            width: size.width * 0.8,
            decoration: BoxDecoration(
              border: Border.all(color: const Color(0XFF003087), width: 1.0),
              borderRadius: BorderRadius.circular(50.0),
            ),
            child: Row(
              children: [
                Image.asset(
                  iconData,
                  width: size.width * 0.05,
                  height: size.width * 0.05,
                  fit: BoxFit.contain,
                ),
                SizedBox(
                  width: size.width * 0.02,
                ),
                Flexible(
                  child: CustomText(
                    text: title,
                    fontSize: 1.6,
                    maxLines: 1, // Limita a 1 línea.
                    overflow:
                        TextOverflow.ellipsis, // Agrega "..." si se corta.
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
