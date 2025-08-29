import 'package:appimotion_plus/ui/widgets/full_screen_loader.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

/// Clase `CustomProgressDialog`.
///
/// Esta clase proporciona un diálogo de progreso personalizado que se muestra como un modal
/// para indicar que una operación está en curso. Es útil para bloquear la interacción del usuario
/// mientras se realiza una tarea en segundo plano.
class CustomProgressDialog {
  /// Contexto de la aplicación necesario para mostrar el diálogo.
  final BuildContext context;

  /// Constructor de la clase `CustomProgressDialog`.
  ///
  /// ### Parámetros:
  /// - **`context`**: Contexto de la aplicación.
  CustomProgressDialog({required this.context});

  /// Muestra el diálogo de progreso.
  ///
  /// Este método utiliza `showCupertinoModalPopup` para mostrar un modal que bloquea
  /// la interacción del usuario. El modal incluye un indicador de carga en el centro de la pantalla.
  void show() {
    showCupertinoModalPopup(
      context: context,
      builder: (_) {
        return PopScope(
          canPop: false, // Evita que el usuario cierre el modal manualmente.
          child: Container(
            width: double.infinity,
            height: double.infinity,
            color: Colors.white.withOpacity(0.9), // Fondo semitransparente.
            child: const Center(
              child: FullScreenLoader(), // Indicador de carga personalizado.
            ),
          ),
        );
      },
    );
  }

  /// Cierra el diálogo de progreso.
  ///
  /// Este método utiliza `Navigator.pop` para cerrar el modal mostrado por `show()`.
  void dissmiss() {
    Navigator.pop(context);
  }
}
