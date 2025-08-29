import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// Clase `Modifiable`.
///
/// Este widget personalizado representa una fila con contenido estilizado que incluye íconos y textos.
/// Es útil para mostrar información organizada en una estructura horizontal con un diseño limpio.
///
/// ### Características:
/// - Muestra un ícono SVG principal junto con textos organizados en columnas.
/// - Incluye un separador horizontal (`Divider`) debajo del contenido.
/// - Totalmente adaptable al ancho de la pantalla.
///
/// ### Parámetros:
/// - **`svgPath1`**: Ruta del archivo SVG que se mostrará como ícono principal (obligatorio).
/// - **`text1`**: Texto principal que se mostrará en la primera columna (obligatorio).
/// - **`text2`**: Texto secundario que se mostrará en la primera columna (obligatorio).
/// - **`text3`**: Texto principal que se mostrará en la segunda columna (obligatorio).
/// - **`text4`**: Texto secundario que se mostrará en la segunda columna (obligatorio).
class Modifiable extends StatelessWidget {
  /// Ruta del archivo SVG que se mostrará como ícono principal.
  final String svgPath1;

  /// Texto principal que se mostrará en la primera columna.
  final String text1;

  /// Texto secundario que se mostrará en la primera columna.
  final String text2;

  /// Texto principal que se mostrará en la segunda columna.
  final String text3;

  /// Texto secundario que se mostrará en la segunda columna.
  final String text4;

  /// Constructor de la clase `Modifiable`.
  ///
  /// ### Parámetros:
  /// - **`svgPath1`**: Ruta del archivo SVG (obligatorio).
  /// - **`text1`**, **`text2`**, **`text3`**, **`text4`**: Textos que se mostrarán en las columnas (obligatorios).
  const Modifiable({
    super.key,
    required this.svgPath1,
    required this.text1,
    required this.text2,
    required this.text3,
    required this.text4,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildContent(),
        SizedBox(
          width: MediaQuery.of(context).size.width * 0.9,
          child: const Divider(
            height: 1,
            color: Colors.grey, // Separador gris debajo del contenido.
          ),
        ),
      ],
    );
  }

  Widget _buildContent() {
    return Center(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width: 65,
            height: 65,
            child: SvgPicture.asset(
              svgPath1,
              colorFilter: const ColorFilter.mode(
                Color(0xFF003087), // Color azul oscuro para el ícono.
                BlendMode.srcIn,
              ),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(
                text: text1
                    .split(' ')
                    .take(5)
                    .join(' ')
                    .replaceAll(RegExp(r'\s+'), ' '), // Limita a 5 palabras.
                fontSize: 1.65,
                isBold: true,
                textColor: const Color(0xFF003087),
                textAlign: TextAlign.center,
              ),
              CustomText(
                text: text2,
                fontSize: 1.5,
                isBold: true,
                textColor: Colors.blue,
                textAlign: TextAlign.center,
              ),
            ],
          ),
          const Spacer(),
          SizedBox(
            width: 18,
            height: 18,
            child: SvgPicture.asset(
              'assets/icons/Points _M.svg',
              colorFilter: const ColorFilter.mode(
                Color(0xFF003087), // Color azul oscuro para el ícono.
                BlendMode.srcIn,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(
                text: text3,
                fontSize: 1.7,
                isBold: true,
                textColor: const Color(0xFF003087),
                textAlign: TextAlign.center,
              ),
              CustomText(
                text: text4,
                fontSize: 1.3,
                isBold: true,
                textColor: const Color(0xFF003087),
                textAlign: TextAlign.center,
              ),
            ],
          ),
          const SizedBox(width: 20),
        ],
      ),
    );
  }
}
