import 'package:appimotion_plus/config/l10n/app_localizations.dart';
import 'package:appimotion_plus/ui/widgets/dialogs/custom_dialogs.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:appimotion_plus/config/providers/firebase_notifications_provider.dart'; // Ensure this is the correct path
import 'package:appimotion_plus/controllers/identity/authentication_appimotion_controller.dart';
import 'package:appimotion_plus/ui/views/register/register_initial.dart';
import 'package:appimotion_plus/ui/views/star_trip/navigation_bar_view.dart';
import 'package:appimotion_plus/ui/widgets/custom_text_style.dart';
import 'package:appimotion_plus/utils/responsive.dart';

/// Clase `LoginForm`.
///
/// Este widget representa el formulario de inicio de sesión de la aplicación.
/// Permite a los usuarios iniciar sesión utilizando Microsoft o ADFS, y también ofrece la opción de registrarse.
///
/// ### Características:
/// - Permite iniciar sesión con Microsoft o ADFS.
/// - Muestra mensajes de error en caso de mantenimiento o fallos en el inicio de sesión.
/// - Incluye un botón para registrarse en la aplicación.
///
/// ### Parámetros:
/// - **`maintenance`**: Indica si la aplicación está en modo de mantenimiento (obligatorio).
class LoginForm extends ConsumerStatefulWidget {
  /// Indica si la aplicación está en modo de mantenimiento.
  final bool maintenance;

  /// Constructor de la clase `LoginForm`.
  ///
  /// ### Parámetros:
  /// - **`maintenance`**: Modo de mantenimiento (obligatorio).
  const LoginForm({
    super.key,
    required this.maintenance,
  });

  @override
  LoginFormState createState() => LoginFormState();
}

class LoginFormState extends ConsumerState<LoginForm> {
  /// Controlador de autenticación.
  late final AuthenticationAppimotionController authenticationAppimotion;

  /// Diálogos personalizados.
  late final CustomDialogs dialogs;

  @override
  void initState() {
    super.initState();
    authenticationAppimotion =
        ref.read(authenticationAppimotionControllerProvider);
    dialogs = CustomDialogs(context: context);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(notificationsProvider.notifier).requestPermission();
    });
  }

  @override
  Widget build(BuildContext context) {
    final Responsive responsive = Responsive.fromContext(context);
    return Center(
      child: Container(
        constraints: BoxConstraints(
          maxWidth: responsive.isTablet ? 430 : 360,
        ),
        child: Form(
          child: Column(
            children: [
              const SizedBox(height: 25),
              //SizedBox(height: responsive.dp(3.5)),
              SizedBox(
                height: 50,
                width: double.infinity,
                child: Directionality(
                  textDirection: TextDirection.rtl,
                  //login con Microsoft
                  child: ElevatedButton(
                    onPressed: () async {
                      if (widget.maintenance) {
                        dialogs.errorAlert(
                          title: "¡Ups!",
                          description:
                              AppLocalizations.of(context)!.maintenancewindow,
                        );
                        return;
                      }
                      try {
                        final (success, userApp, user) =
                            await authenticationAppimotion
                                .loginUserAppimotionController(
                                    loginType: 'Microsoft' // o 'ADFS'
                                    );

                        if (success && userApp != null && user != null) {
                          await Navigator.pushNamed(
                              context, NavigationBarView.routeName,
                              arguments: user);
                          return;
                        }
                        //TODO: Revisar mensaje de error, utilizar AppLocalizations
                        throw Exception(
                            'No se pudo iniciar sesión. Intenta de nuevo.');
                      } catch (e) {
                        dialogs.errorAlert(
                            title: "¡Ups!", description: e.toString());
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      //foregroundColor: const Color(0xFF003087),
                      backgroundColor: const Color(0xFF003087),
                      //elevation: 5,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                            30.0), // Hacerlo más redondeado
                        side: const BorderSide(color: Color(0xFF003087)),
                      ),
                    ),
                    child: CustomText(
                      key: const Key('loginWithMicrosoftButton'),
                      text: AppLocalizations.of(context)!.loginWithMicrosoft,
                      fontSize: 1.8,
                      textColor: Colors.white,
                      isBold: true,
                    ),
                  ),
                ),
              ),
              SizedBox(height: responsive.dp(3)),
              //login con ADFS
              SizedBox(
                height: 50,
                width: double.infinity,
                child: Directionality(
                  textDirection: TextDirection.rtl,
                  child: OutlinedButton(
                    onPressed: () async {
                      if (widget.maintenance) {
                        dialogs.errorAlert(
                          title: "¡Ups!",
                          description:
                              AppLocalizations.of(context)!.maintenancewindow,
                        );
                        return;
                      }

                      try {
                        final (
                          success,
                          userApp,
                          user
                        ) = await authenticationAppimotion
                            .loginUserAppimotionController(loginType: 'ADFS');
                        if (success && userApp != null && user != null) {
                          await Navigator.pushNamed(
                              context, NavigationBarView.routeName,
                              arguments: user);
                          return;
                        }

                        throw Exception(
                            'No se pudo iniciar sesión. Intenta de nuevo.');
                      } catch (e) {
                        dialogs.errorAlert(
                            title: "¡Ups!", description: e.toString());
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      //foregroundColor: const Color(0xFF003087),
                      // backgroundColor: const Color.fromARGB(255, 0, 135, 108),
                      //elevation: 5,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                            30.0), // Hacerlo más redondeado
                        side: const BorderSide(
                          color: Color(0xFF003087),
                        ),
                      ),
                    ),
                    child: CustomText(
                      key: const Key('loginWithADFSButton'),
                      text: AppLocalizations.of(context)!.loginWithADFS,
                      fontSize: 1.7,
                      textColor: const Color(0xFF003087),
                    ),
                  ),
                ),
              ),
              SizedBox(height: responsive.dp(10)),
              CustomText(
                  text: AppLocalizations.of(context)!.appimotionAccount,
                  fontSize: 1.7,
                  textColor: const Color(0xFF949695)),
              ElevatedButton(
                key: const Key('registerButton'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  shadowColor: Colors.transparent,
                  elevation: 0,
                  side: const BorderSide(
                    width: 1.0,
                    color: Colors.transparent,
                  ),
                ),
                child: Text(
                  AppLocalizations.of(context)!.singUp,
                  style: const TextStyle(
                    color: Color(0xFF003087),
                    fontSize: 16,
                    decoration: TextDecoration.underline,
                  ),
                ),
                onPressed: () {
                  widget.maintenance
                      ? dialogs.errorAlert(
                          title: "¡Ups!",
                          description:
                              AppLocalizations.of(context)!.maintenancewindow,
                        )
                      : Navigator.pushNamed(context, RegisterInitial.routeName);
                },
              ),

              SizedBox(height: responsive.dp(2)),
            ],
          ),
        ),
      ),
    );
  }
}
