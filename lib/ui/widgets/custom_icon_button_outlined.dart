import 'package:flutter/material.dart';

/// Clase `CustomIconButtonOutlined`.
///
/// Este widget personalizado representa un botón circular con un borde estilizado.
/// Es útil para mostrar íconos interactivos con un diseño limpio y personalizable.
///
/// ### Características:
/// - Botón circular con borde personalizable.
/// - Admite cualquier widget como ícono.
/// - Incluye un efecto de tinta al presionar.
///
/// ### Parámetros:
/// - **`color`**: Color del borde del botón (opcional, por defecto azul oscuro).
/// - **`onPressed`**: Acción que se ejecutará al presionar el botón (obligatorio).
/// - **`icon`**: Widget que se mostrará como ícono dentro del botón (obligatorio).
class CustomIconButtonOutlined extends StatelessWidget {
  /// Color del borde del botón.
  final Color? color;

  /// Acción que se ejecutará al presionar el botón.
  final VoidCallback onPressed;

  /// Widget que se mostrará como ícono dentro del botón.
  final Widget icon;

  /// Constructor de la clase `CustomIconButtonOutlined`.
  ///
  /// ### Parámetros:
  /// - **`color`**: Color del borde del botón (opcional, por defecto azul oscuro).
  /// - **`onPressed`**: Acción que se ejecutará al presionar el botón (obligatorio).
  /// - **`icon`**: Widget que se mostrará como ícono dentro del botón (obligatorio).
  const CustomIconButtonOutlined({
    super.key,
    this.color,
    required this.onPressed,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      type: MaterialType.transparency, // Fondo transparente.
      child: Ink(
        decoration: BoxDecoration(
          border: Border.all(
            color: color ?? const Color(0xFF003087), // Color del borde.
            width: 0.7, // Grosor del borde.
          ),
          color: Colors.white, // Fondo blanco.
          shape: BoxShape.circle, // Forma circular.
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(50.0), // Bordes redondeados.
          onTap: onPressed, // Acción al presionar.
          child: Padding(
            padding: const EdgeInsets.all(8.0), // Espaciado interno.
            child: icon, // Ícono dentro del botón.
          ),
        ),
      ),
    );
  }
}
