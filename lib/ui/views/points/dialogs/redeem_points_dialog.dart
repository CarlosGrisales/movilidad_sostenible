import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:appimotion_plus/config/l10n/app_localizations.dart';
import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';

/// Clase `RedeemPointsDialog`.
///
/// Esta clase proporciona diálogos para mostrar mensajes relacionados con el canje de puntos, como confirmaciones exitosas o errores.
///
/// ### Características:
/// - Muestra un diálogo de confirmación cuando el canje de puntos es exitoso.
/// - Muestra un diálogo de error cuando ocurre un problema durante el canje.
/// - Personaliza los títulos, descripciones y acciones de los diálogos.
///
/// ### Métodos principales:
/// - **`prizeRedeemCorrectlyDialog`**: Muestra un diálogo de confirmación para un canje exitoso.
/// - **`prizeRedeemErrorDialog`**: Muestra un diálogo de error para un canje fallido.
///
/// ### Parámetros:
/// - **`context`**: Contexto de la aplicación para mostrar los diálogos.
class RedeemPointsDialog {
  /// Contexto de la aplicación.
  final BuildContext context;

  /// Constructor de la clase `RedeemPointsDialog`.
  RedeemPointsDialog({required this.context});

  /// Muestra un diálogo de confirmación para un canje exitoso.
  ///
  /// ### Parámetros:
  /// - **`title`**: Título del diálogo.
  /// - **`description`**: Descripción del diálogo.
  /// - **`telecommuting`**: Información adicional opcional.
  void prizeRedeemCorrectlyDialog({
    String? title,
    String? description,
    String? telecommuting,
  }) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        contentPadding: EdgeInsets.zero,
        content: SizedBox(
          height: 250,
          child: Center(
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const SizedBox(height: 20),
                  const Icon(
                    CupertinoIcons.gift,
                    color: Color(0xFFB8DF5B),
                    size: 40,
                  ),
                  const SizedBox(height: 10),
                  CustomText(
                    text: title ?? '',
                    fontSize: 2,
                    textAlign: TextAlign.center,
                    maxLines: 3,
                    isBold: true,
                  ),
                  const SizedBox(height: 10),
                  CustomText(
                    text: description ?? '',
                    fontSize: 1.6,
                    maxLines: 5,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),
                  FilledButton(
                    onPressed: () {
                      Navigator.pop(context);
                      Navigator.pop(context);
                      Navigator.pop(context, true);
                    },
                    style: const ButtonStyle(
                      backgroundColor: WidgetStatePropertyAll<Color>(
                        Color(0xFF003087),
                      ),
                    ),
                    child: Text(
                      AppLocalizations.of(context)!.close,
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// Muestra un diálogo de error para un canje fallido.
  ///
  /// ### Parámetros:
  /// - **`title`**: Título del diálogo.
  /// - **`description`**: Descripción del diálogo.
  void prizeRedeemErrorDialog({
    String? title,
    String? description,
  }) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        contentPadding: EdgeInsets.zero,
        content: SizedBox(
          height: 250,
          child: Center(
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const SizedBox(height: 20),
                  const Icon(
                    Icons.error_outline,
                    color: Colors.red,
                    size: 40,
                  ),
                  const SizedBox(height: 10),
                  CustomText(
                    text: title ?? '',
                    fontSize: 2,
                    maxLines: 3,
                    isBold: true,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 10),
                  CustomText(
                    text: description ?? '',
                    fontSize: 1.7,
                    maxLines: 5,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),
                  FilledButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                      Navigator.of(context).pop();
                    },
                    style: const ButtonStyle(
                      backgroundColor: WidgetStatePropertyAll<Color>(
                        Color(0xFF003087),
                      ),
                    ),
                    child: Text(AppLocalizations.of(context)!.ok),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
