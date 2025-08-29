/// Archivo `app_theme.dart`.
///
/// Este archivo define la clase `AppTheme`, que proporciona un tema personalizado
/// para la aplicación basado en una lista de colores predefinidos.

import 'package:flutter/material.dart';

/// Lista de colores disponibles para el tema de la aplicación.
const colorList = <Color>[
  Color(0xFF003087), // Azul personalizado.
  Colors.teal,
  Colors.green,
  Colors.red,
  Colors.purple,
  Colors.deepPurple,
  Colors.orange,
  Colors.pink,
  Colors.pinkAccent,
];

/// Clase `AppTheme`.
///
/// Esta clase permite configurar el tema de la aplicación seleccionando un color
/// de la lista predefinida.
class AppTheme {
  /// Índice del color seleccionado en la lista `colorList`.
  final int selectedColor;

  /// Constructor de la clase `AppTheme`.
  ///
  /// - **`selectedColor`**: Índice del color seleccionado (por defecto es 0).
  /// - Lanza una excepción si el índice es menor a 0 o mayor al tamaño de la lista.
  AppTheme({
    this.selectedColor = 0,
  })  : assert(selectedColor >= 0,
            'Selected color must be greater than or equal to 0'),
        assert(selectedColor < colorList.length,
            'Selected color must be less than ${colorList.length}');

  /// Método para obtener el tema configurado.
  ///
  /// Retorna un objeto `ThemeData` con el esquema de color basado en el color seleccionado.
  ThemeData getTheme() => ThemeData(
        useMaterial3: true,
        colorSchemeSeed: colorList[selectedColor],
      );
}
