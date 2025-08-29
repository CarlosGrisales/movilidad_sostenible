import 'package:flutter/material.dart';

/// Clase `FullScreenLoader`.
///
/// Este widget representa una pantalla de carga a pantalla completa.
/// Es útil para mostrar un indicador visual mientras se realiza una operación en segundo plano.
///
/// ### Características:
/// - Muestra una imagen animada (`cargando.gif`) que ocupa toda la pantalla.
/// - Utiliza un diseño centrado para garantizar que la imagen esté en el centro de la pantalla.
///
/// ### Uso:
/// Este widget puede ser utilizado como una pantalla de espera mientras se cargan datos o se realiza una operación asincrónica.
class FullScreenLoader extends StatelessWidget {
  /// Constructor de la clase `FullScreenLoader`.
  ///
  /// Este widget no requiere parámetros adicionales.
  const FullScreenLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Image.asset(
          'assets/images/cargando.gif', // Ruta de la imagen animada.
          width: double.infinity, // La imagen ocupa todo el ancho disponible.
          height: double.infinity, // La imagen ocupa toda la altura disponible.
          fit: BoxFit.cover, // Ajusta la imagen para cubrir toda la pantalla.
        ),
      ),
    );
  }
}
