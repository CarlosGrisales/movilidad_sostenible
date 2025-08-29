/// Clase `Responsive`.
///
/// Esta clase proporciona utilidades para calcular dimensiones relativas a la pantalla,
/// como el ancho, alto y diagonal, y determina si el dispositivo es una tablet.
///
/// ### Propiedades:
/// - **`width`**: Ancho de la pantalla en píxeles.
/// - **`heigth`**: Alto de la pantalla en píxeles.
/// - **`diagonal`**: Diagonal de la pantalla calculada en píxeles.
/// - **`isTablet`**: Indica si el dispositivo es una tablet.
///
/// ### Métodos:
/// - **`fromContext`**: Crea una instancia de `Responsive` a partir del contexto de Flutter.
/// - **`wp`**: Calcula un porcentaje del ancho de la pantalla.
/// - **`hp`**: Calcula un porcentaje del alto de la pantalla.
/// - **`dp`**: Calcula un porcentaje de la diagonal de la pantalla.
import 'package:flutter/material.dart';
import 'dart:math' as math;

class Responsive {
  /// Ancho de la pantalla en píxeles.
  final double width;

  /// Alto de la pantalla en píxeles.
  final double heigth;

  /// Diagonal de la pantalla calculada en píxeles.
  final double diagonal;

  /// Indica si el dispositivo es una tablet.
  final bool isTablet;

  /// Constructor de la clase `Responsive`.
  Responsive({
    required this.width,
    required this.heigth,
    required this.diagonal,
    required this.isTablet,
  });

  /// Crea una instancia de `Responsive` a partir del contexto de Flutter.
  factory Responsive.fromContext(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return Responsive(
      width: size.width,
      heigth: size.height,
      diagonal: math.sqrt(math.pow(size.width, 2) + math.pow(size.height, 2)),
      isTablet: size.shortestSide >= 600,
    );
  }

  /// Calcula un porcentaje del ancho de la pantalla.
  double wp(double percent) => width * percent / 100;

  /// Calcula un porcentaje del alto de la pantalla.
  double hp(double percent) => heigth * percent / 100;

  /// Calcula un porcentaje de la diagonal de la pantalla.
  double dp(double percent) => diagonal * percent / 100;
}
