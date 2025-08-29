import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart' show SvgPicture;

/// Clase `CustomIconButtonImg`.
///
/// Este widget personalizado representa un botón de ícono basado en imágenes SVG.
/// Es útil para mostrar íconos interactivos con tamaños y colores personalizables.
///
/// ### Características:
/// - Permite definir una acción al presionar el botón.
/// - Admite imágenes SVG con colores personalizables.
/// - Totalmente adaptable a diferentes tamaños mediante el parámetro `size`.
///
/// ### Parámetros:
/// - **`onPressed`**: Acción que se ejecutará al presionar el botón (opcional).
/// - **`svgPath`**: Ruta del archivo SVG que se mostrará como ícono (obligatorio).
/// - **`size`**: Tamaño del botón (opcional, por defecto `80.0`).
/// - **`iconColor`**: Color del ícono (opcional).
class CustomIconButtonImg extends StatelessWidget {
  /// Acción que se ejecutará al presionar el botón.
  final VoidCallback? onPressed;

  /// Ruta del archivo SVG que se mostrará como ícono.
  final String svgPath;

  /// Tamaño del botón.
  final double size;

  /// Color del ícono.
  final Color? iconColor;

  /// Constructor de la clase `CustomIconButtonImg`.
  ///
  /// ### Parámetros:
  /// - **`onPressed`**: Acción que se ejecutará al presionar el botón (opcional).
  /// - **`svgPath`**: Ruta del archivo SVG que se mostrará como ícono (obligatorio).
  /// - **`size`**: Tamaño del botón (opcional, por defecto `80.0`).
  /// - **`iconColor`**: Color del ícono (opcional).
  const CustomIconButtonImg({
    Key? key,
    this.onPressed,
    required this.svgPath,
    this.size = 80.0,
    this.iconColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: SizedBox(
        width: size, // Ancho del botón.
        height: size, // Altura del botón.
        child: SvgPicture.asset(
          svgPath,
          colorFilter: iconColor == null
              ? null
              : ColorFilter.mode(
                  iconColor!,
                  BlendMode.srcIn,
                ), // Aplica el color al ícono si se proporciona.
          fit: BoxFit.cover, // Ajusta el ícono al tamaño del botón.
        ),
      ),
    );
  }
}
