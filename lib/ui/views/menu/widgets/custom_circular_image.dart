import 'package:flutter/material.dart';

/// Clase `CircularImageWithCircularBorder`.
///
/// Este widget representa una imagen circular con un borde circular personalizado.
///
/// ### Características:
/// - Muestra una imagen circular con un borde configurable.
/// - Ajusta el tamaño de la imagen según las restricciones del contenedor padre.
///
/// ### Parámetros:
/// - **`imagePath`**: Ruta de la imagen que se mostrará (obligatorio).
/// - **`imageSize`**: Tamaño de la imagen circular (obligatorio).
/// - **`borderWidth`**: Ancho del borde circular (obligatorio).
/// - **`borderColor`**: Color del borde circular (obligatorio).
class CircularImageWithCircularBorder extends StatelessWidget {
  /// Ruta de la imagen que se mostrará.
  final String imagePath;

  /// Tamaño de la imagen circular.
  final double imageSize;

  /// Ancho del borde circular.
  final double borderWidth;

  /// Color del borde circular.
  final Color borderColor;

  /// Constructor de la clase `CircularImageWithCircularBorder`.
  ///
  /// ### Parámetros:
  /// - **`imagePath`**: Ruta de la imagen que se mostrará (obligatorio).
  /// - **`imageSize`**: Tamaño de la imagen circular (obligatorio).
  /// - **`borderWidth`**: Ancho del borde circular (obligatorio).
  /// - **`borderColor`**: Color del borde circular (obligatorio).
  const CircularImageWithCircularBorder({
    required this.imagePath,
    required this.imageSize,
    required this.borderWidth,
    required this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        double size = imageSize;
        if (constraints.maxWidth < imageSize ||
            constraints.maxHeight < imageSize) {
          size = constraints.maxWidth < constraints.maxHeight
              ? constraints.maxWidth
              : constraints.maxHeight;
        }

        return Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: borderColor,
              width: borderWidth,
            ),
          ),
          child: CircleAvatar(
            backgroundImage: AssetImage(imagePath),
          ),
        );
      },
    );
  }
}
