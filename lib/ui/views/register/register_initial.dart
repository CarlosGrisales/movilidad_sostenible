import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';
import 'package:appimotion_plus/ui/views/register/widgets/register_initial_form.dart';
import 'package:appimotion_plus/utils/responsive.dart';
import 'package:flutter/material.dart';
import 'package:appimotion_plus/config/l10n/app_localizations.dart';

/// Clase `RegisterInitial`.
///
/// Este widget muestra la pantalla inicial del registro, donde se incluye un formulario para que el usuario ingrese su correo electrónico.
///
/// ### Características:
/// - Detecta si el dispositivo es móvil o no. Si no es móvil, muestra un mensaje indicando que la app solo está disponible en dispositivos móviles.
/// - Muestra un formulario inicial de registro (`RegisterInitialForm`) para que el usuario ingrese su correo electrónico.
/// - Incluye un diseño responsivo para adaptarse a diferentes tamaños de pantalla.
///
/// ### Métodos principales:
/// - **`build`**: Construye la interfaz de usuario de la pantalla inicial del registro.
///
/// ### Parámetros:
/// - Este widget no recibe parámetros adicionales.
class RegisterInitial extends StatelessWidget {
  const RegisterInitial({super.key});
  static const String routeName = '/register_initial';

  @override
  Widget build(BuildContext context) {
    final Responsive responsive = Responsive.fromContext(context);
    double widthSize = MediaQuery.of(context).size.width;
    if (widthSize > 600) {
      return const Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "De momento, esta app sólo está disponible para consulta en dispositivos móviles",
              ),
              SizedBox(
                height: 20,
              ),
              Center(
                child: Placeholder(
                  fallbackWidth: 110,
                  fallbackHeight: 110,
                  color: Color(0xFF003087),
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      body: GestureDetector(
        onTap: FocusScope.of(context).unfocus,
        child: Container(
          width: double.infinity,
          height: double.infinity,
          color: Colors.white,
          child: Center(
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  CustomText(
                    text: AppLocalizations.of(context)!.singUp,
                    fontSize: 2.6,
                    textColor: const Color(0xFF003087),
                    textAlign: TextAlign.center,
                    isBold: true,
                  ),
                  Center(
                    child: Image.asset(
                      "assets/images/logo.png",
                      width: 250,
                      height: 150,
                      color: const Color(0xFF003087),
                    ),
                  ),
                  //formulario de registro
                  const Center(
                    child: RegisterInitialForm(),
                  ),

                  SizedBox(height: responsive.dp(1)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
