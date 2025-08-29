import 'package:appimotion_plus/config/l10n/app_localizations.dart';
import 'package:appimotion_plus/config/routers/app_router.dart';
import 'package:appimotion_plus/controllers/identity/authentication_with_microsoft.dart';
import 'package:appimotion_plus/ui/views/login/login_view.dart';
import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Clase `CustomSessionDialogs`.
///
/// Esta clase proporciona diálogos personalizados relacionados con la sesión del usuario,
/// como el manejo de sesiones expiradas.
class CustomSessionDialogs {
  /// Contexto de la aplicación necesario para mostrar los diálogos.
  final BuildContext context;

  /// Constructor de la clase `CustomSessionDialogs`.
  ///
  /// ### Parámetros:
  /// - **`context`**: Contexto de la aplicación.
  CustomSessionDialogs({required this.context});

  /// Muestra un diálogo de sesión expirada.
  ///
  /// Este diálogo informa al usuario que su sesión ha expirado y le ofrece la opción de cerrar sesión
  /// y redirigirse a la pantalla de inicio de sesión.
  ///
  /// ### Comportamiento:
  /// - El diálogo no se puede cerrar manualmente (`barrierDismissible: false`).
  /// - Muestra un mensaje de error con un botón para confirmar.
  /// - Al presionar el botón, se cierra la sesión del usuario y se redirige a la pantalla de inicio de sesión.
  void showSessionExpiredDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => Consumer(
        builder: (context, ref, _) {
          final authMicrosoft = ref.read(authMicrosoftProvider);
          final customNavigator = ref.read(customNavigatorProvider);
          return AlertDialog(
            contentPadding: EdgeInsets.zero,
            content: SizedBox(
              height: 280,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 5.0,
                  horizontal: 10.0,
                ),
                child: Center(
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        const SizedBox(height: 20),
                        const Icon(
                          Icons.error_outline,
                          color: Colors.red,
                          size: 40,
                        ),
                        const SizedBox(height: 10),
                        const CustomText(
                          text: "¡Ups!",
                          fontSize: 2.0,
                          textColor: Color(0xFF003087),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          AppLocalizations.of(context)!.expiredtoken,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 14,
                            color: Color(0xFF003087),
                          ),
                        ),
                        const SizedBox(height: 20),
                        FilledButton(
                          onPressed: () async {
                            // Cierra la sesión del usuario
                            await authMicrosoft.logoutUser();
                            // Cierra el diálogo actual
                            customNavigator.pop();
                            // Redirige al usuario a la pantalla de inicio de sesión
                            Future.delayed(const Duration(milliseconds: 100),
                                () {
                              customNavigator
                                  .pushAndRemoveUntil(const LoginView());
                            });
                          },
                          style: const ButtonStyle(
                            backgroundColor: WidgetStatePropertyAll<Color>(
                              Color(0xFF003087),
                            ),
                          ),
                          child: Text(AppLocalizations.of(context)!.ok),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
